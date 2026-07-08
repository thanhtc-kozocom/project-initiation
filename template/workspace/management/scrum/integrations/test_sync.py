#!/usr/bin/env python3
"""Unit/integration tests for sync.py — mock the HTTP layer and `gh` CLI with canned
tracker responses, then assert push builds correct requests and pull writes correct CSV."""
import importlib.util
import io
import json
import sys
import tempfile
import urllib.request
from pathlib import Path

SYNC_PATH = Path(sys.argv[1]) if len(sys.argv) > 1 else Path(__file__).resolve().parent / "sync.py"
TMP = Path(tempfile.mkdtemp())

# ── load sync.py as a module ─────────────────────────────────────────────────
spec = importlib.util.spec_from_file_location("sync", SYNC_PATH)
sync = importlib.util.module_from_spec(spec)
spec.loader.exec_module(sync)

# redirect the module's file paths to temp
sync.CSV_PATH = TMP / "product-backlog.csv"
sync.ENV_PATH = TMP / ".env"
sync.ACTIVE_PATH = TMP / "ACTIVE.md"

PASS, FAIL = 0, 0
def check(name, cond):
    global PASS, FAIL
    if cond:
        PASS += 1; print(f"  ✓ {name}")
    else:
        FAIL += 1; print(f"  ✗ {name}")

# ── fake HTTP layer (covers http() and Backlog's direct urlopen) ─────────────
HTTP_CALLS = []
_counter = {"n": 0}

class FakeResp:
    def __init__(self, payload, status=200):
        self._b = payload.encode() if isinstance(payload, str) else payload
        self.status = status
    def read(self): return self._b
    def __enter__(self): return self
    def __exit__(self, *a): return False

def route(method, url, body):
    """Return the canned response body (str) for a given request."""
    # Backlog
    if "/api/v2/projects/" in url and "/issueTypes" in url:
        return json.dumps([{"id": 1, "name": "Task"}, {"id": 2, "name": "Bug"},
                           {"id": 3, "name": "Story"}])
    if "/api/v2/projects/" in url:
        return json.dumps({"id": 100, "projectKey": "PROJ"})
    if "/api/v2/priorities" in url:
        return json.dumps([{"id": 2, "name": "High"}, {"id": 3, "name": "Normal"},
                           {"id": 4, "name": "Low"}])
    if "/api/v2/issues" in url and method == "POST":
        _counter["n"] += 1
        return json.dumps({"id": _counter["n"], "issueKey": f"PROJ-{_counter['n']}"})
    if "/api/v2/issues" in url and method == "GET":
        return json.dumps([
            {"issueKey": "PROJ-1", "summary": "Login page", "description": "AC: ...",
             "issueType": {"name": "Task"}, "priority": {"name": "High"},
             "status": {"name": "In Progress"}, "estimatedHours": 3,
             "category": [{"name": "E-1"}], "milestone": [{"name": "Sprint 1"}]},
            {"issueKey": "PROJ-2", "summary": "Fix crash", "description": "",
             "issueType": {"name": "Bug"}, "priority": {"name": "Normal"},
             "status": {"name": "Open"}, "estimatedHours": None,
             "category": [], "milestone": []},
        ])
    # Jira
    if "/rest/api/3/issue" in url and method == "POST":
        _counter["n"] += 1
        return json.dumps({"key": f"PROJ-{_counter['n']}"})
    if "/rest/api/3/search" in url:
        return json.dumps({"issues": [
            {"key": "PROJ-10", "fields": {
                "summary": "Search feature",
                "description": {"type": "doc", "version": 1, "content": [
                    {"type": "paragraph", "content": [{"type": "text", "text": "AC: works"}]}]},
                "issuetype": {"name": "Story"}, "priority": {"name": "High"},
                "status": {"name": "To Do"}, "customfield_10016": 5}}]})
    raise AssertionError(f"unrouted request: {method} {url}")

def fake_urlopen(req, *a, **k):
    method, url, body = req.get_method(), req.full_url, req.data
    HTTP_CALLS.append((method, url, body))
    return FakeResp(route(method, url, body))

urllib.request.urlopen = fake_urlopen

# ── fake gh CLI ──────────────────────────────────────────────────────────────
GH_CALLS = []
class FakeProc:
    def __init__(self, stdout="", rc=0): self.stdout, self.returncode, self.stderr = stdout, rc, ""
def fake_run(args, capture_output=True, text=True):
    GH_CALLS.append(args)
    if args[1] == "issue" and args[2] == "create":
        return FakeProc("https://github.com/acme/repo/issues/42\n")
    if args[1] == "project" and args[2] == "item-add":
        return FakeProc("")
    if args[1] == "project" and args[2] == "item-list":
        return FakeProc(json.dumps({"items": [
            {"content": {"title": "Dashboard", "body": "AC: ...",
                         "labels": [{"name": "id:US-7"}, {"name": "epic:E-2"}, {"name": "type:story"}]},
             "status": "In Progress", "storyPoints": 8, "iteration": "Sprint 2"}]}))
    return FakeProc("")
sync.subprocess.run = fake_run

# ── helpers ──────────────────────────────────────────────────────────────────
CSV_ROWS = ('ID,Type,Summary,Description,Epic,Points,Priority,Status,Sprint\n'
            'US-1,Story,"As a user, I want login","AC: valid creds",E-1,3,High,Ready,\n'
            'US-2,Story,"As a user, I want search","AC: results",E-1,5,High,Ready,\n'
            'BUG-1,Bug,"App crashes on save","repro steps",E-1,2,Med,New,\n')

def seed_csv():
    sync.CSV_PATH.write_text(CSV_ROWS)
def set_env(**kw):
    sync.ENV_PATH.write_text("\n".join(f"{k}={v}" for k, v in kw.items()))
def set_active(tool):
    sync.ACTIVE_PATH.write_text(f"# Active tracker: {tool}\n")
def reset():
    HTTP_CALLS.clear(); GH_CALLS.clear(); _counter["n"] = 0

# ══ TESTS ════════════════════════════════════════════════════════════════════
print("── config parsing ──")
set_env(BACKLOG_SPACE="acme.backlog.com", BACKLOG_API_KEY="k", BACKLOG_PROJECT_KEY="PROJ",
        UNFILLED="<fill-in>")
cfg = sync.load_env()
check("load_env reads filled values", cfg.get("BACKLOG_SPACE") == "acme.backlog.com")
check("load_env skips <placeholder> values", "UNFILLED" not in cfg or cfg.get("UNFILLED") != "<fill-in>")
set_active("jira")
check("active_tool parses ACTIVE.md", sync.active_tool() == "jira")

print("── CSV round-trip ──")
seed_csv()
rows = sync.read_csv()
check("read_csv parses 3 rows", len(rows) == 3)
check("read_csv keeps quoted commas", rows[0]["Summary"] == "As a user, I want login")
sync.DRY = False
sync.write_csv(rows)
rt = sync.read_csv()
check("write_csv round-trips", [r["ID"] for r in rt] == ["US-1", "US-2", "BUG-1"])

print("── Backlog push ──")
reset(); sync.DRY = False
sync.backlog_push(cfg, rows)
posts = [c for c in HTTP_CALLS if "/issues" in c[1] and c[0] == "POST"]
check("creates 3 Backlog issues", len(posts) == 3)
check("looked up project/types/priorities", any("issueTypes" in c[1] for c in HTTP_CALLS)
      and any("priorities" in c[1] for c in HTTP_CALLS))
# verify a POST body maps type Bug -> id 2 and falls back priority Med->Normal(3)
bug_post = posts[2][2].decode()
check("Bug row maps to issueTypeId=2", "issueTypeId=2" in bug_post)
check("unknown priority 'Med' falls back to Normal(3)", "priorityId=3" in bug_post)
check("description carries local ID tag", "%5BBUG-1%5D" in bug_post or "[BUG-1]" in bug_post)

print("── Backlog pull ──")
reset(); sync.DRY = False
bcfg = {"BACKLOG_SPACE": "acme.backlog.com", "BACKLOG_API_KEY": "k", "BACKLOG_PROJECT_KEY": "PROJ"}
sync.backlog_pull(bcfg, 100)
out = sync.read_csv()
check("pull writes 2 rows", len(out) == 2)
check("maps status", out[0]["Status"] == "In Progress")
check("maps points from estimatedHours", str(out[0]["Points"]) == "3")
check("maps epic from category", out[0]["Epic"] == "E-1")
check("maps sprint from milestone", out[0]["Sprint"] == "Sprint 1")
check("handles empty category/milestone", out[1]["Epic"] == "" and out[1]["Sprint"] == "")

print("── Jira push ──")
reset(); seed_csv(); rows = sync.read_csv()
jcfg = {"JIRA_SITE": "acme.atlassian.net", "JIRA_EMAIL": "a@b.c", "JIRA_API_TOKEN": "t",
        "JIRA_PROJECT_KEY": "PROJ"}
sync.jira_push(jcfg, rows)
jposts = [c for c in HTTP_CALLS if "/rest/api/3/issue" in c[1] and c[0] == "POST"]
check("creates 3 Jira issues", len(jposts) == 3)
body0 = json.loads(jposts[0][2].decode())
check("sets project key", body0["fields"]["project"]["key"] == "PROJ")
check("sets story points on customfield", body0["fields"].get("customfield_10016") == 3.0)
check("description is ADF doc", body0["fields"]["description"]["type"] == "doc")
hdr = sync.jira_headers(jcfg)["Authorization"]
import base64 as _b64
check("auth header is valid Basic(email:token)",
      hdr.startswith("Basic ") and _b64.b64decode(hdr[6:]).decode() == "a@b.c:t")

print("── Jira pull ──")
reset(); sync.jira_pull(jcfg, 100)
jout = sync.read_csv()
check("pull writes 1 row", len(jout) == 1)
check("maps key->ID", jout[0]["ID"] == "PROJ-10")
check("ADF description flattened to text", jout[0]["Description"] == "AC: works")
check("maps story points", str(jout[0]["Points"]) == "5")

print("── GitHub push (gh CLI) ──")
reset(); seed_csv(); rows = sync.read_csv()
gcfg = {"GITHUB_REPO": "acme/repo", "GITHUB_PROJECT_NUMBER": "1", "GITHUB_PROJECT_OWNER": "acme"}
sync.github_push(gcfg, rows)
creates = [c for c in GH_CALLS if c[1:3] == ["issue", "create"]]
adds = [c for c in GH_CALLS if c[1:3] == ["project", "item-add"]]
check("creates 3 issues via gh", len(creates) == 3)
check("adds 3 items to project", len(adds) == 3)
check("passes id: label", any("id:US-1" in " ".join(c) for c in creates))

print("── GitHub pull (gh CLI) ──")
reset(); sync.github_pull(gcfg, 100)
gout = sync.read_csv()
check("pull writes 1 row", len(gout) == 1)
check("extracts id: label -> ID", gout[0]["ID"] == "US-7")
check("maps title->Summary", gout[0]["Summary"] == "Dashboard")
check("maps storyPoints", str(gout[0]["Points"]) == "8")
check("maps iteration->Sprint", gout[0]["Sprint"] == "Sprint 2")
check("extracts epic: label", gout[0]["Epic"] == "E-2")

print("── error handling ──")
sync.DRY = False
try:
    sync.require({}, "MISSING_KEY"); died = False
except SystemExit:
    died = True
check("require() aborts on missing config (non-dry)", died)

print(f"\n{PASS} passed, {FAIL} failed")
sys.exit(1 if FAIL else 0)

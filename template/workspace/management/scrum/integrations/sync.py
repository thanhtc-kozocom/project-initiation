#!/usr/bin/env python3
"""
sync.py — sync product-backlog.csv with the active tracker.

Scope: this script handles the CSV <-> tracker half of syncing (the API-heavy part).
The Markdown <-> CSV half is handled by the `/sync-backlog` command (Claude), which reads
product-backlog.md and writes product-backlog.csv (and vice-versa).

    product-backlog.md  <-- /sync-backlog -->  product-backlog.csv  <-- sync.py -->  tracker

Usage:
    python3 sync.py push [--dry-run] [--tool TOOL] [--limit N]
    python3 sync.py pull [--dry-run] [--tool TOOL] [--limit N]

Config comes from ./.env (see .env.example) and the active tool in ./ACTIVE.md.
No third-party packages required (stdlib only). GitHub uses the `gh` CLI.
"""
import argparse
import base64
import csv
import json
import os
import subprocess
import sys
import urllib.error
import urllib.parse
import urllib.request
from pathlib import Path

HERE = Path(__file__).resolve().parent
CSV_PATH = HERE / "product-backlog.csv"
TEMPLATE_CSV = HERE / "product-backlog.template.csv"
ENV_PATH = HERE / ".env"
ACTIVE_PATH = HERE / "ACTIVE.md"
FIELDS = ["ID", "Type", "Summary", "Description", "Epic", "Points", "Priority", "Status", "Sprint"]

DRY = False


# ── helpers ──────────────────────────────────────────────────────────────────
def info(msg): print(f"  {msg}")
def warn(msg): print(f"  ! {msg}", file=sys.stderr)
def die(msg, code=1):
    print(f"Error: {msg}", file=sys.stderr)
    sys.exit(code)


def load_env():
    cfg = dict(os.environ)
    if ENV_PATH.exists():
        for line in ENV_PATH.read_text().splitlines():
            line = line.strip()
            if not line or line.startswith("#") or "=" not in line:
                continue
            k, v = line.split("=", 1)
            v = v.strip().strip('"').strip("'")
            if v and not v.startswith("<"):        # skip unfilled <placeholders>
                cfg[k.strip()] = v
    return cfg


def active_tool():
    if not ACTIVE_PATH.exists():
        die("ACTIVE.md not found. Set the active tracker first.")
    first = ACTIVE_PATH.read_text().splitlines()[0].strip()
    # expected: "# Active tracker: <name>"
    tool = first.split(":", 1)[1].strip().lower() if ":" in first else "none"
    return tool


def read_csv():
    if not CSV_PATH.exists():
        die(f"{CSV_PATH.name} not found. Generate it first with `/sync-backlog push`, "
            f"or `cp {TEMPLATE_CSV.name} {CSV_PATH.name}` and edit it.")
    with CSV_PATH.open(newline="") as f:
        return list(csv.DictReader(f))


def write_csv(rows):
    if DRY:
        info(f"[dry-run] would write {len(rows)} rows to {CSV_PATH.name}")
        for r in rows[:5]:
            info(f"    {r.get('ID','?')}: {r.get('Summary','')[:60]}")
        if len(rows) > 5:
            info(f"    ... and {len(rows) - 5} more")
        return
    with CSV_PATH.open("w", newline="") as f:
        w = csv.DictWriter(f, fieldnames=FIELDS)
        w.writeheader()
        for r in rows:
            w.writerow({k: r.get(k, "") for k in FIELDS})
    info(f"wrote {len(rows)} rows to {CSV_PATH.name}")


def http(method, url, headers=None, body=None):
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(url, data=data, method=method, headers=headers or {})
    try:
        with urllib.request.urlopen(req) as resp:
            raw = resp.read().decode()
            return resp.status, (json.loads(raw) if raw else None)
    except urllib.error.HTTPError as e:
        die(f"{method} {url} -> HTTP {e.code}: {e.read().decode()[:300]}")
    except urllib.error.URLError as e:
        die(f"{method} {url} -> {e.reason}")


def require(cfg, *keys):
    missing = [k for k in keys if not cfg.get(k)]
    if missing:
        if DRY:
            warn(f"(dry-run) .env not filled yet: {', '.join(missing)}")
        else:
            die(f"missing config in .env: {', '.join(missing)}")


def desc_with_meta(row):
    """Fold the local ID + acceptance criteria into a description body."""
    parts = [f"[{row.get('ID','')}]"] if row.get("ID") else []
    if row.get("Description"):
        parts.append(row["Description"])
    return "\n\n".join(parts).strip()


# ── Nulab Backlog ────────────────────────────────────────────────────────────
def backlog_base(cfg):
    return f"https://{cfg.get('BACKLOG_SPACE', '<space>')}/api/v2"


def backlog_q(cfg, extra=""):
    sep = "&" if extra else ""
    return f"?apiKey={urllib.parse.quote(cfg['BACKLOG_API_KEY'])}{sep}{extra}"


def backlog_push(cfg, rows):
    require(cfg, "BACKLOG_SPACE", "BACKLOG_API_KEY", "BACKLOG_PROJECT_KEY")
    base, key = backlog_base(cfg), cfg.get("BACKLOG_PROJECT_KEY", "<KEY>")
    if DRY:
        for r in rows:
            info(f"[dry-run] POST {base}/issues  type={r.get('Type')} "
                 f"summary={r.get('Summary','')[:50]!r}")
        return
    _, proj = http("GET", f"{base}/projects/{key}{backlog_q(cfg)}")
    project_id = proj["id"]
    _, types = http("GET", f"{base}/projects/{key}/issueTypes{backlog_q(cfg)}")
    _, prios = http("GET", f"{base}/priorities{backlog_q(cfg)}")
    type_by = {t["name"].lower(): t["id"] for t in types}
    prio_by = {p["name"].lower(): p["id"] for p in prios}
    for r in rows:
        type_id = type_by.get((r.get("Type") or "").lower(), types[0]["id"])
        prio_id = prio_by.get((r.get("Priority") or "").lower(), prio_by.get("normal", prios[0]["id"]))
        form = {
            "projectId": project_id, "issueTypeId": type_id, "priorityId": prio_id,
            "summary": r.get("Summary", ""), "description": desc_with_meta(r),
        }
        data = urllib.parse.urlencode(form).encode()
        req = urllib.request.Request(f"{base}/issues{backlog_q(cfg)}", data=data, method="POST")
        try:
            with urllib.request.urlopen(req) as resp:
                created = json.loads(resp.read().decode())
                info(f"created {created['issueKey']}: {r.get('Summary','')[:50]}")
        except urllib.error.HTTPError as e:
            warn(f"failed {r.get('ID')}: HTTP {e.code} {e.read().decode()[:200]}")


def backlog_pull(cfg, limit):
    require(cfg, "BACKLOG_SPACE", "BACKLOG_API_KEY", "BACKLOG_PROJECT_KEY")
    base = backlog_base(cfg)
    if DRY:
        info(f"[dry-run] GET {base}/issues?projectId[]=<id>&count={limit}")
        return
    _, proj = http("GET", f"{base}/projects/{cfg['BACKLOG_PROJECT_KEY']}{backlog_q(cfg)}")
    extra = f"projectId[]={proj['id']}&count={limit}"
    _, issues = http("GET", f"{base}/issues{backlog_q(cfg, extra)}")
    rows = []
    for it in issues or []:
        rows.append({
            "ID": it.get("issueKey", ""),
            "Type": (it.get("issueType") or {}).get("name", ""),
            "Summary": it.get("summary", ""),
            "Description": it.get("description", "") or "",
            "Epic": (it.get("category") or [{}])[0].get("name", "") if it.get("category") else "",
            "Points": it.get("estimatedHours") or "",
            "Priority": (it.get("priority") or {}).get("name", ""),
            "Status": (it.get("status") or {}).get("name", ""),
            "Sprint": (it.get("milestone") or [{}])[0].get("name", "") if it.get("milestone") else "",
        })
    write_csv(rows)


# ── Jira ─────────────────────────────────────────────────────────────────────
def jira_headers(cfg):
    token = base64.b64encode(f"{cfg['JIRA_EMAIL']}:{cfg['JIRA_API_TOKEN']}".encode()).decode()
    return {"Authorization": f"Basic {token}", "Content-Type": "application/json",
            "Accept": "application/json"}


def adf(text):
    """Wrap plain text as a minimal Atlassian Document Format doc."""
    paras = [{"type": "paragraph", "content": [{"type": "text", "text": p}]}
             for p in (text or "").split("\n\n") if p.strip()]
    return {"type": "doc", "version": 1, "content": paras or
            [{"type": "paragraph", "content": []}]}


def adf_to_text(node):
    if isinstance(node, str):
        return node
    if isinstance(node, dict):
        if node.get("type") == "text":
            return node.get("text", "")
        return "".join(adf_to_text(c) for c in node.get("content", []))
    return ""


def jira_push(cfg, rows):
    require(cfg, "JIRA_SITE", "JIRA_EMAIL", "JIRA_API_TOKEN", "JIRA_PROJECT_KEY")
    url = f"https://{cfg.get('JIRA_SITE', '<site>')}/rest/api/3/issue"
    sp_field = cfg.get("JIRA_STORY_POINTS_FIELD", "customfield_10016")
    for r in rows:
        fields = {
            "project": {"key": cfg.get("JIRA_PROJECT_KEY", "<KEY>")},
            "issuetype": {"name": r.get("Type") or "Story"},
            "summary": r.get("Summary", ""),
            "description": adf(desc_with_meta(r)),
        }
        if r.get("Priority"):
            fields["priority"] = {"name": r["Priority"]}
        if r.get("Points"):
            try:
                fields[sp_field] = float(r["Points"])
            except ValueError:
                pass
        if DRY:
            info(f"[dry-run] POST {url}  {fields['issuetype']['name']} "
                 f"{r.get('Summary','')[:50]!r}")
            continue
        status, created = http("POST", url, jira_headers(cfg), {"fields": fields})
        info(f"created {created.get('key')}: {r.get('Summary','')[:50]}")


def jira_pull(cfg, limit):
    require(cfg, "JIRA_SITE", "JIRA_EMAIL", "JIRA_API_TOKEN", "JIRA_PROJECT_KEY")
    sp_field = cfg.get("JIRA_STORY_POINTS_FIELD", "customfield_10016")
    jql = urllib.parse.quote(f"project={cfg.get('JIRA_PROJECT_KEY', '<KEY>')} ORDER BY rank")
    url = (f"https://{cfg.get('JIRA_SITE', '<site>')}/rest/api/3/search?jql={jql}"
           f"&maxResults={limit}&fields=summary,description,issuetype,priority,status,{sp_field}")
    if DRY:
        info(f"[dry-run] GET {url}")
        return
    _, res = http("GET", url, jira_headers(cfg))
    rows = []
    for it in res.get("issues", []):
        f = it.get("fields", {})
        rows.append({
            "ID": it.get("key", ""),
            "Type": (f.get("issuetype") or {}).get("name", ""),
            "Summary": f.get("summary", ""),
            "Description": adf_to_text(f.get("description")),
            "Epic": "",
            "Points": f.get(sp_field) or "",
            "Priority": (f.get("priority") or {}).get("name", ""),
            "Status": (f.get("status") or {}).get("name", ""),
            "Sprint": "",
        })
    write_csv(rows)


# ── GitHub Projects (via gh CLI) ─────────────────────────────────────────────
def gh(*args, capture=True):
    try:
        res = subprocess.run(["gh", *args], capture_output=capture, text=True)
    except FileNotFoundError:
        die("`gh` CLI not found. Install it and run `gh auth login && gh auth refresh -s project`.")
    if res.returncode != 0:
        die(f"gh {' '.join(args)} failed: {res.stderr.strip()[:300]}")
    return res.stdout


def github_push(cfg, rows):
    require(cfg, "GITHUB_REPO", "GITHUB_PROJECT_NUMBER", "GITHUB_PROJECT_OWNER")
    for r in rows:
        labels = [f"id:{r['ID']}"] if r.get("ID") else []
        if r.get("Type"):
            labels.append(f"type:{r['Type'].lower()}")
        if r.get("Epic"):
            labels.append(f"epic:{r['Epic']}")
        title, body = r.get("Summary", ""), desc_with_meta(r)
        if DRY:
            info(f"[dry-run] gh issue create --repo {cfg.get('GITHUB_REPO', '<owner/repo>')} "
                 f"--title {title[:45]!r} --label {','.join(labels)}")
            continue
        url = gh("issue", "create", "--repo", cfg["GITHUB_REPO"],
                 "--title", title, "--body", body,
                 *(["--label", ",".join(labels)] if labels else [])).strip()
        gh("project", "item-add", cfg["GITHUB_PROJECT_NUMBER"],
           "--owner", cfg["GITHUB_PROJECT_OWNER"], "--url", url, capture=True)
        info(f"created {url}  (set Points/Status/Iteration on the board or via "
             f"`gh project item-edit`)")


def github_pull(cfg, limit):
    require(cfg, "GITHUB_PROJECT_NUMBER", "GITHUB_PROJECT_OWNER")
    if DRY:
        info(f"[dry-run] gh project item-list {cfg.get('GITHUB_PROJECT_NUMBER', '<N>')} "
             f"--owner {cfg.get('GITHUB_PROJECT_OWNER', '<owner>')} --format json")
        return
    out = gh("project", "item-list", cfg["GITHUB_PROJECT_NUMBER"],
             "--owner", cfg["GITHUB_PROJECT_OWNER"], "--format", "json", "--limit", str(limit))
    items = json.loads(out).get("items", [])
    rows = []
    for it in items:
        content = it.get("content", {}) or {}
        rows.append({
            "ID": next((l for l in _labels(content) if l.startswith("id:")), "").replace("id:", ""),
            "Type": it.get("type", "") or content.get("type", ""),
            "Summary": content.get("title", ""),
            "Description": content.get("body", "") or "",
            "Epic": next((l.replace("epic:", "") for l in _labels(content) if l.startswith("epic:")), ""),
            "Points": it.get("storyPoints") or it.get("Story Points") or "",
            "Priority": it.get("priority") or it.get("Priority") or "",
            "Status": it.get("status") or it.get("Status") or "",
            "Sprint": it.get("iteration") or it.get("Iteration") or "",
        })
    write_csv(rows)


def _labels(content):
    labs = content.get("labels", [])
    return [l.get("name", l) if isinstance(l, dict) else l for l in labs]


# ── dispatch ─────────────────────────────────────────────────────────────────
DISPATCH = {
    "backlog": (backlog_push, backlog_pull),
    "jira": (jira_push, jira_pull),
    "github": (github_push, github_pull),
}


def main():
    global DRY
    ap = argparse.ArgumentParser(description="Sync product-backlog.csv with the active tracker.")
    ap.add_argument("direction", choices=["push", "pull"])
    ap.add_argument("--tool", choices=list(DISPATCH), help="override ACTIVE.md")
    ap.add_argument("--dry-run", action="store_true", help="print actions without calling APIs")
    ap.add_argument("--limit", type=int, default=100, help="max items to pull (default 100)")
    args = ap.parse_args()

    DRY = args.dry_run
    cfg = load_env()
    tool = args.tool or active_tool()
    if tool not in DISPATCH:
        die(f"active tracker is '{tool}'. Set ACTIVE.md to backlog/jira/github, or pass --tool.")

    push_fn, pull_fn = DISPATCH[tool]
    print(f"Sync: {args.direction} · tool={tool}{' · DRY-RUN' if DRY else ''}")
    if args.direction == "push":
        rows = read_csv()
        print(f"Read {len(rows)} rows from {CSV_PATH.name}")
        push_fn(cfg, rows)
    else:
        pull_fn(cfg, args.limit)
    print("Done.")


if __name__ == "__main__":
    main()

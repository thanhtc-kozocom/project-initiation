---
name: dev-performance
description: Use when investigating and improving the performance of a slow endpoint, query, or code path.
---

# Performance optimization

1. Measure first — reproduce with a realistic workload; get a baseline. Never guess.
2. Profile to find the actual hotspot (N+1 query, missing index, allocation, blocking I/O).
3. One hypothesis → change one thing → re-measure against the baseline.
4. Common wins: fix N+1s, add indexes, cache, batch, paginate, avoid needless work.
5. Guard the win with a test/benchmark; record before/after numbers.
6. Don't micro-optimize what isn't hot.

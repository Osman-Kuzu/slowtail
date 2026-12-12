# slowtail

Slow-query logs repeat the same statement with different values. slowtail filters by duration and groups normalized statements.

## What it does

slowtail reads `duration=Nms statement=...` lines, keeps entries at or above the supplied threshold, replaces numeric literals with `?`, and groups matching statements. It prints each group with its count and total duration and returns status 1 when at least one slow group exists.

## Quick start

```
perl slowtail.pl queries.log 100
```

```
slow: 2 220ms SELECT * FROM t WHERE id=?
```

The command reads a local log file and does not query a database.

## Tests

```
perl test_slowtail.pl
```

Core Perl modules only.

## Roadmap

Further work is tracked in [ROADMAP.md](ROADMAP.md), including quoted SQL literals, database-specific comments, percentiles, and JSON output.

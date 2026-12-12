# slowtail

Slow-query logs repeat the same statement with different values. slowtail filters by duration and groups normalized statements.

```
perl slowtail.pl queries.log 100
```

```
slow: 2 220ms SELECT * FROM t WHERE id=?
```

It reads duration=Nms statement=... lines, replaces numeric literals with ?, and exits 1 when a slow group exists.

```
perl test_slowtail.pl
```

Core Perl modules only.

What is not built yet is in [ROADMAP.md](ROADMAP.md): Quoted SQL literals, database-specific comments, percentiles, and JSON output.

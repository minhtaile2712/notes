---
title: datetime
---

# Date and time

### JavaScript

2026-04-13 is 2026-04-13T00:00:00.000Z

2026-04-13Z is 2026-04-13T00:00:00.000Z

### Python

2026-04-13Z is error

```python
from datetime import datetime
datetime.fromisoformat('2026-04-13')
localDatetime = datetime.now()
utcDatetime = datetime.utcnow()
localDatetime.isoformat() // '2026-04-13T16:28:04.105990'
utcDatetime.isoformat() // '2026-04-13T09:28:14.026178'
print(localDatetime) // 2026-04-13 16:28:04.105990
datetime(2023, 8, 30, 16, 0, 0, tzinfo=timezone.utc).isoformat() // '2026-04-13T16:00:00+00:00'
```

### C\#

Using `AppContext.SetSwitch("Npgsql.EnableLegacyTimestampBehavior", true);`, `DateTime` maps to `timestamp`.
Otherwise, both `DateTime` and `DateTimeOffset` map to `timestamptz`.

Date and time:

| Ok  | Source               | Input text               | Input Runtime | Input Return              | Insert Command         | Query Runtime  | Query Return              |
| --- | -------------------- | ------------------------ | ------------- | ------------------------- | ---------------------- | -------------- | ------------------------- |
|     | All Body             | 2026-09-10T20:00+0500    | error         | error                     |                        |                |                           |
|     | DateTime Query       | 2026-09-10T20:00+0500    | 15:00 Utc     | 2026-09-10T15:00:00Z      | 2026-09-10 15:00:00    | 10 15:00 Unspe | 2026-09-10T15:00:00       |
| Y   | DateTimeOffset Query | 2026-09-10T20:00+0500    | 20:00+05:00   | 2026-09-10T20:00:00+05:00 | 2026-09-10 15:00:00+00 | 10 22:00+07:00 | 2026-09-10T22:00:00+07:00 |
|     |                      |                          |               |                           |                        |                |                           |
|     | DateTime Body        | 2026-09-10T20:00+05[:00] | 22:00 Local   | 2026-09-10T22:00:00+07:00 | 2026-09-10 22:00:00    | 10 22:00 Unspe | 2026-09-10T22:00:00       |
|     | DateTime Query       | 2026-09-10T20:00+05[:00] | 15:00 Utc     | 2026-09-10T15:00:00Z      | 2026-09-10 15:00:00    | 10 15:00 Unspe | 2026-09-10T15:00:00       |
| Y   | DateTimeOffset All   | 2026-09-10T20:00+05[:00] | 20:00+05:00   | 2026-09-10T20:00:00+05:00 | 2026-09-10 15:00:00+00 | 10 22:00+07:00 | 2026-09-10T22:00:00+07:00 |
|     |                      |                          |               |                           |                        |                |                           |
|     | DateTime All         | 2026-09-10T20:00Z        | 20:00 Utc     | 2026-09-10T20:00:00Z      | 2026-09-10 20:00:00    | 10 20:00 Unspe | 2026-09-10T20:00:00       |
| Y   | DateTimeOffset All   | 2026-09-10T20:00Z        | 20:00+00:00   | 2026-09-10T20:00:00+00:00 | 2026-09-10 20:00:00+00 | 11 03:00+07:00 | 2026-09-11T03:00:00+07:00 |
|     |                      |                          |               |                           |                        |                |                           |
|     | DateTime All         | 2026-09-10T20:00         | 20:00 Unspe   | 2026-09-10T20:00:00       | 2026-09-10 20:00:00    | 10 20:00 Unspe | 2026-09-10T20:00:00       |
| Y   | DateTimeOffset All   | 2026-09-10T20:00         | 20:00+07:00   | 2026-09-10T20:00:00+07:00 | 2026-09-10 13:00:00+00 | 10 20:00+07:00 | 2026-09-10T20:00:00+07:00 |

Date only:

| Ok  | Source               | Input text              | Input Runtime | Input Return              | Insert Command         | Query Runtime  | Query Return              |
| --- | -------------------- | ----------------------- | ------------- | ------------------------- | ---------------------- | -------------- | ------------------------- |
|     | All Body             | 2026-09-10Z or +05[:00] | error         | error                     |                        |                |                           |
|     | DateTime Query       | 2026-09-10Z or +05[:00] | 00:00 Utc     | 2026-09-10T00:00:00Z      | 2026-09-10 00:00:00    | 10 00:00 Unspe | 2026-09-10T00:00:00       |
|     | DateTimeOffset Query | 2026-09-10Z or +05[:00] | 00:00+00:00   | 2026-09-10T00:00:00+00:00 | 2026-09-10 00:00:00+00 | 10 07:00+07:00 | 2026-09-10T07:00:00+07:00 |
|     |                      |                         |               |                           |                        |                |                           |
|     | DateTime All         | 2026-09-10              | 00:00 Unspe   | 2026-09-10T00:00:00       | 2026-09-10 00:00:00    | 10 00:00 Unspe | 2026-09-10T00:00:00       |
|     | DateTimeOffset All   | 2026-09-10              | 00:00+07:00   | 2026-09-10T00:00:00+07:00 | 2026-09-09 17:00:00+00 | 10 00:00+07:00 | 2026-09-10T00:00:00+07:00 |

Conclusion:

- Validation for body is stricter than for query.
- Use `DateTimeOffset` when possible.
- Specify offset when possible, especially Z.
- It doesn't matter which offset is set on server.

- postgres `timestamptz` will only accept `DateTimeOffset` with `Offset=0`.
- postgres `timestamptz` will only accept `DateTime` with `DateTimeKind.Utc`.

- postgres `timestamp` will not accept `DateTime` with `DateTimeKind.Utc`.
  - USE `DateTime` with `Kind=Unspecified` with postgres `timestamp`.
  - When save `DateTime` with `Kind=Local` to postgres `timestamp`:
    - Write drop the `Local`, only save the time.
    - Read to `Unspecified`, which is different from original.

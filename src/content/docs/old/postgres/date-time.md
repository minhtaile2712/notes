---
title: Date and time
---

- https://www.postgresql.org/docs/current/datatype-datetime.html#DATATYPE-TIMEZONES
- https://www.postgresql.org/docs/current/view-pg-timezone-names.html
- https://www.postgresql.org/docs/current/view-pg-timezone-abbrevs.html

## Supported date and time types

- `timestamp` = `timestamp without time zone`
- `timestamptz` = `timestamp with time zone`
- `date`
- `time` = `time without time zone`
- `timetz` = `time with time zone` (NOT RECOMMENDED)
- `interval`

## Time resolution

```sh
0.000,001: 1 microsec in Postgres
0.000,000,100: 0.1 microsec / 100 nanosec in Dotnet
```

## Show current time zone

```sql
SHOW timezone;
SELECT current_setting('timezone');
```

## Get list of time zones

```sql
SELECT * FROM pg_timezone_names WHERE utc_offset = '07:00:00';
-- => Asia/Ho_Chi_Minh
SELECT * FROM pg_timezone_abbrevs WHERE utc_offset = '07:00:00';
-- => ICT
```

## Examples

```sql
SELECT date_trunc('day', timestamp with time zone '2001-02-16 20:38:40+00', 'Asia/Ho_Chi_Minh');
SELECT date_trunc('day', timestamp without time zone '2024-06-20 02:47', 'Asia/Ho_Chi_Minh');

SELECT date_trunc('day', timestamp without time zone '2024-06-20 14:47', 'Asia/Ho_Chi_Minh');
SELECT date_trunc('day', timestamp without time zone '2024-06-20 21:47', 'Asia/Ho_Chi_Minh');
SELECT date_trunc('day', timestamp without time zone '2024-06-20 02:47', 'Asia/Ho_Chi_Minh');
```

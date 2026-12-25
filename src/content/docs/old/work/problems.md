---
title: problems
---

# problems

Keywords: tmt problems, work problems.

## new machine

- Generate timezone at `setting:10010` service.
- Initialize service package at `authen:10009` service.
- Import location data at `public:10012` service.

## Validate an input:

```cs
input = input?.Trim();

// optional
if (input.IsNullOrEmpty())
  input = null;
else if (input.IsBad())
  throw new Exception();
else
 input.Retouch();

// required
if (input.IsNullOrEmpty() || input.IsBad())
  throw new Exception();
else
 input.Retouch();
```

## Kiểm tra tên trùng nhau:

- Không phân biệt hoa/thường: ToLower()
- Không phân biệt có dấu: ToUnsigned()

## Service PublicManagement lỗi

Import location data

```sh
docker run --rm -i -e PGPASSWORD=CHANGE_ME postgres:15-alpine \
pg_dump -h pgsql02.dev.tmtco.org -d wionpos_devv3_public -U wionpos_team -aO -Fc -t '"AppCities"' -t '"AppDistricts"' -t '"AppWards"' | \
docker run --rm -i -e PGPASSWORD="Postgres123" postgres:15-alpine \
pg_restore -h host.docker.internal -d wionpos_dev_public -U postgres -aO
```

## Lỗi phân quyền

Vào redis xóa các Keys: `PermissionManagement:pn:R,t:*`

## Seed permission khi thêm quyền

Check tenant đã seed ở key này (redis):

```
c
  TPos.Authentication.Businesses.SeededTenant,k
    WiOnPos.Authentication
```

## Write API doc

For enum, write API doc like this:

```cs
/// <summary>
/// Các lựa chọn thời gian đặt trước:
/// - 0: Hôm nay
/// - 1: Hôm qua
/// - 2: Tuần này
/// </summary>
public enum DateRangePreset
{
    Today,
    Yesterday,
    ThisWeek,
}
```

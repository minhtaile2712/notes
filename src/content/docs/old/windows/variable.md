---
title: variable
---

# variable

## variable

```powershell
# list
gv

# set
$foo="bar"

# get
$foo
${foo}
(gv foo).Value

$myObj.PropertyName
```

## environment variable

```powershell
# list
ls env:

# set
$env:foo = "bar"
[System.Environment]::SetEnvironmentVariable("foo", "bar", "Process")
# set permanent
[System.Environment]::SetEnvironmentVariable("foo", "bar", "User")
[System.Environment]::SetEnvironmentVariable("foo", "bar", "Machine")

# get
$env:foo

# remove
$env:foo = ''
$env:foo = ""
$env:foo = $null
```

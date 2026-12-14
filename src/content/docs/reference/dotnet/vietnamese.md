---
title: vietnamese
---

# Vietnamese

- `Unicode` is a standard.
- Type a unicode character:
  - Win: Type the code points then hit Alt+x. E.g: 6c49 Alt+x
  - Mac: Switch to `Unicode Hex Input` keyboard, hold down `Option (⌥)` while typing 6c49, then release `Option`.
  - Linux: `Ctrl+Shift+U` `6c49` `Enter`/`Space`
- Unicode NFC (composed) is better than NFD (decomposed) for Vietnamese.

## Print out code points

```cs
void PrintCodePoints(string s)
{
    foreach (ushort c in s)
        Console.Write("{0:x4} ", c);
    Console.WriteLine();
}
```

## Detect Vietnamese

```cs
class Program
{
    static void Main(string[] args)
    {
        string myString = "Tài";
        if (HasNonASCIIChars(myString))
        {
            Console.WriteLine("Invalid");
        }
        else
            Console.WriteLine("OK");
    }

    static bool HasNonASCIIChars(string str)
    {
        return (System.Text.Encoding.UTF8.GetByteCount(str) != str.Length);
    }
}
```

## Remove diacritics (remove diacritical marks)

```cs
string RemoveDiacritics(string text)
{
    if (string.IsNullOrWhiteSpace(text)) return text;

    var norm = text.Normalize(NormalizationForm.FormD);
    var sb = new StringBuilder(norm.Length);

    foreach (var c in norm)
        if (c == 'đ') sb.Append('d');
        else if (c == 'Đ') sb.Append('D');
        else if (CharUnicodeInfo.GetUnicodeCategory(c) !=
            UnicodeCategory.NonSpacingMark) sb.Append(c);

    return sb.ToString();
}
```

## Matching Vietnamese

Search

```cs
using System.Globalization;

var str = "Quét nhà";
var input = " quet";
var s = input.Trim();

CompareInfo ci = CultureInfo.InvariantCulture.CompareInfo;
CompareOptions co = CompareOptions.IgnoreNonSpace | CompareOptions.IgnoreCase;
bool found = ci.IndexOf(str, s, co) >= 0;
Console.WriteLine($"Found: {found}"); // Returns True
```

Compare

```cs
using System.Globalization;

string str1 = "Di Chứng";
string str2 = "đi chung";

CompareInfo ci = CultureInfo.InvariantCulture.CompareInfo;
CompareOptions co = CompareOptions.IgnoreNonSpace | CompareOptions.IgnoreCase;
bool isEqual = ci.Compare(str1, str2, co) == 0;
Console.WriteLine($"isEqual: {isEqual}"); // Returns True
```

## Matching Vietnamese in DBs

Tìm không dấu, bất kể viết hoa.

Postgres: Chỉ compare, không search (dùng Contains()) được.

```sql
CREATE COLLATION ci_ai (provider = icu, locale = 'und-u-ks-level1', deterministic = false);
SELECT * FROM pg_collation;
.UseCollation("ci_ai")
```

SQL Server: : compare và search đều được.

```sh
.UseCollation("SQL_Latin1_General_CP1_CI_AI")
```

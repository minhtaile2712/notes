---
title: vietnamese
---

- `Unicode` is a standard.
  Unicode is a universal catalog that gives every character a number,
  called a code point, written U+ followed by hexadecimal digits.
  Unicode says which number a character is.
  It doesn't by itself say how to store that number as bytes. That is the job of an encoding.

- Type a unicode character:
  - Win: Type the code points then hit Alt+x. E.g: 6c49 Alt+x
  - Mac: Switch to `Unicode Hex Input` keyboard, hold down `Option (⌥)` while typing 6c49, then release `Option`.
  - Linux: `Ctrl+Shift+U` `6c49` `Enter`/`Space`
- Unicode NFC (composed) is better than NFD (decomposed) for Vietnamese.

## Invariant mode

Persistent: https://learn.microsoft.com/en-us/dotnet/core/runtime-config/globalization#invariant-mode

Temporary:

```sh
# Inline Environment Variable
DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1 dotnet run

# MSBuild Command-Line Property
dotnet run /p:InvariantGlobalization=true
```

## UTF Handling

```
UTF-16 splits any code point above U+FFFF into two 16-bit halves, called a surrogate pair.

Used a tool

A C# char holds only 16 bits (maximum U+FFFF), so U+1F600 doesn't fit in one.

1. Subtract 0x10000

0x1F600 - 0x10000 = 0x0F600

2. Write the result as 20 bits and split it in half

0x0F600 = 0000111101 1000000000
          high 10    low 10
          = 0x03D    = 0x200

3. Add each half to its surrogate base

high: 0xD800 + 0x03D = 0xD83D
low:  0xDC00 + 0x200 = 0xDE00

The ranges D800–DBFF (high) and DC00–DFFF (low) are reserved for this purpose and never assigned to characters, so a decoder can tell that a 16-bit unit is half of a pair.

To decode, reverse the steps:

0x10000 + ((0xD83D - 0xD800) << 10) + (0xDE00 - 0xDC00) = 0x1F600

In C#, char.ConvertFromUtf32(0x1F600) returns the two-char string, and char.ConvertToUtf32('\uD83D', '\uDE00') gives back 0x1F600.
```

## Print Unicode code point dump

```cs
void PrintCodePoints(string s) => Console.WriteLine(Dump(s));
string Dump(string s) =>
   string.Join(" ", s.Select(c => $"U+{(ushort)c:X4}"));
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

## Matching Vietnamese

Compare and search:

```cs
using System.Globalization;

CompareInfo ci = CultureInfo.InvariantCulture.CompareInfo;
CompareOptions co = CompareOptions.IgnoreNonSpace | CompareOptions.IgnoreCase;

string str1 = "Di Chứng";
string str2 = "đi chung";
string term = "chúng";
bool equal = ci.Compare(str1, str2, co) == 0;
bool found = ci.IndexOf(str1, term, co) >= 0;
```

- It depends on the globalization setup (ICU on Linux/macOS).
- It silently breaks in invariant mode.
- It'slower because each comparison goes through the collation engine.

Better way:

```cs
public static class ViText
{
    public static string RemoveDiacritics(string? text)
    {
        if (string.IsNullOrEmpty(text)) return text ?? "";
        if (Ascii.IsValid(text)) return text;   // .NET 8+

        var norm = text.Normalize(NormalizationForm.FormD);
        var sb = new StringBuilder(norm.Length);

        foreach (var c in norm)
        {
            if (c == 'đ') sb.Append('d');
            else if (c == 'Đ') sb.Append('D');
            else if (CharUnicodeInfo.GetUnicodeCategory(c) != UnicodeCategory.NonSpacingMark)
                sb.Append(c);
        }
        return sb.ToString().Normalize(NormalizationForm.FormC);
    }

    // Normalized key: no diacritics, lower-case, trimmed
    public static string Key(string? s) =>
        RemoveDiacritics(s).Trim().ToLowerInvariant();

    public static bool ContainsVi(string haystack, string needle) =>
        Key(haystack).Contains(Key(needle), StringComparison.Ordinal);

    public static bool EqualsVi(string a, string b) =>
        string.Equals(Key(a), Key(b), StringComparison.Ordinal);
}

ViText.ContainsVi("Quét nhà", " quet");      // true
ViText.EqualsVi("Di Chứng", "đi chung");     // true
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

## Count

```cs
// count number of UTF-16 chars
string.Length("👍🏽");

// count code points
Console.WriteLine(str.EnumerateRunes().Count()); // 1

// count user-perceived characters (grapheme clusters),
Console.WriteLine(new StringInfo("👍🏽").LengthInTextElements);
```

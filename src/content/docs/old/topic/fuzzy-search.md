---
title: fuzzy-search
---

# Fuzzy Search

SQL query

```sh
CREATE EXTENSION IF NOT EXISTS pg_trgm;
# If use index,
# GIN excels at searching text but is slower to update
# GiST is faster for updates and excellent for spatial/geospatial data
# CREATE INDEX idx_addresses_searchable_trgm ON addresses USING GIN (searchablestring gin_trgm_ops);

SELECT *, similarity("SearchableString", 'dong thap') AS score
FROM public."AppWards"
WHERE "SearchableString" % 'dong thap'
# WHERE similarity("SearchableString", 'dong thap') >= 0.3 (pg_trgm.similarity_threshold)
ORDER BY score DESC
LIMIT 10;
```

EF Core query

```csharp
var dbSet = await GetDbSetAsync();
var result = await dbSet
    .OrderByDescending(x => EF.Functions.TrigramsSimilarity(x.SearchableString, searchTerm))
    .Take(limit)
    .ToListAsync();
return result;
```

In-memory with FuzzySharp

```csharp
text = text.ToNonUnicode().ToLower();
var query = new NewAdminDiv { SearchableString = text };
var result = Process
    .ExtractTop(query, _newAdminDivDict.Values, address => address.SearchableString, limit: numberOfResults)
    .Select(x => new NewAdminDivDto
    {
        CityCode = x.Value.CityCode,
        CityName = x.Value.CityName,
        WardCode = x.Value.WardCode,
        WardName = x.Value.WardName
    })
    .ToList();
return result;
```

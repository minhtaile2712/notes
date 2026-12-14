---
title: sortingandpaging
---

```
page 0: skip 0    limit 1000: find 1000 return 1000
page 1: skip 1000 limit 1000: find 2000 return 1000
page 2: skip 2000 limit 1000: find 3000 return 1000
...
page i: skip i*N  limit N   : find (i+1)*N return N

page 5000: skip 5 000 000 limit 1000: find 5 001 000 return 1000
```

---
title: facts
---

# facts

DirectoryInfo().Parent is better than Directory.GetParent(DirectoryInfo().FullName);

Dotnet: Long (X) => Lat (Y)
Google: Lat => Long

Transient (Short) =x=> Scoped (Medium) =x=> Singleton (Long)
Singleton (Long) ==> Scoped (Medium) =~=> Transient (Short)

Delegate: may have no or more parameters

- Action: does not return a value
- Func: returns a value

`Console.ReadLine();` is better than `while (true) ;`: not wasting CPU

Task.Delay(): asynchronous, non-blocking
Thread.Sleep(): synchronous, blocking

Enum documentation:

- Shown on swagger/redoc: property that uses Enum , Enum itself
- To describe values, write docs on Enum itself, not on each value.
- Use `- 0: Today` to describe each value

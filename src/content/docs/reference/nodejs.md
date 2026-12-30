---
title: nodejs
---

# Node.js

- **pnpm** is better than **yarn v4**.
- Listen on privileged ports (0 to 1023): `sudo $(which node) index.js`.

## Usage

### Format strings

```js
let num = 1;
let str = num.toString().padStart(4, '0');
console.log(str);
// => 0001
```

### Tasks

```js
const tasks = ['hello', 'world'];

function doTaskAsync(name) {
  console.log(name, 'task started 1');
  return new Promise((resolve) => {
    console.log(name, 'task started 2');
    setTimeout(() => {
      console.log(name, 'task completed 1');
      resolve();
      console.log(name, 'task completed 2');
    }, 2000);
    console.log(name, 'task started 3');
  });
}

async function main() {
  // Do tasks parallelly, concurrently
  await Promise.all(tasks.map(doTaskAsync));
  // Do tasks sequentially
  for (const task of tasks) await doTaskAsync(task);
}
main();
```

```js
// Delay
const delay = (t) => new Promise((r) => setTimeout(r, t));

// Debounce
const debounce = (fn, ms) => {
  let t;
  return (...args) => {
    clearTimeout(t);
    t = setTimeout(() => fn(...args), ms);
  };
};

// Throttle
const throttle = (fn, ms) => {
  let last = 0;
  return (...args) => {
    if (Date.now() - last >= ms) {
      last = Date.now();
      fn(...args);
    }
  };
};

input.addEventListener('input', debounce(search, 300));
window.addEventListener('scroll', throttle(onScroll, 100));
```

---
title: nodejs
---

# Node.js

- `pnpm` is better than `yarn v4`.
- Listen on privileged ports (0 to 1023): `sudo $(which node) index.js`.

## Installation

```sh
# sudo apt update && sudo apt install -y unzip
curl -fsSL https://fnm.vercel.app/install | bash
fnm install --latest

# sudo apt update && sudo apt install -y libatomic1
npm i -g npm@latest
npm i -g pnpm@latest
```

## Usage

### Format strings

```js
let num = 1;
let str = num.toString().padStart(4, '0');
console.log(str);
// => 0001
```

### Serve static files

```sh
npm i -g serve
cd project-directory
serve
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

Delay function

```js
const delay = (t) => new Promise((r) => setTimeout(r, t));
```

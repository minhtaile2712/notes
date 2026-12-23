---
title: transmission
---

# transmission

Keywords: linux torrent

## Installation

Install `transmission` with GUI
`sudo apt install transmission`

```sh
rm ~/.config/transmission/resume/*.resume
rm ~/.config/transmission/torrents/*.torrent

transmission-cli ./iso.torrent
transmission-cli https://example.com/iso.torrent
```

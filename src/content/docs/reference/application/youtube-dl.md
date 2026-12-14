---
title: youtube-dl
---

# youtube-dl

https://askubuntu.com/questions/423508/can-i-directly-download-audio-using-youtube-dl

```sh
sudo curl -L https://github.com/yt-dlp/yt-dlp/releases/latest/download/yt-dlp -o /usr/local/bin/yt-dlp
sudo chmod a+x /usr/local/bin/yt-dlp

yt-dlp -f 'bestaudio' "https://youtu.be/kSeRv9Afg_E"
# yt-dlp -f 'bestaudio[ext=m4a]' "https://youtu.be/kSeRv9Afg_E"
```

The Next Episode (Instrumental): https://youtu.be/kSeRv9Afg_E
Still D.R.E. (Instrumental): https://youtu.be/3MufzuaKfZg

---
title: sftp
---

# sftp

```sh
# Connect
sftp user@host
sftp root@192.168.10.2:/var/lib/vz/template/iso/
# or with port
sftp -P 2222 user@host

# Basic navigation
ls        # list remote files
pwd       # remote directory
cd dir    # change remote dir

lls       # list local files
lpwd      # local directory
lcd dir   # change local dir

# Transfer files
get file.txt              # remote → local
put file.txt              # local → remote

get -r remote_dir         # download directory
put -r local_dir          # upload directory

# Resume a transfer on Windows clients, Linux servers
reget bigfile.iso
reput bigfile.iso

# File management (remote)
mkdir dir
rm file
rmdir dir
mv old new
chmod 644 file

# Non-interactive (scripts / one-liners)
sftp user@host:/remote/file /local/dir

# Batch mode:
sftp user@host << EOF
cd /var/www
put index.html
bye
EOF

# Exit
bye
# or
exit
```

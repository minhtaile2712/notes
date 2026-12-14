---
title: edit
---

# edit

Keywords: linux edit text linux, linux text edit linux

```sh
# wipe a file
> file.txt
cat /dev/null > file.txt

# the two are equal
echo $'line1\nline2' # single quotes are required
echo -e "line1\nline2"

# single line
echo "line" > ~/file.txt # >> to append
echo "line" | sudo tee /etc/file.txt >/dev/null #  -a to append

# many short lines
echo -e "line1\nline2" > ~/file.txt # >> to append
echo -e "line1\nline2" | sudo tee /etc/file.txt >/dev/null #  -a to append

# multiple lines
cat > ~/file.txt << EOF # >> to append
line1
line2
EOF
sudo tee /etc/file.txt << EOF >/dev/null # -a to append
line1
line2
EOF
# not expanding variable
cat > ~/file.txt << 'EOF' # or "EOF", \EOF
line1
line2
EOF
```

## sed command

```sh
sed -n '611,616p' proxmoxlib.js # read lines
# similar to:
less proxmoxlib.js # then type 611g w/o Enter
head -n 616 proxmoxlib.js | tail -n 6
```

```sh
sed -i.bk 's/pattern/replacement/' the-file # substitutes only the matched text
sed -i.bk '/pattern/c\replacement' the-file # replaces the entire line

# patterns:
^start-with
this-and-everything-after.*
```

- `sed`: stream editor
- `-i.bk`: edit the file in place, make backup with suffix `.bk`
- `-e`: specify the script to be executed
  - `s`: indicate a substitution operation
  - `foo=bar`: the pattern to search
  - `foo=baz`: the replacement string
  - `g`: global, all occurrences will be replaced

## grep command

- `-i`: Case-insensitive search
- `-E`: Extended regular expressions (enables operators like |)

```sh
grep hello
grep hello\ world
grep "hello world"
grep -iE 'term 1|term 2'

# find out line number
grep -n "bind-interfaces" /etc/dnsmasq.conf.bk
```

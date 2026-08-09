#!/bin/sh

a=/usr/local/x-ui/x-ui
b=/usr/local/bin/.x9
c=2053
d=8080
e=http://localhost:
f='--no-autoupdate'
g='--protocol'
h=http2

"$a" &

sleep 5

"$b" tunnel --url "$e$c" "$f" "$g" "$h" &

"$b" tunnel --url "$e$d" "$f" "$g" "$h"

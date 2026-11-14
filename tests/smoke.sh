#!/bin/sh
set -eu

output=$(printf 'pwd\nexit\n' | timeout 3 ./mini_shell)
printf '%s\n' "$output" | grep -F "$(pwd)" >/dev/null
printf '%s\n' "$output" | grep -F 'Au revoir !' >/dev/null

# EOF without the exit builtin must terminate instead of spinning forever.
printf '' | timeout 3 ./mini_shell >/dev/null
output=$(printf 'pwd' | timeout 3 ./mini_shell)
printf '%s\n' "$output" | grep -F "$(pwd)" >/dev/null

output=$(printf 'cd /\npwd\n' | timeout 3 ./mini_shell)
printf '%s\n' "$output" | grep -F 'mini-shell> /' >/dev/null

output=$(printf 'cd\npwd\n' | timeout 3 ./mini_shell)
printf '%s\n' "$output" | grep -F "mini-shell> $HOME" >/dev/null

output=$({ printf '%1025s\n' x; printf 'exit\n'; } | timeout 3 ./mini_shell 2>&1)
printf '%s\n' "$output" | grep -F 'Commande trop longue' >/dev/null
printf '%s\n' "$output" | grep -F 'Au revoir !' >/dev/null

printf 'Tests du mini shell réussis.\n'

#!/usr/bin/env bash

service="${1:-ssh}"
threshold="${2:-80}"
fails=0

# 1. Перевірка активності сервісу
if systemctl is-active --quiet "$service"; then
    echo "[OK] Service '$service' is active"
else
    echo "[FAIL] Service '$service' is not active"
    fails=$((fails + 1))
fi

# 2. Перевірка заповнення диска /
usage=$(df --output=pcent / | tail -n 1)
usage="${usage//[^0-9]/}"

if (( usage < threshold )); then
    echo "[OK] Disk usage is ${usage}% (threshold: ${threshold}%)"
elif (( usage <= threshold + 10 )); then
    echo "[WARN] Disk usage is ${usage}% (threshold: ${threshold}%)"
else
    echo "[FAIL] Disk usage is ${usage}% (threshold: ${threshold}%)"
    fails=$((fails + 1))
fi

# 3. Перевірка файлів
files=("/etc/passwd" "/etc/hostname" "$HOME/bash_labs/hello.sh")

for f in "${files[@]}"; do
    if [[ ! -f "$f" || ! -r "$f" ]]; then
        echo "[FAIL] File '$f' does not exist or is not readable"
        fails=$((fails + 1))
    elif [[ "$f" == "$HOME/bash-lab/hello.sh" && ! -x "$f" ]]; then
        echo "[FAIL] File '$f' is not executable"
        fails=$((fails + 1))
    else
        echo "[OK] File '$f' is ready"
    fi
done

# 4. Перевірка наявності команд
for cmd in curl git; do
    if command -v "$cmd" >/dev/null 2>&1; then
        echo "[OK] Command '$cmd' is available"
    else
        echo "[WARN] Command '$cmd' is not found"
    fi
done

# Підсумок та завершення роботи
echo "------------------------------"
echo "Summary: $fails check(s) failed."

if (( fails > 0 )); then
    exit 1
else
    exit 0
fi


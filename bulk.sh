#!/usr/bin/env bash
shopt -s nullglob

dir="${1:-.}"
dry="${DRY_RUN:-0}"

if [[ ! -d "$dir" ]]; then
    echo "Помилка: каталог '$dir' не існує." >&2
    exit 1
fi

processed=0
skipped=0
total_size=0
today=$(date +%F)

for f in "$dir"/*.log; do
    # Перевіряємо, чи це звичайний файл (-f) і чи він не порожній (-s)
    if [[ ! -f "$f" || ! -s "$f" ]]; then
        echo "Пропущено (не звичайний файл або порожній): $f"
        ((skipped++)) || true
        continue
    fi

    backup="${f%.log}_${today}.log.bak"
    size=$(stat -c %s "$f")

    if [[ "$dry" == "1" ]]; then
        echo "cp -n -- $(printf '%q' "$f") $(printf '%q' "$backup")"
    else
        cp -n -- "$f" "$backup"
    fi

    ((processed++)) || true
    total_size=$((total_size + size))
done

echo "--- Підсумок ---"
echo "Оброблено: $processed"
echo "Пропущено: $skipped"
echo "Сумарний розмір: $total_size байт"


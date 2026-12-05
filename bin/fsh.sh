#!/usr/bin/env bash
set -u

if [[ $# -lt 1 ]]; then
    echo "Использование: $0 <папка1> [папка2 ...]" >&2
    exit 1
fi

# --- Проверка, что все пути существуют и являются директориями -------------
for dir in "$@"; do
    if [[ ! -e "$dir" ]]; then
        echo "Ошибка: путь не существует: $dir" >&2
        exit 1
    fi
    if [[ ! -d "$dir" ]]; then
        echo "Ошибка: не директория: $dir" >&2
        exit 1
    fi
done
for dir in "$@"; do
    find "$dir" -type f -print0 |
    while IFS= read -r -d '' file; do
        echo "================================================================"
        echo "ФАЙЛ: $file"
        echo "----------------------------------------------------------------"

        if file --mime "$file" 2>/dev/null | grep -q 'charset=binary'; then
            echo "[бинарный файл — содержимое не выводится]"
        else
            cat -- "$file" 2>/dev/null || echo "[не удалось прочитать файл]"
        fi
        echo
    done
done

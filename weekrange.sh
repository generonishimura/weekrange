#!/bin/bash
b=0 a=0 day="" fetch_holidays=""
while [[ $# -gt 0 ]]; do
  case $1 in
    -b)  b=$2; shift 2;;
    -a)  a=$2; shift 2;;
    -ba|-ab) b=$2 a=$2; shift 2;;
    -d)  day=$2; shift 2;;
    --fetch-holidays) fetch_holidays=${2:-$(date +%Y)}; shift; [[ $1 =~ ^[0-9]+$ ]] && shift;;
    *)   shift;;
  esac
done

# --fetch-holidays: fetch holiday data and save to holidays.txt
if [[ -n $fetch_holidays ]]; then
  script_dir=$(cd "$(dirname "$0")" && pwd)
  url="https://holidays-jp.github.io/api/v1/${fetch_holidays}/date.json"
  json=$(curl -sf "$url") || { echo "Failed to fetch holidays for $fetch_holidays" >&2; exit 1; }
  echo "$json" | tr -d '{}' | tr ',' '\n' | tr -d '"' | sed 's/^ *//' | while IFS=: read -r d name; do
    [[ -z $d ]] && continue
    echo "${d//-//} ${name# }"
  done | sort > "$script_dir/holidays.txt"
  echo "Saved to $script_dir/holidays.txt"
  exit 0
fi

dow=$(date +%u)
to_mon=$((1 - dow))

# -d: show specific day of week
if [[ -n $day ]]; then
  case $day in
    mon) day_off=0;; tue) day_off=1;; wed) day_off=2;;
    thu) day_off=3;; fri) day_off=4;; sat) day_off=5;; sun) day_off=6;;
    *)   echo "Invalid day: $day (use mon-sun)" >&2; exit 1;;
  esac
  for w in $(seq -$b $a); do
    total=$((to_mon + w * 7 + day_off))
    sign="+"; [[ $total -lt 0 ]] && sign=""
    date -v${sign}${total}d +%Y/%m/%d
  done | tee >(pbcopy)
  exit 0
fi

# Default: Mon~Fri range
for w in $(seq -$b $a); do
  mon=$((to_mon + w * 7))
  fri=$((mon + 4))
  sign_m="+"; [[ $mon -lt 0 ]] && sign_m=""
  sign_f="+"; [[ $fri -lt 0 ]] && sign_f=""
  date -v${sign_m}${mon}d +%Y/%m/%d
  date -v${sign_f}${fri}d +%Y/%m/%d
done | paste -d'~' - - | tee >(pbcopy)

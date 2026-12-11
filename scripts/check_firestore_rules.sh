#!/usr/bin/env bash
# يتأكد أن نسخة firestore.rules في الداشبورد مطابقة لنسخة تطبيق elzefir.
# الاستخدام: scripts/check_firestore_rules.sh [مسار أو رابط قواعد التطبيق] [مسار قواعد الداشبورد]
set -euo pipefail

here="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
source_path="${1:-$here/../elzefir/firestore.rules}"
dash_rules="${2:-$here/firestore.rules}"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT

case "$source_path" in
  http://*|https://*) curl -fsSL "$source_path" -o "$tmp" ;;
  *) cp "$source_path" "$tmp" ;;
esac

if ! diff -u "$tmp" "$dash_rules"; then
  echo "خطأ: firestore.rules غير متطابقة ($source_path مقابل $dash_rules)" >&2
  exit 1
fi

echo "firestore.rules متطابقة"

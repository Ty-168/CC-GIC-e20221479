#!/bin/bash
# render-menu.sh — rebuilds /var/www/html/menu.html from the canteen database.
# Install at /usr/local/bin/render-menu.sh and run as root:
#   sudo /usr/local/bin/render-menu.sh
# Credentials come only from /etc/canteen/db.cnf (root-only, mode 600).
set -euo pipefail

STUDENT_NAME="LIM Kity"
STUDENT_ID="e20221479"

CNF=/etc/canteen/db.cnf
OUT=/var/www/html/menu.html

# --defaults-extra-file must be the FIRST option.
TABLE_HTML=$(mysql --defaults-extra-file="$CNF" --html canteen \
  -e "SELECT id, item_name, price_usd, added_by FROM menu_items ORDER BY id")
DB_TIME=$(mysql --defaults-extra-file="$CNF" -N -B canteen -e "SELECT NOW()")

TMP=$(mktemp)
cat > "$TMP" <<EOF
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <title>Canteen Menu</title>
  <style>
    body { font-family: sans-serif; max-width: 720px; margin: 2rem auto; }
    table { border-collapse: collapse; width: 100%; }
    th, td { border: 1px solid #999; padding: 6px 10px; text-align: left; }
    th { background: #eee; }
  </style>
</head>
<body>
  <h1>Canteen Menu — ${STUDENT_NAME} (${STUDENT_ID})</h1>
  ${TABLE_HTML}
  <p><strong>Database time:</strong> ${DB_TIME}</p>
</body>
</html>
EOF

# Replace the page in one step, readable by Apache.
install -m 644 -o root -g root "$TMP" "$OUT"
rm -f "$TMP"
echo "menu.html rebuilt at ${DB_TIME}"

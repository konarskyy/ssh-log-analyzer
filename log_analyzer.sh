#!/bin/bash

LOG_FILE="/var/log/auth.log"
THRESHOLD=3

echo "=================================="
echo " Analizator logow SSH"
echo " $(date '+%Y-%m-%d %H:%M:%S')"
echo "=================================="

# --- 1. Nieudane próby logowania ---
echo ""
echo "[1] Nieudane proby logowania (Failed password):"
echo "--------------------------------------------------"
sudo grep "Failed password" "$LOG_FILE" | grep -oP 'from \K[\d.]+' | sort | uniq -c | sort -rn

# --- 2. Nieistniejący użytkownicy ---
echo ""
echo "[2] Proby logowania na nieistniejacych uzytkownikow:"
echo "--------------------------------------------------"
sudo grep "Invalid user" "$LOG_FILE" | grep -oP 'Invalid user \K\S+' | sort | uniq -c | sort -rn

# --- 3. Wykrywanie brute force ---
echo ""
echo "[3] Potencjalny brute force (>$THRESHOLD prob z jednego IP):"
echo "--------------------------------------------------"
sudo grep "Failed password\|Invalid user" "$LOG_FILE" | grep -oP 'from \K[\d.]+' | sort | uniq -c | sort -rn | while read count ip; do
    if [ "$count" -gt "$THRESHOLD" ]; then
        echo "  [ALARM] $ip -- $count prob"
    else
        echo "  [OK]    $ip -- $count prob"
    fi
done

# --- 4. Statystyki ogólne ---
echo ""
echo "[4] Statystyki koncowe:"
echo "--------------------------------------------------"
FAILED=$(sudo grep -c "Failed password" "$LOG_FILE" 2>/dev/null || echo 0)
INVALID=$(sudo grep -c "Invalid user" "$LOG_FILE" 2>/dev/null || echo 0)
echo "  Lacznie nieudanych logowan: $FAILED"
echo "  Lacznie nieznanych uzytkownikow: $INVALID"

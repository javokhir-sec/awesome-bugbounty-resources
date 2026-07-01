#!/bin/bash
# 🔍 Param Miner - Extract parameters from URLs for fuzzing
# Usage: ./param-miner.sh urls.txt

URLFILE="$1"

echo "[*] Extracting parameters from URLs..."
cat "$URLFILE" | grep '=' | qsreplace '' | sort -u > params-urls.txt

echo "[*] Extracting unique parameter names..."
cat params-urls.txt | grep -oP '\?(.*?)(&|$)' | tr '&' '\n' | cut -d'=' -f1 | sort -u > params-names.txt

echo "[*] Parameter reflection check for XSS..."
for param in $(cat params-names.txt); do
    for url in $(head -20 params-urls.txt); do
        echo "$url&$param=test123" >> params-for-reflection.txt
    done
done

echo "[*] Phase 2 - Testing for open redirects..."
cat "$URLFILE" | grep -E 'redirect=|url=|next=|return=|goto=|target=' | sort -u > redirect-params.txt

echo ""
echo "[*] Results:"
echo "    Parameterized URLs: $(wc -l < params-urls.txt)"
echo "    Unique parameters:  $(wc -l < params-names.txt)"
echo "    Redirect params:    $(wc -l < redirect-params.txt)"
echo ""
echo "[*] Next: fuzz parameters with ffuf or nuclei"

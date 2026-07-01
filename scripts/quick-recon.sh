#!/bin/bash
# 🚀 Quick Recon Script - Automates initial reconnaissance
# Usage: ./quick-recon.sh target.com

TARGET="$1"
OUTDIR="recon-$TARGET"

if [ -z "$TARGET" ]; then
    echo "Usage: $0 <target.com>"
    exit 1
fi

mkdir -p "$OUTDIR"
echo "[*] Starting recon on: $TARGET"

# Subdomain enumeration
echo "[+] Running subfinder..."
subfinder -d "$TARGET" -silent > "$OUTDIR/subs.txt" 2>/dev/null
echo "[+] Running assetfinder..."
assetfinder --subs-only "$TARGET" >> "$OUTDIR/subs.txt" 2>/dev/null

# Deduplicate
sort -u "$OUTDIR/subs.txt" -o "$OUTDIR/subs.txt"
SUBS=$(wc -l < "$OUTDIR/subs.txt")
echo "[*] Found $SUBS unique subdomains"

# HTTP probing
echo "[+] Probing for live hosts..."
cat "$OUTDIR/subs.txt" | httpx -silent -o "$OUTDIR/live.txt" 2>/dev/null
LIVE=$(wc -l < "$OUTDIR/live.txt")
echo "[*] $LIVE live hosts found"

# URL discovery
echo "[+] Fetching historical URLs via gau..."
cat "$OUTDIR/live.txt" | gau --threads 10 > "$OUTDIR/urls.txt" 2>/dev/null
URLS=$(wc -l < "$OUTDIR/urls.txt")
echo "[*] Collected $URLS URLs"

# Quick vulnerability scan
echo "[+] Running nuclei for quick wins..."
nuclei -l "$OUTDIR/live.txt" -t cves/ -t exposures/ -t misconfiguration/ -silent -o "$OUTDIR/nuclei.txt" 2>/dev/null
echo "[*] Nuclei scan complete"

# Port scanning top 1000
echo "[+] Running nmap top 1000 ports..."
nmap -iL "$OUTDIR/live.txt" --top-ports 1000 -T4 -oA "$OUTDIR/nmap" 2>/dev/null

echo ""
echo "============================================="
echo " 🏁 Recon Complete! Results saved to $OUTDIR/"
echo "============================================="
echo " Subdomains:  $SUBS"
echo " Live hosts:  $LIVE"
echo " Total URLs:  $URLS"
echo ""
echo " Next steps:"
echo "  1. Review nuclei results:  cat $OUTDIR/nuclei.txt"
echo "  2. Check URLs for params:  cat $OUTDIR/urls.txt | grep '=' | sort -u"
echo "  3. Run ffuf on live hosts: for host in \$(cat $OUTDIR/live.txt); do ffuf -u \$host/FUZZ -w wordlist.txt; done"

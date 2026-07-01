# 🔬 Web Application Security Testing Methodology

> My personal methodology for finding real-world vulnerabilities in web applications.
> Based on 65+ vulnerabilities discovered across 12 production targets.

---

## 🧠 Mindset

1. **Think like a developer** — understand the code flow
2. **Map before you hack** — complete the recon phase fully
3. **One feature at a time** — test each functionality deeply
4. **Automate the boring stuff** — scripts for recon, manual for logic

---

## ⏱️ Time Allocation

| Phase | Time | Focus |
|-------|------|-------|
| Recon | 30% | Subdomains, endpoints, tech stack |
| Mapping | 20% | Feature inventory, data flow |
| Testing | 40% | Vulnerability hunting |
| Reporting | 10% | PoC, severity, writeup |

---

## 🔍 1. Reconnaissance

```
Target → Subdomains → Live Hosts → URLs → Parameters → Test
```

### Commands I Run:
```bash
# Passive enumeration
subfinder -d target.com -o subs.txt
amass enum -passive -d target.com -o subs2.txt
cat subs*.txt | sort -u > all-subs.txt

# Live check
cat all-subs.txt | httpx -o live.txt

# Historical URLs
cat live.txt | gau | sort -u > urls.txt

# Parameters from JS
cat live.txt | waybackurls | grep '\.js$' | sort -u | while read url; do
  curl -s "$url" | grep -oP '(?<=["\x27])[a-zA-Z0-9_]+(?==["\x27])' >> params.txt
done
```

---

## 🗺️ 2. Feature Mapping

Create a spreadsheet with:
- Every endpoint discovered
- What it does (read, write, delete)
- Auth required?
- Parameters accepted
- Content-Type / response type

**Pro tip**: If you can't explain a feature in one sentence, you don't understand it enough to hack it.

---

## 💉 3. Testing by Vulnerability Class

### SQL Injection — My Approach

1. Start with error-based testing (single quote, double quote)
2. If error: confirm with `' OR '1'='1` and `' AND '1'='2`
3. If blind: use time-based (`WAITFOR DELAY`, `SLEEP(5)`)
4. Run sqlmap with `--level=3 --risk=2` if confirmed
5. **Always test POST params, headers, cookies** — not just GET

### XSS — My Approach

1. Quick test: `<h1>test</h1>` — see if HTML renders
2. If reflected: try `<img src=x onerror=alert(1)>`
3. If filtered: try event handlers (`onmouseover`, `ontoggle`)
4. Check CSP headers first — no point if script-src is strict
5. DOM XSS: grep for `innerHTML`, `eval()`, `document.write()` in JS

### Access Control — Most Overlooked

1. Login as User A, note all endpoints + parameters
2. Login as User B, try to access User A's resources
3. Try without authentication at all
4. Change `id=`, `user_id=`, `uuid=`, `order_id=` — IDOR goldmine
5. Admin panel discovery: `/admin`, `/manage`, `/dashboard`, `/cms`

### File Upload → RCE

1. Upload legitimate file first — note path, name, response
2. Try PHP: `<?php system($_GET[0]); ?>`
3. If blocked: try `.php5`, `.phtml`, `.phar`, `.shtml`
4. Try double extension: `shell.php.jpg`
5. Try content-type bypass: `image/jpeg` with PHP code
6. Check if uploaded file is accessible and executable

---

## 🎯 4. My Secret Sauce

### The "Every Parameter" Rule
> Every parameter in every request is potentially vulnerable.
> Test them ALL — not just the obvious ones.

### The "Feature not Bug" Rule
> If a feature exists, there's a way to abuse it.
> File upload → RCE. URL fetch → SSRF. Search → SQLi. Export → IDOR.

### The "Assume It's Vulnerable" Rule
> Start from the assumption that EVERY endpoint has at least one vulnerability.
> Your job is to find it. Don't stop until you have evidence it's secure.

---

## 📊 5. CVSS Quick Reference

| Severity | Score | Example |
|----------|-------|---------|
| 🔴 Critical | 9.0–10.0 | SQLi auth bypass, RCE, full data leak |
| 🟠 High | 7.0–8.9 | SSRF to metadata, stored XSS, BAC to admin |
| 🟡 Medium | 4.0–6.9 | Reflected XSS, info disclosure, weak config |
| 🟢 Low | 0.1–3.9 | Missing headers, verbose errors |

---

## 💡 6. Lessons Learned

1. **Recon is 90% of success** — more endpoints = more attack surface
2. **Old is gold** — Wayback Machine URLs often lead to forgotten endpoints
3. **The boring apps are the most vulnerable** — everyone attacks the main app
4. **Read the source code** — if it's open-source, auditing code finds vulns nobody else looks for
5. **Fix PRs build trust** — maintainers merge your fixes and remember you

---

> *"The quieter you become, the more you are able to hear."*

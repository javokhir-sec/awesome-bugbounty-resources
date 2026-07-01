# ✅ Bug Bounty Testing Checklist

> Print-friendly checklist. Check off each item as you test.

## 🔍 Phase 1: Reconnaissance

- [ ] WHOIS lookup & passive DNS
- [ ] Subdomain enumeration (subfinder + amass + assetfinder)
- [ ] Port scanning (nmap top 1000 on all live hosts)
- [ ] Technology fingerprinting (Wappalyzer / WhatWeb)
- [ ] Screenshot all web apps (gowitness / aquatone)
- [ ] Check Wayback Machine for old endpoints
- [ ] Check certificate transparency logs (crt.sh)
- [ ] Google dorking (site:target.com, inurl:, filetype:)
- [ ] GitHub dorking (search for target in code/repos)
- [ ] Shodan / Censys / FOFA search

## 📂 Phase 2: Discovery

- [ ] Directory brute-forcing (ffuf / feroxbuster / dirsearch)
- [ ] API endpoint discovery
- [ ] JavaScript analysis (find endpoints, secrets, API keys)
- [ ] Parameter discovery (arjun / paramspider)
- [ ] S3 bucket / cloud resource enumeration
- [ ] Check for `.git` / `.env` / `.DS_Store` exposure
- [ ] Review `robots.txt` / `sitemap.xml`
- [ ] Discover virtual hosts (vhost brute-forcing)

## 💉 Phase 3: Vulnerability Testing

### Injection
- [ ] SQL Injection (sqlmap + manual)
- [ ] NoSQL Injection
- [ ] Command Injection (;id, |id, `id`, $(id))
- [ ] LDAP Injection
- [ ] XPath Injection
- [ ] Template Injection (SSTI) — {{7*7}}, ${7*7}, <%=7*7%>
- [ ] SSRF — test for internal service access
- [ ] XXE — XML External Entity injection

### XSS & Client-Side
- [ ] Reflected XSS
- [ ] Stored XSS
- [ ] DOM-based XSS
- [ ] Blind XSS (bxss / xsshunter)
- [ ] CSP bypass testing
- [ ] CORS misconfiguration
- [ ] PostMessage testing
- [ ] Prototype pollution
- [ ] CSRF on sensitive actions

### Authentication & Session
- [ ] Default credentials
- [ ] Weak password policy
- [ ] Username enumeration
- [ ] Brute-force protection bypass
- [ ] 2FA bypass
- [ ] Password reset token flaws
- [ ] JWT attacks (none algorithm, weak secret, token reuse)
- [ ] Session fixation
- [ ] Logout not invalidating session
- [ ] Direct request to protected pages (auth bypass)

### Access Control
- [ ] IDOR — change user IDs, order IDs, etc.
- [ ] Horizontal privilege escalation
- [ ] Vertical privilege escalation (user → admin)
- [ ] 403 Forbidden bypass techniques
- [ ] Force browsing to admin endpoints
- [ ] API endpoint authorization checks

### File Handling
- [ ] Unrestricted file upload
- [ ] File upload → RCE (PHP, JSP, ASPX)
- [ ] Path traversal (`../../../etc/passwd`)
- [ ] Local File Inclusion (LFI)
- [ ] Remote File Inclusion (RFI)
- [ ] SVG/XML file upload → XSS/SSRF
- [ ] Zip slip / symlink attacks

### Server-Side
- [ ] SSRF to internal services
- [ ] SSRF to cloud metadata (AWS 169.254.169.254)
- [ ] Deserialization attacks
- [ ] Mass assignment
- [ ] Race conditions (time-of-check-time-of-use)
- [ ] Cache poisoning / web cache deception
- [ ] HTTP request smuggling
- [ ] Host header injection

### Information Disclosure
- [ ] Verbose error messages
- [ ] Debug mode enabled
- [ ] API leaking sensitive data
- [ ] Source code disclosure
- [ ] `.git` directory exposed
- [ ] Backup files exposed (.bak, .old, .swp, ~)
- [ ] Stack traces in responses
- [ ] Server version / technology disclosure

## 📝 Phase 4: Reporting

- [ ] Reproduce each finding 3 times
- [ ] Create clean PoC (no unnecessary damage)
- [ ] Screenshot + request/response logs
- [ ] Calculate CVSS score
- [ ] Write clear impact & remediation
- [ ] Submit report through platform
- [ ] Follow up after 1 week if no response

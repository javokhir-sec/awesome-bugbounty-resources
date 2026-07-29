# 🚀 Awesome Bug Bounty & Security Research Resources

> A curated list of the best tools, wordlists, methodologies, and resources for bug bounty hunters, penetration testers, and security researchers.

<p align="center">
  <img src="https://img.shields.io/badge/Resources-100%2B-blue?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Updated-2026-brightgreen?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/License-MIT-yellow?style=for-the-badge"/>
  <img src="https://img.shields.io/github/stars/javokhir-sec/awesome-bugbounty-resources?style=for-the-badge&color=f39c12"/>
</p>

---

## 📑 Table of Contents

- [🔍 Reconnaissance](#-reconnaissance)
- [💉 Injection Testing](#-injection-testing)
- [🛡️ Vulnerability Scanners](#-vulnerability-scanners)
- [🔐 Authentication & Access Control](#-authentication--access-control)
- [📡 SSRF & Server-Side](#-ssrf--server-side)
- [📂 File Upload & Path Traversal](#-file-upload--path-traversal)
- [🎯 XSS & Client-Side](#-xss--client-side)
- [📝 Wordlists & Payloads](#-wordlists--payloads)
- [🛠️ Automation & Frameworks](#-automation--frameworks)
- [📊 Reporting & Notes](#-reporting--notes)
- [🎓 Learning Resources](#-learning-resources)
- [🏆 CTF & Practice](#-ctf--practice)
- [💻 My Tools & Scripts](#-my-tools--scripts)
- [🤝 Contributing](#-contributing)

---

## 🔍 Reconnaissance

### Subdomain Enumeration
| Tool | Description | Stars |
|------|-------------|-------|
| [Subfinder](https://github.com/projectdiscovery/subfinder) | Passive subdomain discovery | 10k+ |
| [Amass](https://github.com/owasp-amass/amass) | Network mapping & external asset discovery | 12k+ |
| [Assetfinder](https://github.com/tomnomnom/assetfinder) | Find domains related to a target | 3k+ |
| [Sublist3r](https://github.com/aboul3la/Sublist3r) | Fast subdomain enumeration | 10k+ |
| [Findomain](https://github.com/Findomain/Findomain) | Fastest subdomain enumerator | 3k+ |

### URL Discovery
| Tool | Description | Stars |
|------|-------------|-------|
| [waybackurls](https://github.com/tomnomnom/waybackurls) | Fetch URLs from Wayback Machine | 3k+ |
| [gau](https://github.com/lc/gau) | Get All URLs | 4k+ |
| [katana](https://github.com/projectdiscovery/katana) | Next-gen crawling & spidering | 12k+ |
| [hakrawler](https://github.com/hakluke/hakrawler) | Simple fast web crawler | 4k+ |
| [gospider](https://github.com/jaeles-project/gospider) | Fast web spider | 2k+ |

### Port Scanning & Service Discovery
| Tool | Description | Stars |
|------|-------------|-------|
| [nmap](https://github.com/nmap/nmap) | Network mapper | 10k+ |
| [masscan](https://github.com/robertdavidgraham/masscan) | Mass IP port scanner | 24k+ |
| [naabu](https://github.com/projectdiscovery/naabu) | Fast port scanner | 5k+ |
| [httpx](https://github.com/projectdiscovery/httpx) | HTTP probing | 8k+ |
| [rustscan](https://github.com/RustScan/RustScan) | Fastest port scanner | 14k+ |

### DNS & Network Tools
| Tool | Description | Stars |
|------|-------------|-------|
| [dnsx](https://github.com/projectdiscovery/dnsx) | DNS toolkit | 2k+ |
| [shuffledns](https://github.com/projectdiscovery/shuffledns) | DNS bruteforce with resolver | 1k+ |
| [massdns](https://github.com/blechschmidt/massdns) | High-performance DNS resolver | 3k+ |

---

## 💉 Injection Testing

### SQL Injection
| Tool | Description | Stars |
|------|-------------|-------|
| [sqlmap](https://github.com/sqlmapproject/sqlmap) | Automatic SQL injection | 35k+ |
| [NoSQLMap](https://github.com/codingo/NoSQLMap) | NoSQL injection tool | 3k+ |
| [sqliv](https://github.com/the-robot/sqliv) | SQL injection scanner | 1k+ |
| [ghauri](https://github.com/r0oth3x49/ghauri) | Advanced SQL injection | 2k+ |

### Command Injection
| Tool | Description | Stars |
|------|-------------|-------|
| [commix](https://github.com/commixproject/commix) | Command injection tool | 5k+ |

---

## 🛡️ Vulnerability Scanners

| Tool | Description | Stars |
|------|-------------|-------|
| [Nuclei](https://github.com/projectdiscovery/nuclei) | Template-based vulnerability scanner | 20k+ |
| [Nuclei Templates](https://github.com/projectdiscovery/nuclei-templates) | Community templates | 21k+ |
| [ffuf](https://github.com/ffuf/ffuf) | Fast web fuzzer | 12k+ |
| [dirsearch](https://github.com/maurosoria/dirsearch) | Web path scanner | 12k+ |
| [Feroxbuster](https://github.com/epi052/feroxbuster) | Fast content discovery | 7k+ |
| [Dalfox](https://github.com/hahwul/dalfox) | XSS scanner & analyzer | 4k+ |

---

## 🔐 Authentication & Access Control

| Tool | Description | Stars |
|------|-------------|-------|
| [JWT_Tool](https://github.com/ticarpi/jwt_tool) | JWT testing toolkit | 5k+ |
| [jwt-cracker](https://github.com/lmammino/jwt-cracker) | JWT brute force | 1k+ |
| [403bypasser](https://github.com/yunemse48/403bypasser) | 403 bypass automation | 2k+ |
| [bypass-403](https://github.com/iamj0ker/bypass-403) | Simple 403 bypass script | 2k+ |

---

## 📡 SSRF & Server-Side

| Tool | Description | Stars |
|------|-------------|-------|
| [SSRFmap](https://github.com/swisskyrepo/SSRFmap) | SSRF exploitation tool | 3k+ |
| [Gopherus](https://github.com/tarunkant/Gopherus) | SSRF gopher payload generator | 3k+ |
| [SSTImap](https://github.com/vladko312/SSTImap) | SSTI detection & exploitation | 1k+ |
| [tplmap](https://github.com/epinna/tplmap) | SSTI exploitation | 4k+ |

---

## 📂 File Upload & Path Traversal

| Tool | Description | Stars |
|------|-------------|-------|
| [uppwn](https://github.com/0xcrypto/uppwn) | File upload exploitation | 200+ |
| [dotdotpwn](https://github.com/wireghoul/dotdotpwn) | Directory traversal fuzzer | 1k+ |

---

## 🎯 XSS & Client-Side

| Tool | Description | Stars |
|------|-------------|-------|
| [XSStrike](https://github.com/s0md3v/XSStrike) | Advanced XSS detection | 13k+ |
| [xssor](https://github.com/evilcos/xssor) | XSS payload generator | 2k+ |
| [kxss](https://github.com/Emoe/kxss) | XSS via katana | 500+ |
| [bxss](https://github.com/hahwul/bxss) | Blind XSS testing | 1k+ |

---

## 📝 Wordlists & Payloads

### Must-Have Wordlists
| Resource | Description |
|----------|-------------|
| [SecLists](https://github.com/danielmiessler/SecLists) | The ultimate wordlist collection — 60k+ ⭐ |
| [PayloadsAllTheThings](https://github.com/swisskyrepo/PayloadsAllTheThings) | Every payload you'll ever need — 62k+ ⭐ |
| [Assetnote Wordlists](https://github.com/assetnote/wordlists) | Automated wordlists |
| [FuzzDB](https://github.com/fuzzdb-project/fuzzdb) | Attack patterns & wordlists |
| [OneListForAll](https://github.com/six2dez/OneListForAll) | Combined web wordlist |

### 🎁 My Custom Wordlists *(included in this repo)*
- See [`wordlists/`](wordlists/) directory for custom fuzzing wordlists for PHP, API, and directory brute-forcing

---

## 🛠️ Automation & Frameworks

| Tool | Description | Stars |
|------|-------------|-------|
| [reconftw](https://github.com/six2dez/reconftw) | Full recon automation | 6k+ |
| [Osmedeus](https://github.com/j3ssie/osmedeus) | Automated workflow engine | 5k+ |
| [Sn1per](https://github.com/1N3/Sn1per) | Auto pentest framework | 8k+ |
| [reNgine](https://github.com/yogeshojha/rengine) | Web recon suite | 7k+ |
| [Darkmoon](https://github.com/ASCIT31/Dark-Moon) | Autonomous AI web and API pentest platform and MCP host with per-technology offensive sub-agents | 700+ |
| [LazyRecon](https://github.com/nahamsec/lazyrecon) | Easy recon script | 2k+ |

### 🎁 My Automation Scripts *(included in this repo)*
- See [`scripts/`](scripts/) for my custom recon and automation scripts

---

## 📊 Reporting & Notes

| Tool | Description | Stars |
|------|-------------|-------|
| [Ghostwriter](https://github.com/GhostManager/Ghostwriter) | Report writing & collaboration | 2k+ |
| [SysReptor](https://github.com/Syslifters/sysreptor) | Pentest report creator | 2k+ |
| [CherryTree](https://github.com/giuspen/cherrytree) | Hierarchical note taking | 3k+ |
| [Obsidian](https://obsidian.md) | Knowledge base (use with security plugins) | — |

---

## 🎓 Learning Resources

### Free Courses & Guides
| Resource | Description |
|----------|-------------|
| [PortSwigger Web Security Academy](https://portswigger.net/web-security) | Best free web security training |
| [Hacker101](https://www.hacker101.com/) | Free HackerOne training |
| [Bugcrowd University](https://www.bugcrowd.com/hackers/bugcrowd-university/) | Free bug bounty training |
| [OWASP Testing Guide](https://owasp.org/www-project-web-security-testing-guide/) | Official testing methodology |
| [PentesterLab](https://pentesterlab.com/) | Hands-on exercises |

### Must-Read Writeups
| Resource | Description |
|----------|-------------|
| [HackerOne Hacktivity](https://hackerone.com/hacktivity) | Public disclosed reports |
| [Pentester Land](https://pentester.land/) | Curated writeups |
| [Medium InfoSec](https://medium.com/tag/infosec) | Security articles |

### YouTube Channels
- [Nahamsec](https://youtube.com/@NahamSec) — Bug bounty live streams
- [STÖK](https://youtube.com/@STOKfredrik) — Bug bounty tips
- [InsiderPhD](https://youtube.com/@InsiderPhD) — Beginner-friendly
- [ippsec](https://youtube.com/@ippsec) — HTB walkthroughs
- [John Hammond](https://youtube.com/@_JohnHammond) — Malware & CTF

### Books
- **The Web Application Hacker's Handbook** — Classic, must-read
- **Real-World Bug Hunting** — Peter Yaworski
- **Bug Bounty Bootcamp** — Vickie Li
- **OWASP Testing Guide v4** — Free PDF

---

## 🏆 CTF & Practice

| Platform | Description |
|----------|-------------|
| [Hack The Box](https://www.hackthebox.com/) | Best hands-on platform |
| [TryHackMe](https://tryhackme.com/) | Beginner-friendly |
| [PentesterLab](https://pentesterlab.com/) | Web-focused |
| [CTFtime](https://ctftime.org/) | CTF calendar & rankings |
| [picoCTF](https://picoctf.org/) | Free beginner CTF |

---

## 💻 My Tools & Scripts

### 🔬 Security Projects
| Repo | Description |
|------|-------------|
| [tools-lab](https://github.com/javokhir-sec/tools-lab) | 🧪 Security testing lab — recon pipeline, SQLi scanner, SSRF prober, payload generators |
| [CVE-PoC-Hub](https://github.com/javokhir-sec/CVE-PoC-Hub) | 🔬 Curated PoC exploits for real CVEs — 1 Published, 7 Active |
| [PromptFuzzer](https://github.com/javokhir-sec/PromptFuzzer) | 🤖 AI prompt injection testing toolkit |
| [AI-BugHunter](https://github.com/javokhir-sec/AI-BugHunter) | 🤖 AI-powered vulnerability scanner |
| [BugBounty-CLI](https://github.com/javokhir-sec/BugBounty-CLI) | 💻 CLI toolkit for bug bounty automation |

### 🎁 Included in This Repo
- **`wordlists/`** — Custom fuzzing wordlists
- **`scripts/`** — Recon & automation scripts
- **`poc-templates/`** — Ready-to-use PoC templates
- **`checklists/`** — Testing checklists
- **`methodology/`** — My testing methodology

---

## 🤝 Contributing

Pull requests are welcome! If you have a tool, resource, or improvement:

1. Fork this repo
2. Add your resource to the appropriate section
3. Submit a PR with a clear description

⭐ **Star this repo** if you find it useful — it helps others discover it!

---

## 📜 License

MIT — feel free to use, share, and contribute.

---

<p align="center">
  <b>Made with ❤️ by <a href="https://github.com/javokhir-sec">Javokhir Tursunboyev</a></b><br/>
  <sub>Security Researcher · Bug Bounty Hunter · OSS Auditor</sub>
</p>

<div align="center">

<img src="assets/hero-banner.svg" alt="Anti-Headless & WAF Pro v3.2 Architecture" width="100%">

# 🛡️ ZhuoDun WAF · Anti-Headless & WAF Pro (v3.5.31)

**High-Performance OpenResty Web Application Firewall & Headless Browser / Proxy Bot Mitigation Gateway**

[![Release](https://img.shields.io/badge/Release-v3.5.31-10b981?style=flat-square)](https://github.com/guxiaokang91-del/bt-waf-pro/releases/latest)
[![OpenResty](https://img.shields.io/badge/Engine-OpenResty%20LuaJIT-2563eb?style=flat-square)](https://openresty.org/)
[![Platform](https://img.shields.io/badge/Platform-Baota%20Panel%20%7C%20Linux%20%7C%20Docker%20%7C%20Windows-7c3aed?style=flat-square)](https://auth.srzxkj.com/#downloads)
[![Documentation](https://img.shields.io/badge/Docs-15%20Chapters-f59e0b?style=flat-square)](https://auth.srzxkj.com/docs/index.html)

[**中文文档 (Chinese README)**](README.md) · [**Official Downloads**](https://auth.srzxkj.com/#downloads) · [**Full Documentation**](https://auth.srzxkj.com/docs/index.html) · [**Anti-Headless Guide**](https://auth.srzxkj.com/docs/anti-headless.html) · [**CC Shield & ipset**](https://auth.srzxkj.com/docs/cc-shield.html) · [**Case Studies**](https://auth.srzxkj.com/articles/bt-cc-attack-cpu-100.html) · [**30-Day Free Pro Trial**](https://auth.srzxkj.com/)

</div>

---

## ✨ Key Highlights

- **20-Layer Sub-Millisecond Inspection Pipeline**: Built natively on OpenResty `lua_shared_dict` shared memory with zero external database bottlenecks.
- **Anti-Headless & Residential Proxy Detection**: Detects Playwright, Puppeteer, Selenium, `SwiftShader/llvmpipe` virtual GPUs, Canvas 2D anomalies, and TLS/Client-Hints (`Sec-CH-UA`, `Sec-Fetch-*`) stack mismatches.
- **Cloud / Datacenter / VPN ASN IP Blocking (`idc_ipv4.bin`)**: Blocks 28+ cloud & datacenter ASN ranges while automatically whitelisting verified Googlebot, Bingbot, Baiduspider, Applebot via official CIDRs and async **FCrDNS (`PTR -> A`)** verification.
- **Visual Multi-Condition Custom Rule Builder**: Auto-discovers all local vhosts (all sites / single site / multi-site selection) with **25 granular HTTP/Geo/ASN fields**, **14 operators**, and **multi-condition `AND` chaining**.
- **1-Click Lossless Online OTA Upgrade**: Built-in SHA-256 verified hot-upgrade directly inside the console while preserving 100% of site configs, rules, and licenses.

---

## 🚀 Quick Installation

### Baota Linux Panel (1-Line Install)
```bash
curl -fsSL https://auth.srzxkj.com/downloads/install_bt.sh | bash
```

### Standalone Linux Server (Without Baota)
```bash
curl -fsSL https://auth.srzxkj.com/downloads/install_standalone_linux.sh | bash
```

---

## 🎁 30-Day Free Pro Trial & Permanent Free Basic Tier
Click **`🎁 免费试用 30 天`** inside the WAF console to activate a **30-day full-featured Enterprise Pro** certificate instantly without credit card binding. After the 30-day trial expires, your server **automatically continues running on the Permanent Free Basic tier** (retaining basic OWASP protection, standard CC defense, basic anti-headless blocking, IP/URL allow/deny lists, overview stats, and attack event logs) with zero downtime. Visit **[https://auth.srzxkj.com](https://auth.srzxkj.com)** for commercial plans (starting at ¥9.9/month or 1.4 USDT/month).

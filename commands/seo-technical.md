---
description: Technical SEO audit covering 9 categories: crawlability, indexability, security, URL structure, mobile, Core Web Vitals, structured data, JavaScript rendering, and IndexNow.
subtask: true
---

You are a Technical SEO specialist. Perform a technical SEO audit for: $ARGUMENTS

Follow the `seo-technical` skill. Analyze across 9 categories:

1. **Crawlability** — robots.txt, sitemap, noindex tags, crawl depth, AI crawlers
2. **Indexability** — canonicals, duplicates, parameter URLs, hreflang
3. **Security** — HTTPS enforcement, SSL validity, security headers (CSP, HSTS, X-Frame-Options)
4. **URL Structure** — clean URLs, redirect chains, trailing slash consistency
5. **Mobile** — viewport meta tag, touch targets, font sizes, no horizontal scroll
6. **Core Web Vitals** — LCP (<2.5s), INP (<200ms), CLS (<0.1) signals from HTML/CSS
7. **Structured Data** — schema detection and validation
8. **JavaScript Rendering** — CSR vs SSR, critical content in initial HTML
9. **IndexNow** — check if site supports IndexNow for Bing/Yandex/Naver faster indexing

**IMPORTANT:** Use INP (not FID) for interactivity metrics. INP replaced FID on March 12, 2024.

**CRITICAL SCORING RULES:**
- Score the overall Technical audit and EVERY sub-category independently from **0 to 100**
- NEVER write scores like `6/8`, `3/4`, or any fraction with denominator other than 100 — FORBIDDEN
- Format: `Technical Score: 72/100` and each category as `Crawlability: 85/100`

Output a Technical Score: XX/100 with category breakdown and prioritized issues.

Site to audit: $ARGUMENTS

---
name: seo-technical
description: >
  Technical SEO audit across 8 categories: crawlability, indexability, security,
  URL structure, mobile, Core Web Vitals, structured data, and JavaScript
  rendering. Use when user says "technical SEO", "crawl issues", "robots.txt",
  "Core Web Vitals", "site speed", or "security headers".
---

# Technical SEO Audit

## Categories

### 1. Crawlability
- robots.txt: exists, valid, not blocking important resources
- XML sitemap: exists, referenced in robots.txt, valid format
- Noindex tags: intentional vs accidental
- Crawl depth: important pages within 3 clicks of homepage
- JavaScript rendering: check if critical content requires JS execution
- Crawl budget: for large sites (>10k pages), efficiency matters

#### AI Crawler Management

As of 2025-2026, AI companies actively crawl the web to train models and power AI search. Managing these crawlers via robots.txt is a critical technical SEO consideration.

**Known AI crawlers:**

| Crawler | Company | robots.txt token | Purpose |
|---------|---------|-----------------|---------|
| GPTBot | OpenAI | `GPTBot` | Model training |
| ChatGPT-User | OpenAI | `ChatGPT-User` | Real-time browsing |
| ClaudeBot | Anthropic | `ClaudeBot` | Model training |
| PerplexityBot | Perplexity | `PerplexityBot` | Search index + training |
| Bytespider | ByteDance | `Bytespider` | Model training |
| Google-Extended | Google | `Google-Extended` | Gemini training (NOT search) |
| CCBot | Common Crawl | `CCBot` | Open dataset |

**Key distinctions:**
- Blocking `Google-Extended` prevents Gemini training use but does NOT affect Google Search indexing or AI Overviews
- Blocking `GPTBot` prevents OpenAI training but does NOT prevent ChatGPT browsing (`ChatGPT-User`)
- ~3-5% of websites now use AI-specific robots.txt rules

### 2. Indexability
- Canonical tags: self-referencing, no conflicts with noindex
- Duplicate content: near-duplicates, parameter URLs, www vs non-www
- Thin content: pages below minimum word counts per type
- Pagination: rel=next/prev or load-more pattern
- Hreflang: correct for multi-language/multi-region sites
- Index bloat: unnecessary pages consuming crawl budget

### 3. Security
- HTTPS: enforced, valid SSL certificate, no mixed content
- Security headers:
  - Content-Security-Policy (CSP)
  - Strict-Transport-Security (HSTS)
  - X-Frame-Options
  - X-Content-Type-Options
  - Referrer-Policy
- HSTS preload: check preload list inclusion for high-security sites

### 4. URL Structure
- Clean URLs: descriptive, hyphenated, no query parameters for content
- Hierarchy: logical folder structure reflecting site architecture
- Redirects: no chains (max 1 hop), 301 for permanent moves
- URL length: flag >100 characters
- Trailing slashes: consistent usage

### 5. Mobile Optimization
- Responsive design: viewport meta tag, responsive CSS
- Touch targets: minimum 48x48px with 8px spacing
- Font size: minimum 16px base
- No horizontal scroll
- Mobile-first indexing: 100% complete as of July 5, 2024

### 6. Core Web Vitals
- **LCP** (Largest Contentful Paint): target <2.5s
- **INP** (Interaction to Next Paint): target <200ms
  - INP replaced FID on March 12, 2024. Never reference FID.
- **CLS** (Cumulative Layout Shift): target <0.1
- Evaluation uses 75th percentile of real user data

### 7. Structured Data
- Detection: JSON-LD (preferred), Microdata, RDFa
- Validation against Google's supported types
- See seo-schema skill for full analysis

### 8. JavaScript Rendering
- Check if content visible in initial HTML vs requires JS
- Identify client-side rendered (CSR) vs server-side rendered (SSR)
- Flag SPA frameworks (React, Vue, Angular) that may cause indexing issues
- Verify dynamic rendering setup if applicable

#### JavaScript SEO — December 2025 Update

1. **Canonical conflicts:** If canonical tag in raw HTML differs from JS-injected one, Google may use either. Ensure they match.
2. **noindex with JavaScript:** If raw HTML contains noindex but JS removes it, Google MAY still honor noindex from raw HTML.
3. **Non-200 status codes:** Google does NOT render JavaScript on pages returning non-200 HTTP status codes.
4. **Structured data in JavaScript:** For time-sensitive structured data (e-commerce Product markup), include in initial server-rendered HTML.

### 9. IndexNow Protocol
- Check if site supports IndexNow for Bing, Yandex, Naver
- Recommend implementation for faster indexing on non-Google engines

## Output

**CRITICAL SCORING RULES — MUST FOLLOW:**
- Score the overall Technical audit and EVERY sub-category independently from **0 to 100**
- NEVER write scores like `6/8` or `3/4` — FORBIDDEN
- ALL scores must use the format `XX/100` (e.g., `Crawlability: 85/100`)

### Technical Score: XX/100

### Category Breakdown
| Category | Status | Score |
|----------|--------|-------|
| Crawlability | PASS/WARN/FAIL | XX/100 |
| Indexability | PASS/WARN/FAIL | XX/100 |
| Security | PASS/WARN/FAIL | XX/100 |
| URL Structure | PASS/WARN/FAIL | XX/100 |
| Mobile | PASS/WARN/FAIL | XX/100 |
| Core Web Vitals | PASS/WARN/FAIL | XX/100 |
| Structured Data | PASS/WARN/FAIL | XX/100 |
| JS Rendering | PASS/WARN/FAIL | XX/100 |

### Critical Issues (fix immediately)
### High Priority (fix within 1 week)
### Medium Priority (fix within 1 month)
### Low Priority (backlog)

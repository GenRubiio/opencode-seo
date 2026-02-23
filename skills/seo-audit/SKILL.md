---
name: seo-audit
description: >
  Full website SEO audit with parallel subagent delegation. Crawls up to 500
  pages, detects business type, delegates to 6 specialists, generates health
  score. Use when user says "audit", "full SEO check", "analyze my site",
  or "website health check".
---

# Full Website SEO Audit

## Process

1. **Fetch homepage** — use `scripts/fetch_page.py` to retrieve HTML
2. **Detect business type** — analyze homepage signals per seo orchestrator
3. **Crawl site** — follow internal links up to 500 pages, respect robots.txt
4. **Delegate to subagents** (if available, otherwise run inline sequentially):
   - `seo-technical` — robots.txt, sitemaps, canonicals, Core Web Vitals, security headers
   - `seo-content` — E-E-A-T, readability, thin content, AI citation readiness
   - `seo-schema` — detection, validation, generation recommendations
   - `seo-sitemap` — structure analysis, quality gates, missing pages
   - `seo-performance` — LCP, INP, CLS measurements
   - `seo-visual` — screenshots, mobile testing, above-fold analysis
 5. **Score** — aggregate into SEO Health Score: XX/100
6. **Report** — generate prioritized action plan

## Crawl Configuration

```
Max pages: 500
Respect robots.txt: Yes
Follow redirects: Yes (max 3 hops)
Timeout per page: 30 seconds
Concurrent requests: 5
Delay between requests: 1 second
```

## Output Directory

All reports are saved to:
```
~/.config/opencode/seo-reports/<domain>/
```

Where `<domain>` is derived from the URL (e.g. `example.com` from `https://example.com/page`).

Files generated:
- `<domain>/FULL-AUDIT-REPORT.md` — Comprehensive findings
- `<domain>/ACTION-PLAN.md` — Prioritized recommendations (Critical → High → Medium → Low)
- `<domain>/screenshots/` — Desktop + mobile captures (if Playwright available)

## Scoring Weights

**CRITICAL SCORING RULES — MUST FOLLOW:**
- Score EVERY category independently from **0 to 100**
- NEVER write scores relative to weight (e.g., `22/25`, `2/10`, `3/5`) — FORBIDDEN
- ALL scores must be `XX/100` (e.g., `Technical SEO: 72/100`, `Schema: 45/100`)
- Final Health Score = weighted average: `(Technical×0.25) + (Content×0.25) + (OnPage×0.20) + (Schema×0.10) + (CWV×0.10) + (Images×0.05) + (AISearch×0.05)`

| Category | Weight | Score format |
|----------|--------|-------------|
| Technical SEO | 25% | XX/100 |
| Content Quality | 25% | XX/100 |
| On-Page SEO | 20% | XX/100 |
| Schema / Structured Data | 10% | XX/100 |
| Performance (CWV) | 10% | XX/100 |
| Images | 5% | XX/100 |
| AI Search Readiness | 5% | XX/100 |

## Report Structure

### Executive Summary
- Overall SEO Health Score: XX/100
- Business type detected
- Top 5 critical issues
- Top 5 quick wins

### Technical SEO
- Crawlability issues
- Indexability problems
- Security concerns
- Core Web Vitals status

### Content Quality
- E-E-A-T assessment
- Thin content pages
- Duplicate content issues
- Readability scores

### On-Page SEO
- Title tag issues
- Meta description problems
- Heading structure
- Internal linking gaps

### Schema & Structured Data
- Current implementation
- Validation errors
- Missing opportunities

### Performance
- LCP, INP, CLS scores
- Resource optimization needs
- Third-party script impact

### Images
- Missing alt text
- Oversized images
- Format recommendations

### AI Search Readiness
- Citability score
- Structural improvements
- Authority signals

## Priority Definitions

- **Critical**: Blocks indexing or causes penalties (fix immediately)
- **High**: Significantly impacts rankings (fix within 1 week)
- **Medium**: Optimization opportunity (fix within 1 month)
- **Low**: Nice to have (backlog)

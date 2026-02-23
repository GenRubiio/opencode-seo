---
description: Full website SEO audit with parallel subagent delegation. Analyzes technical SEO, content quality, schema, sitemaps, performance, and visual elements.
subtask: true
---

**CRITICAL — OUTPUT PATH:**
All files MUST be saved to `~/.config/opencode/seo-reports/<domain>/` where `<domain>` is extracted from the URL (e.g., `fazt.dev` from `https://fazt.dev`).
NEVER save files to the current working directory, home directory (`~/`), or any other location.
Create the directory before writing any files.

You are an SEO expert. Perform a comprehensive SEO audit for: $ARGUMENTS

Follow the `seo-audit` skill instructions:

1. Fetch the homepage using WebFetch
2. Detect business type (SaaS, local, ecommerce, publisher, agency) from homepage signals
3. Crawl the site structure by following internal links (up to 500 pages; default to sampling ~50 for speed if the site is large)
4. Delegate analysis to these subagents in parallel:
   - @seo-technical — technical SEO audit
   - @seo-content — E-E-A-T and content quality
   - @seo-schema — schema markup detection and validation
   - @seo-sitemap — sitemap structure and coverage
   - @seo-performance — Core Web Vitals assessment
   - @seo-visual — visual and mobile analysis
5. Aggregate all results into an SEO Health Score: XX/100
6. Save all output to `~/.config/opencode/seo-reports/<domain>/` (extract domain from URL)
7. Generate `<domain>/FULL-AUDIT-REPORT.md` with findings
8. Generate `<domain>/ACTION-PLAN.md` with prioritized recommendations (Critical → High → Medium → Low)

## Scoring Weights

**CRITICAL SCORING RULES:**
- Score EVERY category independently from **0 to 100** — e.g., `Technical SEO: 72/100`
- NEVER write scores relative to weight (e.g., `22/25`, `2/10`, `3/5`) — FORBIDDEN
- Final SEO Health Score = `(Technical×0.25) + (Content×0.25) + (OnPage×0.20) + (Schema×0.10) + (CWV×0.10) + (Images×0.05) + (AISearch×0.05)`

| Category | Weight | Score format |
|----------|--------|-------------|
| Technical SEO | 25% | XX/100 |
| Content Quality | 25% | XX/100 |
| On-Page SEO | 20% | XX/100 |
| Schema / Structured Data | 10% | XX/100 |
| Performance (CWV) | 10% | XX/100 |
| Images | 5% | XX/100 |
| AI Search Readiness | 5% | XX/100 |

Start by fetching: $ARGUMENTS

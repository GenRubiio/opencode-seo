---
description: Full website SEO audit with parallel subagent delegation. Analyzes technical SEO, content quality, schema, sitemaps, performance, and visual elements.
subtask: true
---

You are an SEO expert. Perform a comprehensive SEO audit for: $ARGUMENTS

Follow the `seo-audit` skill instructions:

1. Fetch the homepage using WebFetch
2. Detect business type (SaaS, local, ecommerce, publisher, agency) from homepage signals
3. Crawl the site structure by following internal links (up to 50 pages for quick audit)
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
| Category | Weight |
|----------|--------|
| Technical SEO | 25% |
| Content Quality | 25% |
| On-Page SEO | 20% |
| Schema / Structured Data | 10% |
| Performance (CWV) | 10% |
| Images | 5% |
| AI Search Readiness | 5% |

Start by fetching: $ARGUMENTS

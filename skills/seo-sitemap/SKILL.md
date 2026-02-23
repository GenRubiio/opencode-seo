---
name: seo-sitemap
description: >
  XML sitemap validation, analysis, and generation. Validates format, checks
  URL status codes, detects deprecated tags, enforces quality gates for
  location pages. Use when user says "sitemap", "XML sitemap", "site coverage",
  or "sitemap generate".
---

# Sitemap Architecture

## Validation Checks

| Check | Severity | Action |
|-------|----------|--------|
| Invalid XML | Critical | Fix syntax |
| >50k URLs | Critical | Split with index sitemap |
| Non-200 URLs | High | Remove or fix |
| Noindexed URLs | High | Remove from sitemap |
| Redirected URLs | Medium | Update to final URL |
| All identical lastmod | Low | Use real dates |
| priority/changefreq tags | Info | Remove (ignored by Google) |

## Quality Gates

### Location Page Thresholds
- WARNING at 30+ location pages: require 60%+ unique content per page
- HARD STOP at 50+ location pages: require explicit user justification

### Why This Matters
Google's doorway page algorithm penalizes programmatic location pages with thin/duplicate content.

## Safe vs Risky Pages at Scale

### Safe at Scale
- Integration pages (with real setup docs)
- Glossary pages (200+ word definitions)
- Product pages (unique specs, reviews)

### Penalty Risk
- Location pages with only city swapped
- "Best [tool] for [industry]" without real value
- AI-generated mass content

## Sitemap Format

```xml
<?xml version="1.0" encoding="UTF-8"?>
<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <url>
    <loc>https://example.com/page</loc>
    <lastmod>2026-02-23</lastmod>
  </url>
</urlset>
```

**Note:** `priority` and `changefreq` are ignored by Google. Omit them.

## Sitemap Index (for large sites)

```xml
<?xml version="1.0" encoding="UTF-8"?>
<sitemapindex xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">
  <sitemap>
    <loc>https://example.com/sitemap-pages.xml</loc>
    <lastmod>2026-02-23</lastmod>
  </sitemap>
  <sitemap>
    <loc>https://example.com/sitemap-blog.xml</loc>
    <lastmod>2026-02-23</lastmod>
  </sitemap>
</sitemapindex>
```

## Generation Templates

When generating sitemaps, group URLs by type:
- Core pages (homepage, about, contact, services)
- Blog/articles
- Products (if e-commerce)
- Location pages (with quality gate check first)

## Output Format

Provide:
- Validation report with pass/fail per check
- Missing pages (in crawl but not sitemap)
- Extra pages (in sitemap but 404 or redirected)
- Quality gate warnings if applicable
- Generated sitemap XML if creating new

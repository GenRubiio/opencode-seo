---
name: seo-programmatic
description: >
  Programmatic SEO analysis and planning. Analyzes existing programmatic pages
  for thin content and cannibalization. Plans URL patterns and template
  structures for data-driven pages. Enforces quality gates. Use when user says
  "programmatic SEO", "pages at scale", "data-driven pages", or "template pages".
---

# Programmatic SEO Analysis & Planning

## Quality Gates (CRITICAL)

- WARNING at 100+ programmatic pages (enforce content uniqueness audit)
- HARD STOP at 500+ programmatic pages without explicit quality audit

**Before generating any programmatic page plan, assess:**
1. What makes each page genuinely unique?
2. Is the data source comprehensive enough?
3. What is the thin content risk?

## Analysis Framework

### Existing Programmatic Pages Audit

When analyzing existing programmatic pages:

1. **Thin content detection**
   - Pages below 300 words of unique content
   - Pages where >70% of content is the same across the template
   - Pages with no unique user value vs competitors

2. **Keyword cannibalization check**
   - Multiple pages targeting the same keyword intent
   - Pages competing against each other in SERPs

3. **Index bloat assessment**
   - Are all pages indexed? Should they be?
   - Crawl budget impact on large sites
   - Pages getting zero organic traffic after 6+ months

### New Programmatic SEO Planning

When planning new programmatic pages:

1. **URL Pattern Design**
   - Logical hierarchy: `/category/subcategory/item`
   - Keyword-rich but not stuffed
   - Scalable structure

2. **Template Requirements**
   - Minimum unique content per page: 40%+ must be unique
   - Dynamic elements that truly vary: prices, reviews, specs, location data
   - Content quality threshold per page

3. **Internal Linking Strategy**
   - Hub pages for programmatic categories
   - Cross-linking between related items
   - Breadcrumb structure

4. **Canonical Strategy**
   - Self-referencing canonicals
   - Handling near-duplicates
   - Faceted navigation management

## Safe Programmatic Page Types

| Page Type | Risk Level | Requirements |
|-----------|-----------|--------------|
| Integration pages | Low | Real setup docs per integration |
| Glossary terms | Low | 200+ word definitions |
| Product pages | Low | Unique specs, real reviews |
| Location pages | HIGH | 500+ words, 60%+ unique content |
| "Best X for Y" | HIGH | Real research, not template swap |
| Comparison pages | Medium | Accurate, unique comparison data |

## Output

All reports are saved to `~/.config/opencode/seo-reports/<domain>/` where `<domain>` is extracted from the URL.

Generate `<domain>/PROGRAMMATIC-SEO-PLAN.md` with:
1. URL pattern architecture
2. Template structure with unique vs shared elements
3. Content requirements per page
4. Quality gate warnings (if applicable)
5. Internal linking plan
6. Index inclusion criteria
7. Success metrics (traffic targets, quality thresholds)

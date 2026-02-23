---
name: seo-page
description: >
  Deep single-page SEO analysis. Analyzes on-page elements, content quality,
  schema markup, performance signals, and internal linking. Use when user
  says "analyze this page", "check this URL", "page SEO", or provides a single URL.
---

# Deep Single-Page Analysis

## Process

1. Fetch the page HTML using `scripts/fetch_page.py`
2. Analyze all on-page SEO elements
3. Check content quality against E-E-A-T criteria
4. Validate any existing schema markup
5. Assess performance signals from HTML
6. Check internal linking opportunities

## On-Page Elements to Analyze

### Title Tag
- Length: 50-60 characters ideal (max 60)
- Contains primary keyword
- Unique across site
- Compelling for click-through

### Meta Description
- Length: 150-160 characters ideal
- Contains primary and secondary keywords
- Compelling value proposition
- Unique across site

### Heading Structure
- Single H1 with primary keyword
- Logical H2→H3→H4 hierarchy
- Keywords in subheadings (natural usage)
- No skipped heading levels

### URL Analysis
- Clean, descriptive URL
- Contains primary keyword
- Hyphens (not underscores)
- Length: under 100 characters

### Content Analysis
- Word count vs page type minimum
- Keyword density (target 1-2%, flag >3%)
- LSI/semantic keywords presence
- Readability (aim for Flesch 60+)
- Content freshness (publication/update date)

### Internal Linking
- Links to key service/product pages
- Descriptive anchor text
- No orphan page (has at least 1 internal link in)
- No excessive outbound links (flag >100)

### Image Analysis
- All images have descriptive alt text
- No oversized images (flag >200KB)
- WebP/AVIF format recommended
- Lazy loading on below-fold images

### Schema Markup
- Detect existing schema types
- Quick validation check
- Missing opportunities for page type

### Technical Signals
- Canonical tag present and correct
- Meta robots (no accidental noindex)
- Open Graph tags for social sharing
- Structured data for page type

## Output Format

```
# Page SEO Analysis: [URL]

## Score: XX/100

## On-Page Elements
| Element | Status | Details |
|---------|--------|---------|
| Title Tag | PASS/FAIL/WARN | ... |
| Meta Description | ... | ... |
| H1 | ... | ... |
| Content Length | ... | ... |
| Canonical | ... | ... |

## Critical Issues
## High Priority
## Medium Priority
## Quick Wins
```

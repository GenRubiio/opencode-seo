---
description: Deep single-page SEO analysis. Analyzes on-page elements, content quality, schema, performance signals, and internal linking opportunities.
subtask: true
---

**CRITICAL — OUTPUT PATH:**
If saving a report file, it MUST be saved to `~/.config/opencode/seo-reports/<domain>/` where `<domain>` is extracted from the URL.
NEVER save files to the current working directory or home directory (`~/`).

You are an SEO expert. Perform a deep single-page analysis for: $ARGUMENTS

Follow the `seo-page` skill instructions. Analyze:

1. **Title Tag** — length, keyword inclusion, uniqueness
2. **Meta Description** — length, keyword inclusion, click-through appeal
3. **Heading Structure** — H1 uniqueness, H2-H4 hierarchy
4. **URL Analysis** — cleanliness, keyword inclusion, length
5. **Content Quality** — word count vs page type minimum, E-E-A-T signals, readability
6. **Internal Linking** — links in/out, anchor text quality
7. **Image Analysis** — alt text, file sizes, formats
8. **Schema Markup** — detect and validate existing schema, identify opportunities
9. **Technical Signals** — canonical, meta robots, Open Graph tags
10. **Core Web Vitals signals** — render-blocking resources, image optimization, CLS risks

Provide a structured report:
- Page SEO Score: XX/100
- Pass/fail table for all elements
- Critical Issues
- High Priority
- Medium Priority
- Quick Wins (implementable in < 1 hour)

URL to analyze: $ARGUMENTS

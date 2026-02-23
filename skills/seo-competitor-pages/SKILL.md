---
name: seo-competitor-pages
description: >
  Competitor comparison page generation. Creates "X vs Y" and "alternatives
  to X" pages with structured comparison tables, product schema markup, and
  conversion-optimized layouts. Use when user says "competitor comparison",
  "vs page", "alternatives page", or "comparison page".
---

# Competitor Comparison Page Generator

## Page Types

### 1. "X vs Y" Comparison Pages
For direct head-to-head comparisons (e.g., "Notion vs Obsidian").

### 2. "Alternatives to X" Pages
For showcasing alternatives to a competitor (e.g., "Best Notion Alternatives").

## Content Requirements

### Fairness Guidelines
- Represent competitor features accurately
- Do not make false claims
- Use publicly available information
- Acknowledge competitor strengths honestly
- Update regularly (comparison data goes stale)

### Comparison Table Structure

```markdown
| Feature | [Your Product] | [Competitor] |
|---------|---------------|-------------|
| Pricing | $X/month | $Y/month |
| Feature A | Yes | No |
| Feature B | Partial | Yes |
| Free Trial | 14 days | None |
| Support | 24/7 | Business hours |
```

### Required Sections

1. **Executive Summary** (who each product is best for)
2. **Comparison Table** (feature matrix)
3. **Detailed Analysis** (3-5 key differentiators)
4. **Pricing Comparison**
5. **User Reviews** (aggregate sentiment, not cherry-picked)
6. **Use Case Recommendations**
7. **Conclusion / CTA**

## Schema Markup

Use Product schema with AggregateRating:

```json
{
  "@context": "https://schema.org",
  "@type": "Product",
  "name": "[Product Name]",
  "description": "[Description]",
  "aggregateRating": {
    "@type": "AggregateRating",
    "ratingValue": "4.5",
    "reviewCount": "1234"
  }
}
```

## SEO Optimization

### Keyword Targeting
- Primary: "[Product A] vs [Product B]"
- Secondary: "difference between [A] and [B]"
- Long-tail: "[A] vs [B] for [use case]"

### URL Structure
- `/[product-a]-vs-[product-b]/`
- `/alternatives-to-[competitor]/`
- `/[product]-alternatives/`

### Internal Linking
- Link from main product/service pages
- Link from blog posts about use cases
- Cross-link between related comparison pages

## Conversion Optimization

- CTA placement: after comparison table AND at end
- "Try [Your Product] Free" button in prominent positions
- Social proof near CTA (number of customers, reviews)
- Address top objections from the comparison

## Output

Generate a complete comparison page draft with:
1. Full page content (all required sections)
2. Comparison table
3. Schema markup (JSON-LD)
4. Meta title and description suggestions
5. Internal linking recommendations

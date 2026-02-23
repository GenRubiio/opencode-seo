---
name: seo-hreflang
description: >
  Hreflang and i18n SEO audit and generation. Validates and generates hreflang
  tags for multi-language and multi-region sites. Detects common mistakes.
  Use when user says "hreflang", "international SEO", "multi-language",
  "i18n SEO", or "country targeting".
---

# Hreflang / i18n SEO Audit & Generation

## Validation Checks

| Check | Description |
|-------|-------------|
| Self-referencing tag | Every page must include itself in hreflang set |
| Return tags | Every referenced page must link back |
| x-default | Should point to language/region chooser or default |
| Valid language codes | ISO 639-1 (e.g., en, es, fr, de) |
| Valid region codes | ISO 3166-1 (e.g., US, GB, AU) |
| HTTP/HTTPS mismatch | All URLs must use same protocol |
| Absolute URLs | Relative URLs not supported |
| Noindex pages | Should NOT have hreflang tags |

## Common Mistakes

1. **Missing return tags** — if /en/ references /es/, then /es/ must reference /en/
2. **Invalid language codes** — use `en-GB` not `en-UK`
3. **Missing x-default** — should exist for language chooser pages
4. **HTTP/HTTPS mix** — all hreflang URLs must match the canonical protocol
5. **Pointing to redirects** — hreflang must point to final destination URLs
6. **Missing canonical** — pages with hreflang must also have self-referencing canonicals

## Valid Language-Region Combinations

Common examples:
- `en` — English (any region)
- `en-US` — English, United States
- `en-GB` — English, United Kingdom
- `en-AU` — English, Australia
- `es` — Spanish (any region)
- `es-ES` — Spanish, Spain
- `es-MX` — Spanish, Mexico
- `pt-BR` — Portuguese, Brazil
- `pt-PT` — Portuguese, Portugal
- `zh-Hans` — Chinese Simplified
- `zh-Hant` — Chinese Traditional
- `x-default` — Default/fallback page

## Implementation Methods

### HTML (recommended for most sites)
```html
<link rel="alternate" hreflang="en-US" href="https://example.com/en-us/page/" />
<link rel="alternate" hreflang="es-ES" href="https://example.com/es-es/page/" />
<link rel="alternate" hreflang="x-default" href="https://example.com/" />
```

### HTTP Headers (for PDFs and non-HTML resources)
```
Link: <https://example.com/en-us/page/>; rel="alternate"; hreflang="en-US"
Link: <https://example.com/es-es/page/>; rel="alternate"; hreflang="es-ES"
```

### XML Sitemap (alternative to HTML tags)
```xml
<url>
  <loc>https://example.com/en-us/page/</loc>
  <xhtml:link rel="alternate" hreflang="en-US" href="https://example.com/en-us/page/"/>
  <xhtml:link rel="alternate" hreflang="es-ES" href="https://example.com/es-es/page/"/>
  <xhtml:link rel="alternate" hreflang="x-default" href="https://example.com/"/>
</url>
```

## Cross-Domain Hreflang

For different domains per country:
- `https://example.com` (en-US)
- `https://example.co.uk` (en-GB)
- `https://example.es` (es-ES)

Same rules apply — all pages must reference each other.

## Output Format

Provide:
- Validation report (pass/fail per check)
- List of errors found (with specific URLs)
- Missing return tags identified
- Generated hreflang tags for implementation
- Recommended implementation method for the site type

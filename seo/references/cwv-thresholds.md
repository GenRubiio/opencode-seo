# Core Web Vitals Thresholds (2026)

## Current Metrics

INP replaced FID on March 12, 2024. FID was fully removed from all Chrome tools (CrUX API, PageSpeed Insights, Lighthouse) on September 9, 2024. **Never reference FID.**

| Metric | Good | Needs Improvement | Poor |
|--------|------|-------------------|------|
| LCP (Largest Contentful Paint) | ≤2.5s | 2.5s–4.0s | >4.0s |
| INP (Interaction to Next Paint) | ≤200ms | 200ms–500ms | >500ms |
| CLS (Cumulative Layout Shift) | ≤0.1 | 0.1–0.25 | >0.25 |

## Evaluation Method

Google evaluates the **75th percentile** of page visits from the CrUX (Chrome User Experience Report) dataset. 75% of real-world visits must meet the "good" threshold to pass.

## LCP Subparts (February 2025)

Available in CrUX data since February 2025:
1. **TTFB** (Time to First Byte) — server response time
2. **Resource Load Delay** — time from TTFB to start of LCP resource load
3. **Resource Load Time** — time to download LCP resource
4. **Element Render Delay** — time from resource load end to LCP rendering

## Common LCP Optimization

- Preload LCP image: `<link rel="preload" as="image" href="hero.webp">`
- Add `fetchpriority="high"` to LCP image element
- Use CDN for fast TTFB (<200ms target)
- Avoid render-blocking CSS/JS above the fold
- Use WebP/AVIF formats for images
- Implement critical CSS inline

## Common INP Optimization

- Break long JavaScript tasks into chunks <50ms
- Use `requestIdleCallback()` for non-critical work
- Avoid synchronous XHR
- Debounce event handlers
- Reduce DOM size (<1,500 elements recommended)
- Minimize third-party scripts

## Common CLS Optimization

- Always set `width` and `height` on images
- Use CSS `aspect-ratio` as a fallback
- Reserve space for ads and embeds
- Avoid inserting content above existing content
- Use `font-display: optional` for web fonts
- Preload critical web fonts

## Tooling (2025-2026)

- **Lighthouse 13.0** (October 2025): Reorganized performance categories and updated scoring weights. Lab tool — validate against CrUX field data.
- **CrUX Vis** replaced CrUX Dashboard (November 2025). Use https://cruxvis.withgoogle.com or CrUX API directly.
- **PageSpeed Insights API**: `https://www.googleapis.com/pagespeedonline/v5/runPagespeed?url=URL`

## Mobile vs Desktop

Google ranks based on mobile Googlebot since July 5, 2024 (mobile-first indexing is 100% complete). Always check mobile CWV scores first.

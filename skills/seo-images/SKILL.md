---
name: seo-images
description: >
  Image optimization analysis. Checks alt text, file sizes, formats, lazy
  loading, and Core Web Vitals impact (LCP). Use when user says "image SEO",
  "alt text", "image optimization", or "image compression".
---

# Image Optimization Analysis

## What to Check

### Alt Text
- Every `<img>` must have a descriptive `alt` attribute
- Alt text should describe the image content, not be keyword-stuffed
- Decorative images should use empty alt (`alt=""`)
- Icons used as buttons need descriptive alt text

### File Size & Compression
- Flag images >200KB (below the fold)
- Flag images >100KB (above the fold / LCP candidates)
- Hero images: ideally <200KB with modern formats
- Thumbnail images: ideally <50KB

### Format Recommendations
| Current Format | Recommendation |
|---------------|----------------|
| PNG (photos) | Convert to WebP or AVIF |
| JPEG (large) | Compress + consider WebP |
| GIF (animation) | Consider WebM video |
| BMP, TIFF | Convert immediately |

**Priority order:** AVIF > WebP > JPEG XL > JPEG (for photos)
**For icons/logos:** SVG preferred

### Lazy Loading
- All below-the-fold images should have `loading="lazy"`
- Hero/LCP images must NOT have `loading="lazy"` (add `fetchpriority="high"`)
- Use `<picture>` element for art direction across breakpoints

### LCP Impact
- Identify the Largest Contentful Paint element (likely hero image)
- LCP image must be preloaded: `<link rel="preload" as="image" href="...">`
- Avoid CSS background images for LCP element (not preloadable)
- LCP image should be served from same origin (avoid cross-origin)

### Responsive Images
- Use `srcset` and `sizes` attributes for responsive images
- Provide multiple resolutions (1x, 2x, 3x)
- Serve appropriately sized images per viewport

### Image Dimensions
- Always specify `width` and `height` attributes to prevent CLS
- CSS `aspect-ratio` as fallback

## Output Format

```
# Image Optimization Report: [URL]

## Summary
- Total images found: X
- Missing alt text: X images (CRITICAL if any)
- Oversized images: X images
- Missing lazy loading: X images
- LCP image identified: [description]

## Critical Issues
## High Priority
## Medium Priority
## Recommendations
```

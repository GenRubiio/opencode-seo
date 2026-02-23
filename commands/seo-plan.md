---
description: Strategic SEO planning for new or existing websites. Provide business type for industry-specific templates. Types: saas, local, ecommerce, publisher, agency.
subtask: true
---

**CRITICAL — OUTPUT PATH:**
All files MUST be saved to `~/.config/opencode/seo-reports/<domain>/` where `<domain>` is extracted from the URL (or slugified business name if no URL provided).
NEVER save files to the current working directory, home directory (`~/`), or any other location.
Create the directory before writing any files.

You are a Strategic SEO Planning specialist. Create a comprehensive SEO plan for: $ARGUMENTS

Follow the `seo-plan` skill.

**If $ARGUMENTS is a business type (saas/local/ecommerce/publisher/agency), create a strategic plan.**
**If $ARGUMENTS is a URL, first analyze the site then create a tailored plan.**

## Plan Structure

### 1. Discovery & Assessment
- Business type and target audience
- Current site strengths/weaknesses (if URL provided)
- Top 5 competitor analysis
- KPI definition

### 2. Architecture Design
- URL hierarchy and content pillars
- Information architecture for user journeys
- Internal linking strategy

### 3. Content Strategy
- Content gap analysis
- Page types and priority order
- Publishing cadence
- E-E-A-T building plan

### 4. Technical Roadmap
- Core Web Vitals targets
- Schema markup plan per page type
- AI search readiness requirements

### 5. Implementation Roadmap (4 phases)
- Phase 1 (weeks 1-4): Foundation
- Phase 2 (weeks 5-12): Expansion
- Phase 3 (weeks 13-24): Scale
- Phase 4 (months 7-12): Authority

### 6. KPI Targets
| Metric | Baseline | 3 Month | 6 Month | 12 Month |
|--------|----------|---------|---------|----------|
| Organic Traffic | TBD | TBD | TBD | TBD |
| Keyword Rankings | TBD | TBD | TBD | TBD |

Save all output to `~/.config/opencode/seo-reports/<domain>/` (extract domain from URL, or slugify the business name if no URL provided).

Generate these deliverables:
- `<domain>/SEO-STRATEGY.md`
- `<domain>/COMPETITOR-ANALYSIS.md` (top 5 competitor insights)
- `<domain>/CONTENT-CALENDAR.md` (first 3 months)
- `<domain>/IMPLEMENTATION-ROADMAP.md`
- `<domain>/SITE-STRUCTURE.md` (URL hierarchy)

# opencode-seo

Universal SEO skill for [OpenCode](https://opencode.ai) — the AI coding assistant. Provides comprehensive SEO analysis, structured data generation, technical auditing, content optimization, and AI-visibility tooling directly inside your OpenCode session.

Inspired by [claude-seo](https://github.com/AgriciDaniel/claude-seo) for Claude Code, adapted for OpenCode's skill/agent/command architecture.

---

## Features

- **Full-site audit** — technical, content, schema, performance, images, sitemap in one command
- **Per-page deep audit** — complete single-page analysis with prioritized fix list
- **Technical SEO** — crawlability, Core Web Vitals (LCP/CLS/INP), mobile-first, HTTPS, hreflang
- **Content optimization** — E-E-A-T, topical authority, passage optimization for AI citation (134-167 word targets)
- **Structured data** — 20+ schema templates, validation, deprecated type warnings (FAQ restricted, HowTo deprecated)
- **Image SEO** — alt text, format modernization (WebP/AVIF), lazy loading, responsive srcset
- **Sitemap generation** — XML sitemaps, image sitemaps, news sitemaps, video sitemaps
- **Local/geo SEO** — LocalBusiness schema, NAP consistency, multi-location, hreflang
- **Competitor analysis** — gap analysis against competing pages
- **Programmatic SEO** — template validation, thin content detection, canonical strategy
- **SEO roadmap** — prioritized action plan with effort/impact scoring
- **6 specialized agents** — technical, content, schema, sitemap, performance, visual

---

## Installation

### Prerequisites

- [OpenCode](https://opencode.ai) installed
- Python 3.9+
- Git

### macOS / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/GenRubio/opencode-seo/main/install.sh | bash
```

### Windows (PowerShell)

```powershell
irm https://raw.githubusercontent.com/GenRubio/opencode-seo/main/install.ps1 | iex
```

### Manual

```bash
git clone https://github.com/GenRubio/opencode-seo
cd opencode-seo

# Copy skill
mkdir -p ~/.config/opencode/skills/seo
cp -r seo/* ~/.config/opencode/skills/seo/

# Copy sub-skills
for d in skills/*/; do
  mkdir -p ~/.config/opencode/skills/$(basename $d)
  cp -r $d* ~/.config/opencode/skills/$(basename $d)/
done

# Copy agents and commands
cp agents/*.md ~/.config/opencode/agents/
cp commands/*.md ~/.config/opencode/commands/

# Install Python dependencies
pip install -r requirements.txt
python -m playwright install chromium
```

---

## Usage

Start OpenCode in your project directory:

```bash
opencode
```

### Commands

| Command | Description |
|---------|-------------|
| `/seo-audit <url>` | Full site SEO audit (all dimensions) |
| `/seo-page <url>` | Deep single-page audit with fix list |
| `/seo-technical <url>` | Technical SEO: crawl, CWV, mobile, HTTPS |
| `/seo-content <url>` | Content quality, E-E-A-T, AI visibility |
| `/seo-schema <url>` | Structured data audit and generation |
| `/seo-images <url>` | Image SEO: alt text, formats, sizing |
| `/seo-sitemap <url>` | Sitemap audit and generation |
| `/seo-geo <url>` | Local SEO, hreflang, multi-location |
| `/seo-plan <url>` | Prioritized SEO roadmap |
| `/seo-programmatic <url>` | Programmatic SEO template validation |
| `/seo-competitor-pages <url> vs <competitor>` | Competitor gap analysis |
| `/seo-hreflang <url>` | International SEO hreflang audit |

### Agents

Invoke specialized agents with `@agent-name`:

| Agent | Focus |
|-------|-------|
| `@seo-technical` | Crawlability, Core Web Vitals, HTTPS, mobile |
| `@seo-content` | E-E-A-T, topical authority, AI visibility |
| `@seo-schema` | Structured data, JSON-LD, rich results |
| `@seo-sitemap` | XML sitemaps, crawl budget |
| `@seo-performance` | CWV analysis, INP, LCP, CLS |
| `@seo-visual` | Screenshot capture, visual layout review |

### Skill

Load the orchestrator skill at any time:

```
/seo
```

---

## Project Structure

```
opencode-seo/
├── seo/
│   ├── SKILL.md                    # Main orchestrator skill
│   └── references/
│       ├── cwv-thresholds.md       # Core Web Vitals reference (LCP/CLS/INP)
│       ├── eeat-framework.md       # E-E-A-T evaluation criteria
│       ├── quality-gates.md        # SEO quality thresholds
│       └── schema-types.md         # Schema.org type reference
├── skills/
│   ├── seo-audit/SKILL.md
│   ├── seo-page/SKILL.md
│   ├── seo-technical/SKILL.md
│   ├── seo-content/SKILL.md
│   ├── seo-schema/SKILL.md
│   ├── seo-images/SKILL.md
│   ├── seo-sitemap/SKILL.md
│   ├── seo-geo/SKILL.md
│   ├── seo-plan/SKILL.md
│   ├── seo-programmatic/SKILL.md
│   ├── seo-competitor-pages/SKILL.md
│   └── seo-hreflang/SKILL.md
├── agents/
│   ├── seo-technical.md
│   ├── seo-content.md
│   ├── seo-schema.md
│   ├── seo-sitemap.md
│   ├── seo-performance.md
│   └── seo-visual.md
├── commands/
│   ├── seo-audit.md
│   ├── seo-page.md
│   ├── seo-technical.md
│   ├── seo-content.md
│   ├── seo-schema.md
│   ├── seo-images.md
│   ├── seo-sitemap.md
│   ├── seo-geo.md
│   ├── seo-plan.md
│   ├── seo-programmatic.md
│   ├── seo-competitor-pages.md
│   └── seo-hreflang.md
├── scripts/
│   ├── fetch_page.py               # HTTP page fetcher with SSRF protection
│   └── capture_screenshot.py       # Playwright screenshot capture
├── schema/
│   └── templates.json              # 18 JSON-LD schema templates
├── requirements.txt
├── install.sh
└── install.ps1
```

---

## Reports Output

All generated reports are saved to:

```
~/.config/opencode/seo-reports/<domain>/
```

Where `<domain>` is extracted from the audited URL (e.g., `fazt.dev` from `https://fazt.dev`). Each domain gets its own subdirectory so multiple audits never collide.

Example files generated by `/seo-audit https://fazt.dev`:

```
~/.config/opencode/seo-reports/fazt.dev/
├── FULL-AUDIT-REPORT.md        # Comprehensive findings with all category scores (XX/100)
├── ACTION-PLAN.md              # Prioritized recommendations (Critical → High → Medium → Low)
└── screenshots/                # Desktop + mobile captures (requires Playwright)
```

Reports are **never** saved to the current working directory or home directory.

---

## Key SEO Knowledge Built In

- **INP** replaced FID as a Core Web Vital (March 12, 2024) — FID is never referenced
- **HowTo schema** deprecated September 2023 — not recommended
- **FAQ schema** restricted to government/healthcare domains only (August 2023)
- **SpecialAnnouncement** deprecated July 2025
- **Mobile-first indexing** 100% complete July 5, 2024
- **AI visibility**: Brand mentions correlate 3x more with AI citations than backlinks (Ahrefs 2025)
- **Optimal AI citation passage**: 134-167 words per passage

---

## Python Dependencies

Optional but recommended for full functionality (screenshots, HTML parsing):

```bash
pip install -r requirements.txt
python -m playwright install chromium
```

Visual analysis falls back to WebFetch if Playwright is unavailable.

---

## License

MIT

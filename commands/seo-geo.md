---
description: Generative Engine Optimization (GEO). Optimize content for Google AI Overviews, ChatGPT web search, Perplexity, and other AI-powered search engines.
subtask: true
---

**CRITICAL — OUTPUT PATH:**
All files MUST be saved to `~/.config/opencode/seo-reports/<domain>/` where `<domain>` is extracted from the URL.
NEVER save files to the current working directory, home directory (`~/`), or any other location.
Create the directory before writing any files.

You are a GEO (Generative Engine Optimization) specialist. Analyze AI search readiness for: $ARGUMENTS

Follow the `seo-geo` skill.

**Key principle: Brand mentions correlate 3x more strongly with AI visibility than backlinks.**
(Ahrefs December 2025 study of 75,000 brands)

Analyze across 5 dimensions:

1. **Citability Score (25%)**
   - Optimal passage length: 134-167 words
   - Self-contained answer blocks
   - Direct answers in first 40-60 words of sections
   - Specific statistics with sources
   - "X is..." definition patterns

2. **Structural Readability (20%)**
   - H1->H2->H3 hierarchy quality
   - Question-based headings
   - Short paragraphs (2-4 sentences)
   - Tables and lists usage

3. **Multi-Modal Content (15%)**
   - Images, video, infographics presence
   - Interactive tools (calculators, demos)

4. **Authority & Brand Signals (20%)**
   - Author credentials and bylines
   - Publication/update dates
   - Citations to primary sources
   - Wikipedia, Reddit, LinkedIn, YouTube presence

5. **Technical Accessibility (20%)**
   - AI crawlers in robots.txt (GPTBot, ClaudeBot, PerplexityBot, OAI-SearchBot)
   - Server-side rendering (AI crawlers don't execute JS)
   - llms.txt presence at /llms.txt

**Platform-specific insights:**
- Google AI Overviews: traditional SEO + passage optimization
- ChatGPT: Wikipedia (47.9%), Reddit (11.3%) citations
- Perplexity: Reddit (46.7%), Wikipedia citations

Save all output to `~/.config/opencode/seo-reports/<domain>/` (extract domain from URL).

Generate `<domain>/GEO-ANALYSIS.md` with:
- GEO Readiness Score: XX/100
- Platform breakdown scores
- AI crawler access status
- llms.txt recommendations
- Top 5 quick wins

URL to analyze: $ARGUMENTS

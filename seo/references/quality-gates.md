# Quality Gates

## Content Length Minimums

These are topical coverage floors, not targets. Google confirms word count is NOT a direct ranking factor. The goal is comprehensive topical coverage.

| Page Type | Minimum Words | Notes |
|-----------|---------------|-------|
| Homepage | 500 | Can be lower if UX-focused (SaaS landing pages) |
| Service page | 800 | 1,000-1,500 for competitive niches |
| Blog post | 1,500 | Long-form (2,500-4,000) for competitive topics |
| Product page | 300+ | 400+ for complex/technical products |
| Location page | 500-600 | Must be 60%+ unique content |
| Category page | 300-500 | Focus on navigation + context |
| About page | 400 | Real company info, team, history |
| FAQ page | 300+ | Genuine Q&A, not thin answers |

## Uniqueness Thresholds

| Page Type | Min Unique Content |
|-----------|-------------------|
| Location pages | 60% |
| Programmatic pages | 40% |
| Product pages | 70% |
| Blog posts | 95% |

## Location Page Quality Gates

- **WARNING** at 30+ location pages: Require evidence of 60%+ unique content
- **HARD STOP** at 50+ location pages: Halt and require explicit user justification

Why: Google's doorway page algorithm actively penalizes programmatic location pages with thin/duplicate content. These can trigger sitewide penalties.

## Programmatic Page Quality Gates

- **WARNING** at 100+ programmatic pages: Require content uniqueness audit
- **HARD STOP** at 500+ programmatic pages: Halt and require explicit justification

## Thin Content Thresholds

Flag as thin content:
- Pages below minimum word counts (above)
- Pages with >70% identical content across templates
- Pages with no unique user value vs existing content
- Pages targeting exact same keyword as another page (cannibalization)

## Schema Restrictions

| Schema Type | Status | Rule |
|-------------|--------|------|
| HowTo | DEPRECATED | Never recommend (removed Sept 2023) |
| FAQ | RESTRICTED | Only gov/healthcare sites (Aug 2023) |
| SpecialAnnouncement | DEPRECATED | Never recommend (July 2025) |
| CourseInfo | DEPRECATED | Retired June 2025 |
| EstimatedSalary | DEPRECATED | Retired June 2025 |
| LearningVideo | DEPRECATED | Retired June 2025 |

## Core Web Vitals Hard Rules

- Always use INP (never FID) for interactivity metric
- INP replaced FID on March 12, 2024
- FID was fully removed from all Chrome tools on September 9, 2024

## AI Crawler Rules

Never recommend blocking all AI crawlers blanket. Evaluate strategy:
- Allow GPTBot + OAI-SearchBot for ChatGPT visibility
- Allow ClaudeBot for Claude visibility
- Allow PerplexityBot for Perplexity visibility
- Block CCBot and Bytespider if AI training restriction desired
- Blocking Google-Extended only prevents Gemini training, NOT Google Search

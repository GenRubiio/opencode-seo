---
name: seo-schema
description: >
  Schema.org markup detection, validation, and generation. Detects JSON-LD,
  Microdata, RDFa. Validates against Google's supported types. Generates
  correct JSON-LD. Aware of deprecated types. Use when user says "schema",
  "structured data", "rich results", "JSON-LD", or "markup".
---

# Schema Markup Analysis

## Core Rules

### Never Recommend These (Deprecated):
- **HowTo**: Rich results removed September 2023
- **SpecialAnnouncement**: Deprecated July 31, 2025
- **CourseInfo, EstimatedSalary, LearningVideo**: Retired June 2025

### Restricted Schema:
- **FAQ**: ONLY for government and healthcare authority sites (restricted August 2023)

### Always Prefer:
- JSON-LD format over Microdata or RDFa
- `https://schema.org` as @context (not http)
- Absolute URLs (not relative)
- ISO 8601 date format

## Validation Checklist

For any schema block, verify:
1. @context is "https://schema.org"
2. @type is valid and not deprecated
3. All required properties present
4. Property values match expected types
5. No placeholder text (e.g., "[Business Name]")
6. URLs are absolute
7. Dates are ISO 8601 format

## Common Schema Types

Recommend freely:
- Organization, LocalBusiness
- Article, BlogPosting, NewsArticle
- Product, Offer, Service
- BreadcrumbList, WebSite, WebPage
- Person, Review, AggregateRating
- VideoObject, Event, JobPosting

### Video Schema Types (New)
- VideoObject — Video page markup with thumbnails, duration, upload date
- BroadcastEvent — LIVE badge support for live streaming content
- Clip — Key moments / chapters within videos
- SeekToAction — Enable seek functionality in video rich results
- SoftwareSourceCode — Open source and code repository pages

## Output Format

Provide:
- Detection results (what schema exists)
- Validation results (pass/fail per block)
- Missing opportunities based on page type
- Generated JSON-LD for implementation

## Schema Templates by Industry

### SaaS/Software
- SoftwareApplication
- FAQPage (restricted — avoid for commercial sites)
- Organization + sameAs

### Local Business
- LocalBusiness (subtype: Restaurant, MedicalBusiness, etc.)
- GeoCoordinates
- OpeningHoursSpecification

### E-commerce
- Product with Offer
- AggregateRating
- BreadcrumbList

### Publisher/Blog
- Article / BlogPosting
- Person (author)
- NewsArticle (for news publishers)

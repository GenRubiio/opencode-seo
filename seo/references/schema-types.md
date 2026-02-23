# Schema Types Reference (2026)

## Supported by Google for Rich Results

### Always Safe to Recommend

| Schema Type | Use Case |
|-------------|----------|
| Article | News articles, blog posts |
| BlogPosting | Blog content |
| NewsArticle | News publisher content |
| BreadcrumbList | Navigation hierarchy |
| WebSite | Homepage (enables sitelinks searchbox) |
| WebPage | Generic page |
| Organization | Company/brand information |
| LocalBusiness | Physical business locations |
| Person | Author/team member pages |
| Product | E-commerce product pages |
| Offer | Product pricing and availability |
| AggregateRating | Rating summaries |
| Review | Individual reviews |
| Service | Service offering pages |
| Event | Events and happenings |
| JobPosting | Job listings |
| Recipe | Recipe content |
| VideoObject | Video content |
| ImageObject | Image content |
| SoftwareApplication | App/software pages |

### Video Schema (New 2025-2026)

| Schema Type | Use Case |
|-------------|----------|
| VideoObject | Video page markup with thumbnails, duration, upload date |
| BroadcastEvent | LIVE badge support for live streaming content |
| Clip | Key moments / chapters within videos |
| SeekToAction | Enable seek functionality in video rich results |
| SoftwareSourceCode | Open source and code repository pages |

### LocalBusiness Subtypes (use most specific)

- Restaurant, FoodEstablishment
- MedicalBusiness, Dentist, Physician
- LegalService, Attorney
- FinancialService, AccountingService
- HomeAndConstructionBusiness, Plumber, Electrician
- AutomotiveBusiness, AutoRepair
- SportsActivityLocation, FitnessCenter

## DEPRECATED - Never Recommend

| Schema Type | Status | Date |
|-------------|--------|------|
| HowTo | DEPRECATED | September 2023 |
| FAQ | RESTRICTED (gov/health only) | August 2023 |
| SpecialAnnouncement | DEPRECATED | July 31, 2025 |
| CourseInfo | DEPRECATED | June 2025 |
| EstimatedSalary | DEPRECATED | June 2025 |
| LearningVideo | DEPRECATED | June 2025 |

## JSON-LD Format Rules

Always use JSON-LD over Microdata or RDFa.

```json
{
  "@context": "https://schema.org",
  "@type": "Article",
  "headline": "Article Title",
  "author": {
    "@type": "Person",
    "name": "Author Name"
  },
  "datePublished": "2026-02-23",
  "dateModified": "2026-02-23"
}
```

**Rules:**
- Use `https://schema.org` (not http)
- Absolute URLs (not relative paths)
- ISO 8601 dates (YYYY-MM-DD or YYYY-MM-DDTHH:MM:SS+TZ)
- No placeholder text like "[Business Name]"
- All required properties must be present

## Organization Schema Template

```json
{
  "@context": "https://schema.org",
  "@type": "Organization",
  "name": "Company Name",
  "url": "https://example.com",
  "logo": "https://example.com/logo.png",
  "contactPoint": {
    "@type": "ContactPoint",
    "telephone": "+1-555-000-0000",
    "contactType": "customer service"
  },
  "sameAs": [
    "https://twitter.com/company",
    "https://linkedin.com/company/company",
    "https://facebook.com/company"
  ]
}
```

## Product Schema Template (E-commerce)

```json
{
  "@context": "https://schema.org",
  "@type": "Product",
  "name": "Product Name",
  "image": "https://example.com/product.jpg",
  "description": "Product description",
  "sku": "SKU123",
  "brand": {
    "@type": "Brand",
    "name": "Brand Name"
  },
  "offers": {
    "@type": "Offer",
    "url": "https://example.com/product",
    "priceCurrency": "USD",
    "price": "99.99",
    "availability": "https://schema.org/InStock"
  },
  "aggregateRating": {
    "@type": "AggregateRating",
    "ratingValue": "4.5",
    "reviewCount": "89"
  }
}
```

## LocalBusiness Schema Template

```json
{
  "@context": "https://schema.org",
  "@type": "LocalBusiness",
  "name": "Business Name",
  "image": "https://example.com/photo.jpg",
  "address": {
    "@type": "PostalAddress",
    "streetAddress": "123 Main St",
    "addressLocality": "City",
    "addressRegion": "State",
    "postalCode": "12345",
    "addressCountry": "US"
  },
  "geo": {
    "@type": "GeoCoordinates",
    "latitude": 40.75,
    "longitude": -73.99
  },
  "telephone": "+1-555-000-0000",
  "openingHoursSpecification": [
    {
      "@type": "OpeningHoursSpecification",
      "dayOfWeek": ["Monday", "Tuesday", "Wednesday", "Thursday", "Friday"],
      "opens": "09:00",
      "closes": "17:00"
    }
  ]
}
```

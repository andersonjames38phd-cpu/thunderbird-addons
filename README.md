# Thunderbird Add-ons Scraper: Extensions, Daily Users and Ratings

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/thunderbird-addons)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20add--on-brightgreen)](#pricing)

**Export Thunderbird extensions and themes from addons.thunderbird.net with daily users, ratings, reviews, categories, version, Thunderbird compatibility, created and updated dates, developer, homepage and support links.** Search by keyword or category, or list the most used add-ons. No API key.

addons.thunderbird.net lists 2,379 extensions and 1,168 themes. ImportExportTools NG leads with about 300,000 daily users.

**Try it now →** [apify.com/Turboextract/thunderbird-addons](https://apify.com/Turboextract/thunderbird-addons)

---

## Why this exists

- addons.thunderbird.net shows one add-on page at a time.
- Comparing add-ons by daily users, ratings and Thunderbird support means a lot of clicking.
- There is no export for a search or a category.
- Add-on developers and IT teams need the data in one sheet.

---

## Who this is for

- **Add-on developers** checking competitors before they build
- **Email and productivity companies** finding integrations and partners
- **IT teams** reviewing which add-ons are safe and maintained
- **Researchers** studying the Thunderbird ecosystem
- **Marketers** finding active open source projects to work with

---

## What you get

```json
{
  "name": "Provider for Google Calendar",
  "slug": "provider-for-google-calendar",
  "dailyUsers": 146853,
  "rating": 3.48,
  "ratingsCount": 1799,
  "categories": ["miscellaneous"],
  "version": "128.5.13",
  "minThunderbird": "128.0",
  "maxThunderbird": "161.*",
  "created": "2007-03-10",
  "lastUpdated": "2026-11-03",
  "developers": ["Philipp Kewisch"],
  "homepage": "https://github.com/kewisch/gdata-provider/wiki/FAQ",
  "url": "https://addons.thunderbird.net/en-US/thunderbird/addon/provider-for-google-calendar/"
}
```

The sample is shortened. Rows also include the summary, description, tags, reviews count, support link, icon and flags for experimental, paid and public source add-ons.

---

## How it works

```mermaid
flowchart LR
    A[Keywords or categories] --> B[Thunderbird add-ons API]
    B --> C[Filters: users, updated date]
    C --> D[Rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Search keywords**, like `calendar`, or **Categories**, like `privacy-and-security`.
3. Leave both empty for the most used add-ons.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~thunderbird-addons/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"categories": ["composition"], "maxResults": 100}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/thunderbird-addons").call(run_input={"searchQueries": ["encryption"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["name"], row["dailyUsers"], row["rating"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | calendar | Words to search add-ons |
| `categories` | – | composition, contacts, calendar, appearance and more |
| `addonType` | extension | Extensions or themes |
| `sort` | relevance | Relevance, most users, top rated, newest, updated, name |
| `minUsers` | 0 | Skip add-ons with fewer daily users |
| `updatedWithinDays` | 0 | Only add-ons updated in the last N days |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per add-on delivered.** 1,000 add-ons cost $0.50.

| Option | 1,000 add-ons |
|---|---|
| **Thunderbird Add-ons Scraper** | **$0.50** |
| Writing your own scripts | hours |
| Copying from addons.thunderbird.net by hand | days |

---

## Common use cases

- **Market research**: which email features people install most
- **Competitor tracking**: ratings, users and release dates side by side
- **Partner lists**: active add-on developers with homepages
- **Maintenance checks**: add-ons not updated for the latest Thunderbird
- **Datasets**: Thunderbird ecosystem data for research or AI

---

## Tips for best results

- Use `maxThunderbird` to spot add-ons that may not work with the newest Thunderbird.
- Set **Updated within days** to 30 for recently maintained add-ons only.
- Daily users are the average Thunderbird reports, the best measure of real use.

---

## Pairs well with

- [Firefox Add-ons Scraper](https://apify.com/Turboextract/firefox-addons): Firefox extensions with users and ratings
- [Chrome Extension Leads](https://apify.com/Turboextract/chrome-extension-leads): Chrome Web Store extensions
- [GNOME Extensions Scraper](https://apify.com/Turboextract/gnome-extensions): GNOME Shell extensions with downloads

---

## FAQ

**Do I need a key?** No. The actor uses the public addons.thunderbird.net API.

**Does it include developer emails?** No. Rows never include email addresses.

**Does it cover themes?** Yes. Set **Type** to Themes.

**How fresh is the data?** Live. New versions show up as soon as they are approved.

**Does it include reviews text?** No. It includes the rating, ratings count and reviews count.

---

## SEO keywords

Thunderbird add-ons scraper, Thunderbird extensions list, addons.thunderbird.net API, Thunderbird add-on users, email client extensions dataset, Thunderbird themes export, Thunderbird plugin ratings

---

## Support

- Actor page: https://apify.com/Turboextract/thunderbird-addons
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.

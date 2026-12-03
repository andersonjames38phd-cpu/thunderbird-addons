#!/usr/bin/env bash
# Thunderbird Add-ons Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~thunderbird-addons"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Most used composition add-ons (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [],
    "categories": [
      "composition"
    ],
    "maxResults": 100
  }'

# 2. Search encryption add-ons (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "encryption"
    ],
    "maxResults": 50
  }'

# 3. Recently updated add-ons (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [],
    "sort": "updated",
    "updatedWithinDays": 30,
    "maxResults": 100
  }'

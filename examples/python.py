"""Thunderbird Add-ons Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Most used composition add-ons
run = client.actor("Turboextract/thunderbird-addons").call(run_input={
    "searchQueries": [],
    "categories": [
        "composition"
    ],
    "maxResults": 100
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("name"), item.get("dailyUsers"), item.get("rating"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")

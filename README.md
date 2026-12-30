<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=kamerastore-scraper"><img src="images/banner.png" alt="Kamerastore Scraper API by Piloterr – scrape Kamerastore data as JSON" width="100%"></a>
</p>

# Kamerastore Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=kamerastore-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Kamerastore Scraper API** lets you extract public data from Kamerastore as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Kamerastore Product API** — Read a used camera or lens page on Kamerastore: price in euros, condition, brand, SKU, shutter count, colour, image and availability.
- **Kamerastore Search API** — Search used cameras and lenses on Kamerastore by keyword or search URL and get prices in euros, condition, images, links and page numbers.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Kamerastore Product API](#kamerastore-product-api) | `/v2/kamerastore/product` | 100 | Read a used camera or lens page on Kamerastore |
| [Kamerastore Search API](#kamerastore-search-api) | `/v2/kamerastore/search` | 100 | Search used cameras and lenses on Kamerastore by keyword or search URL and get prices in euros, condition, images, links and page numbers. |

## Table of contents

- [How it works](#how-it-works)
- [Kamerastore Product API](#kamerastore-product-api)
- [Kamerastore Search API](#kamerastore-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=kamerastore-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Kamerastore Product API

Read a used camera or lens page on Kamerastore: price in euros, condition, brand, SKU, shutter count, colour, image and availability.

`GET | POST https://api.piloterr.com/v2/kamerastore/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A Kamerastore product URL, or the product handle (letters, digits and hyphens). |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/kamerastore/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://kamerastore.com/en-eu/products/canon-eos-550d-canon-ef-s-t164371",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type KamerastoreProduct = {
  id?: string;
  sku?: string;
  url?: string;
  brand?: string;
  color?: string;
  image?: string;
  price?: number;
  title?: string;
  condition?: string;
  availability?: string;
  price_display?: string;
  shutter_count?: number;
  condition_rating?: string;
};

const params = new URLSearchParams({
  "query": "https://kamerastore.com/en-eu/products/canon-eos-550d-canon-ef-s-t164371",
});

const response = await fetch(`https://api.piloterr.com/v2/kamerastore/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as KamerastoreProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/kamerastore/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://kamerastore.com/en-eu/products/canon-eos-550d-canon-ef-s-t164371"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "15564795609421",
  "sku": "T164371",
  "url": "https://kamerastore.com/en-eu/products/canon-eos-550d-canon-ef-s-t164371",
  "brand": "Canon",
  "color": "Black",
  "image": "https://kamerastore.com/cdn/shop/files/46_KX1625-1.jpg?v=1797250448",
  "price": 125,
  "title": "Canon EOS 550D",
  "condition": "Used",
  "availability": "In stock online",
  "price_display": "€125,00 EUR",
  "shutter_count": 8700,
  "condition_rating": "Certified"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Numeric product identifier used by the shop. |
| `sku` | string | Shop stock reference of this copy. |
| `url` | string | Canonical URL of the product page. |
| `brand` | string | Manufacturer of the item. |
| `color` | string | Colour of the item. |
| `image` | string | URL of the main product photo. |
| `price` | integer | Current price in euros. |
| `title` | string | Name of the camera, lens or accessory. |
| `condition` | string | Condition from the specification table, such as Used. |
| `availability` | string | In stock online when the page says so, otherwise null. |
| `price_display` | string | Price as written on the page, such as €125,00 EUR. |
| `shutter_count` | integer | Number of shutter actuations, or null when the page does not give it. |
| `condition_rating` | string | Condition grade given by the shop, such as Certified, or null. |

## Kamerastore Search API

Search used cameras and lenses on Kamerastore by keyword or search URL and get prices in euros, condition, images, links and page numbers.

`GET | POST https://api.piloterr.com/v2/kamerastore/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | A keyword, or a kamerastore.com search URL carrying a q parameter. At most 500 characters. |
| `page` | number | — | Page number, starting at 1. A value above 1 takes precedence over the page in a search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/kamerastore/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "canon",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type KamerastoreSearch = {
  results?: {
    id?: string;
    url?: string;
    image?: string;
    price?: number;
    title?: string;
    condition?: string;
    price_display?: string;
    condition_rating?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "canon",
});

const response = await fetch(`https://api.piloterr.com/v2/kamerastore/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as KamerastoreSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/kamerastore/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "canon"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "11066219430221",
      "url": "https://kamerastore.com/en-eu/products/canon-eos-r8-canon-rf-t161093",
      "image": "https://kamerastore.com/cdn/shop/files/48_-_LB8930-1.jpg?v=1794837261&width=500",
      "price": 899,
      "title": "Canon EOS R8",
      "condition": "Used",
      "price_display": "€899,00 EUR",
      "condition_rating": "Certified"
    },
    {
      "id": "10958120419661",
      "url": "https://kamerastore.com/en-eu/products/canon-eos-c70-canon-rf-t156592",
      "image": "https://kamerastore.com/cdn/shop/files/12-10-26-36638_d2375f88-13c9-4096-8294-1cca397770ab.jpg?v=1791975237&width=500",
      "price": 2198.24,
      "title": "Canon EOS C70",
      "condition": "Used",
      "price_display": "€2.198,24 EUR",
      "condition_rating": null
    }
  ],
  "pagination": {
    "next": "https://kamerastore.com/en-eu/search?q=canon&page=2",
    "page": 1,
    "per_page": 34,
    "total_pages": 30,
    "total_results": 1002
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Products on this page: id, title, url, price in euros, price_display, condition, condition_rating and image. |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].title` | string |  |
| `results[].condition` | string |  |
| `results[].price_display` | string |  |
| `results[].condition_rating` | string |  |
| `pagination` | object | Paging data: page, per_page, total_results, total_pages and next (URL of the next page or null). |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Kamerastore plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=kamerastore-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Kamerastore?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/kamerastore/product` **100**, `/v2/kamerastore/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=kamerastore-scraper) for plans.

### What data does the Kamerastore API return?

Each endpoint returns structured JSON: **Kamerastore Product** — `id`, `sku`, `url`, `brand`, `color`, `image`; **Kamerastore Search** — `results[]`, `results[].id`, `results[].url`, `results[].image`, `results[].price`, `results[].title`.

### How do I paginate Kamerastore results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=kamerastore-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=kamerastore-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=kamerastore-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=kamerastore-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Kamerastore is a trademark of its respective owner. This repository is not affiliated with or endorsed by Kamerastore. Examples are released under the MIT license.</sub>

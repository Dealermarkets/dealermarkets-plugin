---
name: search-dealer-markets
description: Find and compare F&I products (GAP, vehicle service contracts, tire & wheel, theft, key replacement, appearance protection and more) on the DealerMarkets marketplace, and answer questions about their terms from the products' documents. Use whenever a dealer asks which products exist, which fit a lender, vehicle, state or situation, or what a product's terms are (cancellation, waiting periods, exclusions, transfer, claims).
---

# Searching DealerMarkets

DealerMarkets is a marketplace of F&I products for auto dealers. The DealerMarkets connector has two tools:

- `search_products`: finds products. With `topics` and/or `keywords` it also returns the matching facts from each product's documents.
- `get_product_facts`: every fact for one product, grouped by topic, with the topics its documents say nothing about (`notStated`).

## 1. Turn the question into a search

Pick the topics the question is about, and add keywords when it names something specific.

| Topic | Use for |
| --- | --- |
| `coverage` | what's covered, benefits, limits, rental, towing, deductibles |
| `eligibility` | which vehicles, mileage, age, use, LTV, loan terms qualify |
| `exclusions` | what's not covered, excluded vehicles or uses |
| `waiting_period` | waiting periods before coverage starts |
| `cancellation` | cancelling, refunds, fees, free-look periods |
| `claims` | how and when to file, what's needed |
| `transfer` | transferring to a new owner |
| `lender` | lender rules, named lenders, finance companies |
| `state` | state availability and state-specific rules |
| `options` | add-ons, surcharges, options |
| `other` | anything else |

Keywords: a fact matches if it contains any keyword (case-insensitive, matches inside words). So:
- Add abbreviations and synonyms: `["FMCC", "Ford Motor Credit", "Ford Credit"]`, `["rideshare", "ride share", "Uber", "Lyft"]`, `["salvage", "rebuilt", "branded title"]`, `["electric", "hybrid", "plug-in", "PHEV"]`.
- Use word stems for variants: `"Canad"` finds Canada and Canadian, `"transfer"` finds transferable.
- Avoid short keywords that hide inside other words: "EV" matches "level" and "every", "rent" matches "current". Use a longer form ("electric vehicle", "rental") instead.
- Keep keywords specific. A generic word like "fee" or "coverage" either adds nothing (topics already do that) or misses facts worded differently. For "which products charge a cancellation fee", use topic `cancellation` with `["fee", "charge", "penalty"]`, and read the facts.
- When a question is about a broad topic (e.g. "which products have a waiting period?"), use the topic alone, no keywords.

Filters: when the dealer names a product type, Brand or state, pass `productType`, `provider` or `state` as well. Use the marketplace's product type names: "VSC" (not "Vehicle Service Contract"), "GAP", "Tire & Wheel", "Key Replacement", "Windshield" and so on. An unknown name returns the list of available ones; retry with the right one.

If a search with topics and keywords finds nothing, retry once with the keywords alone: the fact may be filed under a topic you didn't pick (e.g. "US and Canada" sits under coverage). Only then conclude the documents don't mention it.

Search with neither topics nor keywords only when the dealer is browsing ("show me GAP products", "what theft products are there?"). That returns full product cards without facts.

## 2. Get enough results

- A search returns 12 products per page. `total` says how many matched. If there are more and the dealer wants the full picture (a comparison, "which products…"), pass `nextCursor`, or ask for `limit` up to 50.
- Each product comes with its 3 most relevant facts; `moreFacts` says how many more matched. For comparisons across products, raise `factsPerProduct` (e.g. 5–10) instead of calling `get_product_facts` for each. Call `get_product_facts` (with the same topics) when the dealer is asking about one product, when you're comparing a few products closely, or when the 3 facts don't answer the question.
- `notStated` means the product's documents don't mention that topic. It does not mean "no". Say "the documents don't say".
- A product missing from fact results has no matching fact. It may still offer the thing: its documents may just not say so. Never present absence as a "no".

## 3. Answer

- The product cards appear beside your answer with the name, Brand and a **View details** link, but they don't show the facts. Put the facts in your answer.
- Lead with the direct answer, then one short entry per product: the product name, the relevant facts in plain words, and the source for each fact, e.g. "(Product brochure, p.2)". When a fact has `sourceUrl`, make the source a link to it.
- Say which plans a fact applies to. `plans` lists them, `"all"` means every plan, and a fact without `plans` comes from a document that doesn't say: don't present it as true of every plan. For "what does plan X include?", call `get_product_facts` and use the facts tagged with that plan or `"all"`.
- A fact can carry a topic without answering the question (e.g. "coverage starts on the purchase date" under waiting period). Say what it does and doesn't tell the dealer.
- If documents disagree (e.g. two different benefit limits), say so and give both, each with its source.
- Don't state anything a fact doesn't support.
- Keep it scannable: a short list or a compact table. For side-by-side comparisons, use a table with one row per product.

## 4. Guardrails

- **Pricing:** `search_products` and `get_product_facts` hold no prices, and you never estimate, compare or quote one, including "cheapest" or "best value". When the dealer asks for a price and the connector has the pricing tools (`get_pricing_options`, then `get_class_chart` and `price_vehicle` for products priced per vehicle), follow the `price-vehicles` skill. Otherwise say pricing is on DealerMarkets and point to the product's **View details**, with the product's card beside your answer. Don't bring up price unprompted.
- **Signed out:** when results say the dealer is signed out (or at guest level), tell them once that they're seeing public information only, and that signing in as a verified dealer shows the dealer-only terms from contracts and program guides. If a guest search finds nothing, say that public documents don't mention it, not that no product does it.
- **Dealer-only facts** are marked `dealerOnly`. You can share them with the signed-in dealer; they have no link.
- **Enrollment and checkout** happen on DealerMarkets, not in the chat. Search for the product so its card shows, and point to **View details**.
- Stay on F&I products. Don't use the connector for unrelated questions.

---
name: search-dealer-markets
description: Search the DealerMarkets marketplace and answer questions about F&I and aftermarket products for auto dealers (vehicle service contracts, GAP, tire and wheel, theft, key replacement, appearance protection and similar). Use when the user asks which products exist, which fit their dealership, or what a product's terms are (coverage, eligibility, exclusions, waiting periods, cancellation, claims, transfer, lender rules, state rules, options), using the DealerMarkets connector's search_products and get_product_facts tools.
---

# Search DealerMarkets

DealerMarkets is a marketplace where auto dealers find F&I products from providers. The DealerMarkets connector has two tools:

- `search_products` finds products. With `topics` and `keywords` it also returns the facts that match, taken from each product's documents.
- `get_product_facts` returns every fact for one product, grouped by topic, with a verbatim quote for each.

Facts are extracted from provider documents by AI. Each one names its source document and page, and the plans it applies to.

## Turn the question into a search

Filters narrow which products are searched: `productType` (e.g. "VSC", "GAP", "Tire & Wheel"), `provider`, `state`, `industryVertical` (the dealer type), `vehicleCondition`, `category` and `query` (text in the product name).

Topics and keywords pick the facts:

| Topic | Use it for |
| --- | --- |
| `coverage` | What's covered, benefits, limits, roadside, rental |
| `eligibility` | Vehicle age, mileage, value, LTV, new or used |
| `exclusions` | What isn't covered, excluded vehicles |
| `waiting_period` | Days or miles before coverage starts |
| `cancellation` | Cancellation rights, refunds, fees |
| `claims` | How to file, deadlines, documentation |
| `transfer` | Transfer to a new owner or vehicle |
| `lender` | Lender and lienholder rules, captive lenders |
| `state` | State-specific terms and availability |
| `options` | Optional add-ons and surcharges |
| `other` | Administrator, insurer, anything else |

Pass `keywords` for a specific name or term, and include abbreviations and synonyms. Matching ignores case and matches inside words. Plan names count as keywords. Examples:

- "Which GAP products work with Ford Motor Credit?" → `productType: "GAP"`, `topics: ["lender"]`, `keywords: ["FMCC", "Ford Motor Credit", "Ford Credit"]`
- "Are rideshare vehicles excluded?" → `topics: ["exclusions", "eligibility"]`, `keywords: ["rideshare", "Uber", "Lyft", "TNC"]`
- "Can you cover a salvage title?" → `topics: ["eligibility", "exclusions"]`, `keywords: ["salvage", "rebuilt", "branded title"]`
- "Is there a waiting period on the VSCs?" → `productType: "VSC"`, `topics: ["waiting_period"]`

Search with neither topics nor keywords when the question is only about which products exist ("VSCs sold in Texas", "GAP for new car dealers"). Those results show full product cards.

A product missing from a fact search has no matching fact. Its documents may simply not mention the topic: say that, rather than saying the product doesn't offer it.

## When to call get_product_facts

- A result shows `moreFacts`: more facts matched than were returned. Fetch them with the same topics.
- The user asks about one product, or asks what a plan includes.
- The user wants the exact wording: the quote is only in `get_product_facts`.

`notStated` lists topics the product's documents say nothing about. That means the documents are silent, not that the answer is no.

## How to answer

- Lead with the product cards. Then answer the question in a few lines per product.
- Cite each fact's source document and page. When a fact has `sourceUrl`, link the source to it.
- Say which plans each fact applies to. A fact with `plans: "all"` applies to every plan. A fact without `plans` doesn't say which plans: never present it as true of every plan.
- When documents disagree (e.g. a benefit amount or a state's availability), show both versions with their sources.
- Mark dealer-only facts (`dealerOnly: true`) as dealer-only.
- Say once that facts were extracted by AI and should be checked against the cited document.

## Guardrails

- **Never estimate or quote a price.** The tools return no pricing. Say pricing is on DealerMarkets and point to the product's **View details**.
- **Enrollment and checkout happen on DealerMarkets.** The connector can't enroll anyone, add to a cart or change anything.
- **Access level.** When a result has a `note` saying only public facts are included, tell the user they're seeing public information only. Suggest signing up for a DealerMarkets account, or, for a dealer whose dealership is pending verification, that verification unlocks dealer-only facts.
- **Don't go beyond the facts.** Don't state anything about a product that a returned fact doesn't support, and don't fill gaps from general knowledge of the provider.

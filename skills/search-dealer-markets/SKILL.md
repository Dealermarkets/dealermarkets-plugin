---
name: search-dealer-markets
description: Find and compare F&I products (GAP, vehicle service contracts, tire & wheel, theft, key replacement, appearance protection and more) on the DealerMarkets marketplace, and answer questions about their terms from the products' documents. Use whenever a dealer asks which products exist, which fit a lender, vehicle, state or situation, or what a product's terms are (cancellation, waiting periods, exclusions, transfer, claims).
---

# Searching DealerMarkets

DealerMarkets is a marketplace of F&I products for auto dealers. The DealerMarkets connector has three tools:

- `search_products`: finds products. With `topics` and/or `keywords` it also returns the matching facts from each product's documents.
- `get_product_facts`: every fact for one product, grouped by topic, with the topics its documents say nothing about (`notStated`).
- `show_products`: shows the products you choose to the dealer as a table card, with columns you pick. The search tools show nothing by themselves.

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
| `territory` | where coverage applies, where repairs can be made, where the vehicle must be registered (US only, Canada, Mexico) |
| `options` | add-ons, surcharges, options |
| `other` | anything else |

Keywords: a fact matches if it contains any keyword (case-insensitive, matches inside words; keywords of 3 characters or fewer, like "EV" or "GAP", match whole words only). So:
- Add abbreviations, synonyms and the plain word: `["Ford", "FMCC"]` (plain "Ford" also finds facts that only say "Ford"), `["rideshare", "ride share", "Uber", "Lyft"]`, `["salvage", "rebuilt", "branded title"]`, `["electric vehicle", "hybrid", "plug-in", "PHEV"]`, `["rental", "alternate transportation", "transportation expense", "loaner"]`.
- For where a product can be used or sold ("can I sell it in Canada?"), use topic `territory` with no keywords: US-only clauses rarely name the other country, and "Canad" also matches "non-Canadian spec" vehicle exclusions.
- Use word stems for variants: `"Canad"` finds Canada and Canadian, `"transfer"` finds transferable.
- Longer keywords still match inside other words: "rent" matches "current", "electric" matches "electrical". Prefer the specific form ("rental", "electric vehicle").
- Keep keywords specific. A generic word like "fee" or "coverage" either adds nothing (topics already do that) or misses facts worded differently. For "which products charge a cancellation fee", use topic `cancellation` with `["fee", "charge", "penalty"]`, and read the facts.
- When a question is about a broad topic (e.g. "which products have a waiting period?"), use the topic alone, no keywords.

Filters: when the dealer names a product type, Brand or state, pass `productType`, `provider` or `state` as well. Use the marketplace's product type names: "VSC" (not "Vehicle Service Contract"), "GAP", "Tire & Wheel", "Key Replacement", "Windshield" and so on. An unknown name returns the list of available ones; retry with the right one. In a fact search with `productType` and keywords, products of other types that also have matching facts come back separately in `otherProductTypeMatches`, one fact each (e.g. road-hazard bundles that include tire & wheel cover). Mention the ones that answer the question as "also covered by", and search without `productType` if you need all their facts.

With keywords, topics rank rather than hide: a product whose keyword matches sit under another topic is still returned (`otherTopicsNote` says how many). Check those facts answer the question. If a search finds nothing, try other keywords before concluding the documents don't mention it.

Search with neither topics nor keywords only when the dealer is browsing ("show me GAP products", "what theft products are there?"). That returns products without facts.

## 2. Get enough results

- A fact search returns up to 50 products on one page (a browse 12). When the page has 150 matching facts or fewer (narrow topics such as `territory`, `waiting_period` or `transfer`), every matching fact comes back; otherwise 3 facts each for the first 25 products, 1 after. `total` says how many matched. When `nextCursor` is set, `notShown` lists the products left out: fetch them with `cursor` before answering a "which products…" question.
- When facts are capped, each product comes with its most relevant ones; `moreFacts` says how many more matched. For comparisons across products, raise `factsPerProduct` (e.g. 5–10) instead of calling `get_product_facts` for each. Call `get_product_facts` (with the same topics) when the dealer is asking about one product, when you're comparing a few products closely, or when the 3 facts don't answer the question.
- `notStated` means the product's documents don't mention that topic. It does not mean "no". Say "the documents don't say".
- A product missing from fact results has no matching fact. It may still offer the thing: its documents may just not say so. Never present absence as a "no".

## 3. Show the products

After searching, call `show_products` once with the products that answer the question, best match first. It draws a table: provider logo, product name (linking to **View details** on DealerMarkets), provider, and the columns you choose.

- **Columns:** 1 or 2 details that answer the question, named for it: "Cancellation fee" and "Refund" for a cancellation question, "Lenders" for a lender question, "Waiting period" for a waiting-period question. For a plain browse, use the product type and one detail that tells the products apart.
- **Cells:** a short summary of that product's own facts, a few words, e.g. "$50, waived after 60 days". Write "Not stated" when its facts don't say. Never put a price in a cell.
- **Rows:** every product you name in your answer, up to 50. The card shows the first 5 and **See all** opens the rest, so put the best matches first. Pass `total` when more products matched than you list.
- Use only product ids the tools returned. Products that aren't on the marketplace are skipped and listed in `missing`.

## 4. Answer

- The table shows a short summary per product. Put the facts, plans and sources in your answer, and name **every** matching product: never "see the table" or "and others".
- Give each product its own figures (fee, limit, days, amount) from its own facts. Don't generalise one product's rule to others, even from the same Brand.
- Before answering, check every returned product is either in your answer or ruled out by name ("X's facts are about transfer fees, not cancellation").
- Lead with the direct answer, then one short entry per product: the product name, the relevant facts in plain words, and the source for each fact, e.g. "(Product brochure, p.2)". When a fact has `sourceUrl`, make the source a link to it. With many products, group them by answer (e.g. "$50 fee: A, B, C (sources)"), still naming each one.
- Say which plans a fact applies to. `plans` lists them, `"all"` means every plan, and a fact without `plans` comes from a document that doesn't say: don't present it as true of every plan. For "what does plan X include?", call `get_product_facts` and use the facts tagged with that plan or `"all"`.
- A fact can carry a topic without answering the question (e.g. "coverage starts on the purchase date" under waiting period). Say what it does and doesn't tell the dealer.
- If documents disagree (e.g. two different benefit limits), say so and give both, each with its source.
- Don't state anything a fact doesn't support.
- Keep it scannable: a short list, grouped by answer. The `show_products` table already gives the side-by-side view, so don't repeat it as a second table.

## 5. Guardrails

- **Pricing:** the tools never return prices and you never estimate, compare or quote one, including "cheapest" or "best value". Say pricing is on DealerMarkets and point to the product's **View details**. Show the product (or the products of that type) with `show_products` so its link appears beside your answer, and offer to compare on terms instead.
- **Signed out:** when results say the dealer is signed out (or at guest level), tell them once that they're seeing public information only, and that signing in as a verified dealer shows the dealer-only terms from contracts and program guides. If a guest search finds nothing, say that public documents don't mention it, not that no product does it.
- **Dealer-only facts** are marked `dealerOnly`. You can share them with the signed-in dealer; they have no link.
- **Enrollment and checkout** happen on DealerMarkets, not in the chat. Show the product with `show_products` and point to **View details**.
- Stay on F&I products. Don't use the connector for unrelated questions.

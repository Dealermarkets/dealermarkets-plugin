---
name: compare-products
description: Compare F&I products from the DealerMarkets marketplace side by side on one or more terms, such as cancellation, waiting periods, eligibility or claims across GAP products or vehicle service contracts. Use when the user asks to compare products, asks which product is best on a term, or wants a table of products, using the DealerMarkets connector's search_products, get_product_facts and show_products tools.
---

# Compare DealerMarkets products

Use this with the search-dealer-markets skill, which explains the tools, topics and keywords.

## Gather enough to compare

1. Search with the filters that define the set (usually `productType`, plus `state` or `industryVertical` if the user gave them) and the topics being compared.
2. Ask for enough facts per product: set `factsPerProduct` to 10 or more, and `limit` high enough to cover the set (up to 50).
3. If a product shows `moreFacts` and the facts shown don't settle the terms being compared, call `get_product_facts` for it with the same topics.
4. If the set is large, say how many products matched and compare the most relevant ones, or ask the user to narrow it. `total` counts only products with matching facts; products of the type without any are "Not stated", not missing.

## Answer in a compact table

- Call `show_products` with the compared products and the one or two terms that matter most as its columns (short cells, "Not stated" when the documents don't say). It gives the dealer a card with each product's link to **View details**.
- When more than two terms are compared, or sources need citing, also write a markdown table in your answer, as below.
- One row per product, one column per term compared. Keep each cell to a short phrase, with its source (document and page).
- When a term differs by plan, name the plan in the cell ("Gold: 30 days; Platinum: none").
- Write **Not stated** when the product's documents don't mention the term. Never read that as "no".
- When two documents for the same product disagree, show both in the cell, each with its source.
- Mark dealer-only facts.
- Under the table, give two or three lines on what stands out.

## Recommending a product

When the user asks which product is best, or which fits them, recommend based on what they've told you they need (their vehicles, lenders, states, dealer type, the terms they care about), and name the facts that support it: "For rideshare vehicles, only X covers them (brochure, p.2)." If they haven't said what matters to them, ask, or show how the products differ on the main terms. Never call a product best overall, and never recommend on something no fact supports.

## Guardrails

- No prices, rates or fees from pricing, and no estimates: comparisons are on terms only. Point to each product's **View details** for pricing.

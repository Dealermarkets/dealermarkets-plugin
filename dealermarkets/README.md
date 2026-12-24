# DealerMarkets plugin

Search the [DealerMarkets](https://www.dealermarkets.com) marketplace of F&I products for auto dealers from Claude or ChatGPT, and get answers on the products that fit your dealership.

DealerMarkets is a marketplace where auto dealers find F&I products from providers, such as vehicle service contracts, GAP, tire and wheel, theft protection, key replacement and appearance protection. With this plugin you can:

- search the catalog by product type, provider, state or dealer type (new car, independent, RV, powersports, marine and others);
- ask about products, such as what's covered, which vehicles are eligible, how claims work or whether coverage transfers to a new owner, and get answers taken from each product's documents, with the source document and page;
- compare products on the same question, in a table;
- open a product's page on DealerMarkets for the full details.

It's for dealership F&I managers, dealer principals and anyone choosing which products a dealership offers.

## What's in the plugin

- **The DealerMarkets connector** (`https://mcp.dealermarkets.com/mcp`), a remote MCP server run by DealerMarkets. Its read-only tools search products (`search_products`, `get_product_facts`, `show_products`) and price them for verified dealers (`get_pricing_options`, `get_class_chart`, `price_vehicle`).
- **Three skills** that tell the AI how to search, compare, price and answer:
  - `search-dealer-markets`: turning a question into a search, citing sources, and the guardrails (prices only from the pricing tools, public information for guests).
  - `compare-products`: side-by-side comparisons in a compact table.
  - `price-vehicles`: dealer cost from the pricing tools (collect the vehicle, pick the class row, show both prices when a detail is missing, cite pages, don't lead with price).

The plugin contains no code that runs on your machine.

## How to use it

1. Add the plugin from Claude's directory (**Customize › Plugins**) or ChatGPT's plugin directory.
2. When you connect, sign in with your DealerMarkets email and password, or choose **Continue as guest**.
3. Ask a question, for example:
   - Find vehicle service contracts sold in Texas.
   - What GAP products can a new car dealership offer?
   - Which GAP products work with Ford Motor Credit?
   - Compare cancellation terms across GAP products.

Each answer shows product cards. **View details** opens the product's page on DealerMarkets. Enrollment and checkout happen on DealerMarkets.

## What it can and can't see

- **Guests**, and signed-in users whose dealership isn't verified yet, see public information only: product details and facts from each product's public documents, such as its brochure.
- **Verified dealers** also see facts from dealer-only documents, marked as dealer-only.
- **Pricing** for verified dealers only, from the pricing tools, and only when the dealer asks. Otherwise the AI points you to DealerMarkets for prices.
- Products sold in the United States only.

Facts are extracted from provider documents by AI. Check anything important against the cited document.

## What data it sends

- Your questions are turned into searches (product filters, topics and keywords) and sent to the DealerMarkets connector at `mcp.dealermarkets.com`. Nothing is sent anywhere else.
- If you sign in, the connector uses your DealerMarkets session to read the marketplace as you. It never stores your password.
- The connector only reads the marketplace. It can't enroll, buy or change anything.
- Privacy policy: [mcp.dealermarkets.com/privacy](https://mcp.dealermarkets.com/privacy). Terms of use: [mcp.dealermarkets.com/terms](https://mcp.dealermarkets.com/terms).

## Support

Setup help and contact details: [app.dealermarkets.com/support](https://app.dealermarkets.com/support). Email: operations@dealermarkets.com.

## Licence

Proprietary. Copyright DealerMarkets, LLC, all rights reserved; see [LICENSE](LICENSE). You may use the plugin only to access DealerMarkets' services.

# DealerMarkets plugin

Search the [DealerMarkets](https://www.dealermarkets.com) marketplace of F&I products for auto dealers from Claude or ChatGPT, and get answers on the products that fit your dealership.

DealerMarkets is a marketplace where auto dealers find F&I products from providers, such as vehicle service contracts, GAP, tire and wheel, theft protection, key replacement and appearance protection. With this plugin you can:

- search the catalog by product type, provider, state or dealer type (new car, independent, RV, powersports, marine and others);
- ask about products, such as what's covered, which vehicles are eligible, how claims work or whether coverage transfers to a new owner, and get answers taken from each product's documents, with the source document and page;
- compare products on the same question, in a table;
- open a product's page on DealerMarkets for the full details.

It's for dealership F&I managers, dealer principals and anyone choosing which products a dealership offers.

## What's in the plugin

- **The DealerMarkets connector** (`https://mcp.dealermarkets.com/mcp`), a remote MCP server run by DealerMarkets. It has two read-only tools: `search_products` and `get_product_facts`.
- **Two skills** that tell the AI how to search and answer:
  - `price-vehicles`: pricing vehicles from digital rate cards (collect the vehicle, pick the class row, show both prices when a detail is missing, cite pages, don't lead with price).
  - `search-dealer-markets`: turning a question into a search, citing sources, and the guardrails (no prices, public information for guests).
  - `compare-products`: side-by-side comparisons in a compact table.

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
- **Pricing** only from the pricing tools (products with a digital rate card, verified dealers who can open the pricing guide), and only when the dealer asks. Otherwise the AI points you to DealerMarkets for prices.
- Products sold in the United States only.

Facts are extracted from provider documents by AI. Check anything important against the cited document.

## What data it sends

- Your questions are turned into searches (product filters, topics and keywords) and sent to the DealerMarkets connector at `mcp.dealermarkets.com`. Nothing is sent anywhere else.
- If you sign in, the connector uses your DealerMarkets session to read the marketplace as you. It never stores your password.
- The connector only reads the marketplace. It can't enroll, buy or change anything.
- Privacy policy and terms: [dealermarkets.com/terms](https://www.dealermarkets.com/terms).

## Support

Contact DealerMarkets through [dealermarkets.com](https://www.dealermarkets.com).

## For maintainers

| Path | What it is |
| --- | --- |
| `.claude-plugin/plugin.json` | Claude plugin manifest. `name` is permanent once listed |
| `.mcp.json` | The connector, for Claude |
| `skills/` | The two skills, shared by Claude and ChatGPT |
| `chatgpt/plugin.json`, `chatgpt/mcp.json` | ChatGPT (Agent Plugins) manifest and connector |
| `scripts/package-chatgpt.sh` | Builds the ChatGPT upload ZIP into `dist/` |

- Check the Claude plugin: `claude plugin validate . --profile directory`
- Build the ChatGPT package: `scripts/package-chatgpt.sh`, then upload `dist/dealermarkets-<version>.zip` in OpenAI's Plugins dashboard
- Releases: raise `version` in both manifests. Claude's directory picks up a push to the tracked branch; ChatGPT needs the new ZIP uploaded. New or changed tools ship with a connector deploy and need no plugin release
- This repo is the source of truth for the skills. Edit them here, not in the MCP server's repo

## Licence

Proprietary. Copyright DealerMarkets, LLC, all rights reserved; see [LICENSE](LICENSE). You may use the plugin only to access DealerMarkets' services.

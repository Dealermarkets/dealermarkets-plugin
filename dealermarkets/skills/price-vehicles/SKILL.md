---
name: price-vehicles
description: Price DealerMarkets products with the pricing tools - vehicle service contracts and other products priced per vehicle from a provider's pricing guide, and GAP and other products priced by term from their plans. Use when a dealer asks what a product costs (for a vehicle or by term), compares the cost of products or providers, or asks whether a vehicle is eligible for a product or which class it's in.
---

# Pricing vehicles on DealerMarkets

Products are priced one of two ways, and `get_pricing_options` says which:

- `rate_card`: the product has a **digital rate card** (the provider's pricing guide as data) and is priced per vehicle by class: service contracts and the like.
- `plan_prices`: priced by term from its plans' pricing options, as on the product's DealerMarkets page, no vehicle needed: GAP and the like.

The pricing tools are the only source of prices. Never estimate, round, or work a price out yourself, and never quote one from memory or a document.

- `search_products` (without topics) finds the product ids: by name (`query`), `provider` or `productType`.
- `get_pricing_options(products)`: **start here for any price**, with the ids. Says how each product is priced, or why it has no price. For `rate_card` products, each guide's programs (new, used, wrap...) with their age and mileage limits, its coverages, terms and deductibles, and its surcharges by label (no prices); for `plan_prices` products, each plan's dealer cost per term band.
- `get_class_chart(products, make)`: the guide's class chart rows for that make, plus rows for all makes, the class notes, exclusions and surcharge lines that name particular vehicles.
- `price_vehicle(quotes)`: dealer cost, computed from the printed rates, with the guide page of every amount.

Up to 5 vehicles and 10 `rate_card` products per question (up to 30 `plan_prices` products). If the dealer asks for more, say so and ask which to price first. A product that isn't on the list, or a dealer who can't see its prices (guests, unverified dealers, reps), gets no price: say why, in the tool's words, and point to the product's **View details** on DealerMarkets. A product that is `no_price_available` has no price to show: point the dealer to **Request pricing** on its product page.

## Don't lead with price

Only price when the dealer asks for a price or a cost comparison. When they ask which product fits, answer on coverage and terms (the search skill), and offer pricing as a next step rather than ranking by cost.

## Products priced by term (`plan_prices`)

Call `get_pricing_options` with their ids. To compare a product type ("compare GAP prices"), search that `productType` with `limit: 50` and pass **every** product it returns, not a sample. It returns each plan's dealer cost per term band: the direct rate, and the reinsured rate plus admin fee where the provider shows them. Show them as a table, a row per product and plan and a column per term band, labelling each figure (Direct, Reinsured + admin fee). Some products are priced per unit (New, Used, New & Used) with no term: show those as a column per unit. Say when providers' bands differ (a 0–60 price covers both 0–48 and 49–60), and in one sentence which products have no prices and why. Don't say which is lowest, cheapest or best priced unless the dealer asked. The steps below are for `rate_card` products.

## 1. Collect the vehicle

For each vehicle: **year, make, model and trim, new or used, and the odometer for a used vehicle**. Ask for what's missing before pricing; a new vehicle with no odometer given is 0 miles.

Then find the products. If you don't already have their ids, call `search_products` without topics, by name (`query`: "Gold Plus" finds "Vehicle Service Contract - Gold Plus"), `provider` or `productType`, one call for all of them where you can. Call `get_pricing_options` with the ids to see which coverage, term and deductible to price. If the dealer didn't name a coverage level, ask which (name the guide's levels), or price one and say which. If they didn't name a term or deductible, leave it out of `price_vehicle`: it prices the product type's standard term and deductible (`defaultTerms` in `get_pricing_options`) and lists them in `defaultsUsed`. Say which you used and offer to change them. If `defaultTerms` says the product type has no standard term, ask the dealer which term before pricing.

## 2. Pick the class chart row

Call `get_class_chart` with the make and every product you're pricing (one call per make), then choose the row that describes the vehicle:

- A row naming the model (and condition, e.g. "4X4 Equipped", "Hybrid", "Diesel") beats "ALL OTHERS", which beats an "ALL" row.
- Read the row's `program`: some charts differ between new and used.
- Read the class notes and exclusions: a note can move a class ("new vehicles: one class lower"), and an excluded vehicle can't be priced. Apply a note only where it's printed for this make; if it's unclear whether it applies, price both classes.
- **Check every exclusion against the vehicle before pricing**, including ones the dealer would have to look up: weight ("trucks with GVW over 14,000 pounds" excludes an F-450, F-550, Ram 4500/5500 or Silverado 4500HD and up, whatever the trim), body (incomplete chassis, cutaways), use (commercial, rideshare), engine ("multiple turbos"). If the vehicle is clearly excluded, say it isn't eligible, with the page, and don't price it. If it might be (a GVWR near the limit), ask, or give the price only as "if under the limit".
- When two rows could fit (the trim isn't on the chart, "F150" and "F150 4X4 Equipped" and the dealer didn't say 4x4, a plug-in hybrid against a "Hybrid Models" row), **ask**, or pass both rows in `classRows` and show both prices. Don't pick one silently.
- No row for the make or model: the vehicle isn't listed. Say so; it isn't eligible on that guide.
- Always tell the dealer which row you used: "Class 3 (Ford Escape, p.4)".

## 3. Price

Call `price_vehicle` with one quote per vehicle × product × coverage/term. Surcharges are one list, `surcharges`: labels exactly as `get_pricing_options` lists them. Add only:

- What the dealer said the vehicle has, including what their words make certain: AWD/4WD/4x4/4MATIC/xDrive/quattro = the 4WD surcharge; EcoBoost, turbo, 1.5T/2.0T = turbo; Power Stroke, Duramax, Cummins, TDI, diesel = diesel; hybrid = hybrid; commercial use, a snowplow, a lift kit when they say so.
- What the trim always has (Bronco Sport and Mustang EcoBoost engines are turbos, Ridgeline is AWD).
- A `namedVehicleSurcharges` label from `get_class_chart` that names the vehicle.
- Add-ons the dealer asked for (a disappearing deductible, wear and tear...).

Don't add what the dealer didn't say: the tool prices without it, and each reading's `otherSurcharges` lists the vehicle surcharges printed for that class and term, with amounts. Name the ones that could apply to this vehicle ("more if it has the turbo"), not ones that can't (diesel on a gas-only model). Mileage and deductible lines are added by the tool from the odometer and deductible.

Pass the class as the guide's rate tables print it: a chart that prints letter + digit classes ("F2") on a guide whose rates use the digit is class 2. Pass the chart row's `makeGroup` whenever it has one (guides with a rate table per make, such as wrap and certified guides), never the make: the tool refuses a class without it on those guides.

## 4. Answer

The connector shows no price card, so you write the answer.

- One quote: give its `answer` line as written. It has the **dealer cost**, the base rate and each surcharge with its page, the class row, the standard terms used and the guide's warnings. Don't restate the same figures again below it.
- Several vehicles or products: a compact table, one row per vehicle, one column per product, then the details and pages below it. Don't rank products by price unless the dealer asked which is cheapest.
- `status` `range` (several class rows): show the low–high range and which row each is. `ambiguous`: say what the guide doesn't settle and ask. `priced_if_eligible` / `depends_on_age_rule`: the guide doesn't say when the model year changes; give the price and say eligibility depends on it. Mention the model year rule only then, not on every eligible vehicle. A note that the guide prints no deductible: label the price "no deductible printed", not with the deductible the dealer asked for. `ineligible`: give the reason and page. `not_offered`: the guide prints no price for that combination; say which.
- `cardWarnings` (e.g. regional rates, a pending effective date): say it with every price from that guide.
- `newVehicleCoverage`: a used vehicle still within the guide's new-vehicle program limits comes back with a second quote on new-vehicle coverage. Give the dealer both, and say it qualifies.
- After the price, the `otherSurcharges` that could apply, with amounts, so the dealer knows what would change it.
- Prices are what the guide prints for that vehicle on the stated date; enrollment and contracts are on DealerMarkets.

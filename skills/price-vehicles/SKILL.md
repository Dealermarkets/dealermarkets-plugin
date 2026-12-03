---
name: price-vehicles
description: Price vehicle service contracts (and other products priced from a provider's pricing guide) for a dealer's vehicles with the DealerMarkets pricing tools. Use when a dealer asks what a product costs for a vehicle, compares the cost of products or providers for one or more vehicles, or asks whether a vehicle is eligible for a product or which class it's in.
---

# Pricing vehicles on DealerMarkets

Some products have a **digital rate card**: the provider's pricing guide as data. Three tools price from it, and they're the only source of prices. Never estimate, round, or work a price out yourself, and never quote one from memory or a document.

- `get_pricing_options()` with no products: every product that has a card (id, name, provider). With `products`: each guide's programs (new, used, wrap...) with their age and mileage limits, and its coverages, terms and deductibles. No prices.
- `get_class_chart(products, make)`: the guide's class chart rows for that make, plus rows for all makes, the class notes, exclusions and surcharge lines that name particular vehicles.
- `price_vehicle(quotes)`: dealer cost, computed from the printed rates, with the guide page of every amount.

Up to 5 vehicles and 10 products per question. If the dealer asks for more, say so and ask which to price first. A product without a card, or a dealer who can't open its pricing guide (guests, unverified dealers, reps), gets no price: say why, in the tool's words, and point to the product's **View details** on DealerMarkets.

## Don't lead with price

Providers don't want the marketplace to become a race to the bottom. Only price when the dealer asks for a price or a cost comparison. When they ask which product fits, answer on coverage and terms (the search skill), and offer pricing as a next step rather than ranking by cost.

## 1. Collect the vehicle

For each vehicle: **year, make, model and trim, new or used, and the odometer for a used vehicle**. Ask for what's missing before pricing; a new vehicle with no odometer given is 0 miles.

Then find the products: call `get_pricing_options` with no products once; it lists every product you can price, with its id. Match the dealer's names to it ("Ultra+" is "Vehicle Service Contract - Ultra+"). Don't look products up one by one with `search_products`: its results are large. A product that isn't on the list has no price in the chat. Call `get_pricing_options` with the ids to see which coverage, term and deductible to price. If the dealer didn't name a coverage level, ask which (name the guide's levels), or price one and say which. If they didn't name a term or deductible, leave it out of `price_vehicle`: it prices the product type's standard term and deductible (`defaultTerms` in `get_pricing_options`) and lists them in `defaultsUsed`. Say which you used and offer to change them.

## 2. Pick the class chart row

Call `get_class_chart` with the make and every product you're pricing (one call per make), then choose the row that describes the vehicle:

- A row naming the model (and condition, e.g. "4X4 Equipped", "Hybrid", "Diesel") beats "ALL OTHERS", which beats an "ALL" row.
- Read the row's `program`: some charts differ between new and used.
- Read the class notes and exclusions: a note can move a class ("NEW VEH - 1 CLASS REDUCTION"), and an excluded vehicle can't be priced. Apply a note only where it's printed for this make; if it's unclear whether it applies, price both classes.
- **Check every exclusion against the vehicle before pricing**, including ones the dealer would have to look up: weight ("trucks with GVW over 14,000 pounds" excludes an F-450, F-550, Ram 4500/5500 or Silverado 4500HD and up, whatever the trim), body (incomplete chassis, cutaways), use (commercial, rideshare), engine ("multiple turbos"). If the vehicle is clearly excluded, say it isn't eligible, with the page, and don't price it. If it might be (a GVWR near the limit), ask, or give the price only as "if under the limit".
- When two rows could fit (the trim isn't on the chart, "F150" and "F150 4X4 Equipped" and the dealer didn't say 4x4, a plug-in hybrid against a "Hybrid Models" row), **ask**, or pass both rows in `classRows` and show both prices. Don't pick one silently.
- No row for the make or model: the vehicle isn't listed. Say so; it isn't eligible on that guide.
- Always tell the dealer which row you used: "Class 3 (Ford Escape, p.4)".

## 3. Price

Call `price_vehicle` with one quote per vehicle × product × coverage/term. Pass the surcharge codes you know (`codes`: 4wd for 4WD/AWD/4x4, turbo, diesel, hybrid, 1ton...). When a price depends on something the dealer hasn't said, such as 4WD on a trim sold both ways, the engine (turbo, diesel) or commercial use, **ask**, or pass it in `maybeCodes` so both prices come back. Pass `makeGroup` only when the chart row shows one (wrap guides), never the make. Pass `named` when a namedVehicleSurcharges label names the vehicle (e.g. "Cadillac Northstar").

## 4. Answer

- Give each price as **dealer cost** with its page: base rate (p.N) plus each surcharge (label, amount, p.N) = total.
- `status` `range` (several readings): show the low–high range and what each depends on ("$1,673 if AWD, $1,573 if FWD"). `priced_if_eligible` / `depends_on_age_rule`: the guide doesn't say when the model year changes; give the price and say eligibility depends on it. Mention the model year rule only then, not on every eligible vehicle. A note that the guide prints no deductible: label the price "no deductible printed", not with the deductible the dealer asked for. `ineligible`: give the reason and page. `not_offered`: the guide prints no price for that combination; say which.
- `cardWarnings` (SAMPLE, Effective Date: Pending, WEST RATES): say it with every price from that guide; these aren't final dealer rates.
- For several vehicles or products, a compact table: one row per vehicle, one column per product, then the details and pages below it. Don't rank products by price unless the dealer asked which is cheapest.
- Prices are what the guide prints for that vehicle on the stated date; enrollment and contracts are on DealerMarkets.

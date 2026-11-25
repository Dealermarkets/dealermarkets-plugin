---
name: price-vehicles
description: Price vehicle service contracts (and other products priced from a provider's pricing guide) for a dealer's vehicles with the DealerMarkets pricing tools. Use when a dealer asks what a product costs for a vehicle, compares the cost of products or providers for one or more vehicles, or asks whether a vehicle is eligible for a product or which class it's in.
---

# Pricing vehicles on DealerMarkets

Some products have a **digital rate card**: the provider's pricing guide as data. Three tools price from it, and they're the only source of prices. Never estimate, round, or work a price out yourself, and never quote one from memory or a document.

- `get_pricing_options(products)`: each guide's programs (new, used, wrap...) with their age and mileage limits, and its coverages, terms and deductibles. No prices.
- `get_class_chart(products, make)`: the guide's class chart rows for that make, plus rows for all makes, the class notes, exclusions and surcharge lines that name particular vehicles.
- `price_vehicle(quotes)`: dealer cost, computed from the printed rates, with the guide page of every amount.

Up to 5 vehicles and 10 products per question. If the dealer asks for more, say so and ask which to price first. A product without a card, or a dealer who can't open its pricing guide (guests, unverified dealers, reps), gets no price: say why, in the tool's words, and point to the product's **View details** on DealerMarkets.

## Don't lead with price

Providers don't want the marketplace to become a race to the bottom. Only price when the dealer asks for a price or a cost comparison. When they ask which product fits, answer on coverage and terms (the search skill), and offer pricing as a next step rather than ranking by cost.

## 1. Collect the vehicle

For each vehicle: **year, make, model and trim, new or used, and the odometer for a used vehicle**. Ask for what's missing before pricing; a new vehicle with no odometer given is 0 miles.

Then find the products: the ones the dealer named (search_products to get their ids), or, for "what would it cost on your VSCs", the products of that type. Call `get_pricing_options` to see which coverage, term and deductible to price. If the dealer didn't say, ask, or price one clear default (the coverage and term the dealer usually sells, else the guide's most common, such as 60 months / 100,000 miles with a $100 deductible where printed) and say which you used.

## 2. Pick the class chart row

Call `get_class_chart` with the make, then choose the row that describes the vehicle:

- A row naming the model (and condition, e.g. "4X4 Equipped", "Hybrid", "Diesel") beats "ALL OTHERS", which beats an "ALL" row.
- Read the row's `program`: some charts differ between new and used.
- Read the class notes and exclusions: a note can move a class ("NEW VEH - 1 CLASS REDUCTION"), and an excluded vehicle can't be priced. Apply a note only where it's printed for this make; if it's unclear whether it applies, price both classes.
- When two rows could fit (the trim isn't on the chart, "F150" and "F150 4X4 Equipped" and the dealer didn't say 4x4, a plug-in hybrid against a "Hybrid Models" row), **ask**, or pass both rows in `classRows` and show both prices. Don't pick one silently.
- No row for the make or model: the vehicle isn't listed. Say so; it isn't eligible on that guide.
- Always tell the dealer which row you used: "Class 3 (Ford Escape, p.4)".

## 3. Price

Call `price_vehicle` with one quote per vehicle × product × coverage/term. Pass the surcharge codes you know (`codes`: 4wd for 4WD/AWD/4x4, turbo, diesel, hybrid, 1ton...). When a price depends on something the dealer hasn't said, such as 4WD on a trim sold both ways, the engine (turbo, diesel) or commercial use, **ask**, or pass it in `maybeCodes` so both prices come back. Pass `named` when a namedVehicleSurcharges label names the vehicle (e.g. "Cadillac Northstar").

## 4. Answer

- Give each price as **dealer cost** with its page: base rate (p.N) plus each surcharge (label, amount, p.N) = total.
- `status` `range` (several readings): show the low–high range and what each depends on ("$1,673 if AWD, $1,573 if FWD"). `priced_if_eligible` / `depends_on_age_rule`: the guide doesn't say when the model year changes; give the price and say eligibility depends on it. `ineligible`: give the reason and page. `not_offered`: the guide prints no price for that combination; say which.
- `cardWarnings` (SAMPLE, Effective Date: Pending, WEST RATES): say it with every price from that guide; these aren't final dealer rates.
- For several vehicles or products, a compact table: one row per vehicle, one column per product, then the details and pages below it. Don't rank products by price unless the dealer asked which is cheapest.
- Prices are what the guide prints for that vehicle on the stated date; enrollment and contracts are on DealerMarkets.

# What the backend publishes, and what it does not

Three planned features depended on data the API did not carry. Since then the
backend has picked up two of them and corrected the premise of both. This is
the current state, so nobody plans against the old one.

## Where each commit is

Measured on 18 August 2026 against production, and read from
`GolandProjects/powerbill_notifier`.

| backend commit | what it does | deployed |
|---|---|---|
| `2a6ce0c` | renders the tax-inclusive price and takes the rate off the client | **yes** |
| `0780cbb` | answers 404 for an unknown source instead of 500 | no |
| `96d4723` | serves Ceuta and Melilla their own PVPC | no |
| `6738c6c` | publishes what the power was made from | no |

The client half of the tax work is done and verified against production. The
other three are written against committed contracts and cannot be verified
until those commits ship.

## 1. Regions: a two-way split, not five

**The original plan was wrong.** It assumed peninsula, Canarias, Baleares,
Ceuta and Melilla were five separately priced regions. They are not, and the
backend measured why: REData's `precios-mercados-tiempo-real` publishes the
peninsular series and nothing else, with `geo_ids` and `geo_limit` accepted and
ignored. That matches what was measured from this side, where `geo_id`, `geo`,
`region` and `zone` all returned peninsula prices identical to a nonsense
parameter.

The publisher makes a two-way territorial split:

    PCB   Peninsula, Canarias and Baleares   ->  ree_pvpc, already stored
    CYM   Ceuta y Melilla                    ->  ree_pvpc_cym, new

The rows come from ESIOS archive 70 rather than REData. Four of the
twenty-four hours of 2026-08-17 differed from the peninsular price, by up to
70 EUR/MWh, which is enough to move which hour is cheapest.

Seeding `ree_pvpc_canarias` and `ree_pvpc_baleares` was considered and
rejected for exactly the reason a picker was rejected here: codes returning
numbers identical to `ree_pvpc` would be a choice that changes nothing.

**So the client feature is a two-way choice, not a five-way one.** It is a
source choice, which the client already carries end to end.

## 2. Generation mix: a day, not an hour

**The original plan was wrong here too.** It assumed Best hours could gain a
second axis and name the greenest hour. It cannot. REData publishes these
series at daily granularity only, and the backend measured every hourly
request answering 400, on recent and year-old dates, with and without the
geographic parameters that do make the demand series hourly.

`GET /api/generation?date=` returns one day: `renewable_share` as a fraction
with a rendered label, `co2_grams_per_kwh` likewise, and the MWh and tonne
figures both are derived from so the arithmetic can be checked rather than
trusted. `meta.resolution` is always `daily`.

The Go doc comment says it plainly, and the client must honour it: nothing in
this response can rank the hours of a day against each other, and a client
that treated it as if it could would be inventing an answer the publisher does
not have.

**So the client feature is "what kind of day is this", not "which hour is
greenest".**

## 3. Solar surplus: still nothing

No backend work yet. A priced row carries fourteen fields and none is an
export price; every surplus-shaped source code is an error. OMIE spot is not a
stand-in, because the compensation price is its own published series and
putting a different number under the word "exporting" would be inventing data.

The smallest change is the same shape as CYM: publish it as a source.

## The tax rate, which was a gap and is now closed

Every row carries `amount_with_tax` and `amount_with_tax_label`, and `meta`
carries `tax_rate` and `tax_label`. Consumer tax is derived server-side from
the source's `kind`, so a wholesale row sends JSON null rather than a figure:
adding consumer tax to the market price would produce something nobody is
billed.

The client used to multiply by a hard-coded 1.21. It now reads the pair and
falls back to its own arithmetic only for rows cached before the column
existed. Nothing on screen changed the day it landed, because the server
rounds to five decimals and five decimals is what the app prints. What changed
is that the rate lives on the server that knows it.

# What the backend does not publish

Three planned features are not in the app because the data behind them does
not exist on the API. Each is recorded here with the requests that were made
and what came back, so nobody has to measure it a second time, and with the
smallest backend change that would unblock it.

Everything below was measured against production on 18 August 2026.

---

## 1. Regional PVPC

PVPC is not one price. Peninsula, Canarias, Baleares, Ceuta and Melilla are
priced separately, and REData publishes them under different `geo_id` values.
A household in Las Palmas reading this app today is being shown a peninsula
price and told nothing about it.

The picker was planned. It is not shipped, because the backend has no concept
of a region and the app cannot invent one.

| request | rows | first amount |
|---|---|---|
| `/api/powerbills?date=2026-08-18` | 24 | 0.19773 |
| the same with `&geo_id=8742` | 24 | 0.19773 |
| the same with `&geo=canarias` | 24 | 0.19773 |
| the same with `&region=canarias` | 24 | 0.19773 |
| the same with `&zone=canarias` | 24 | 0.19773 |
| the same with `&nonsense=1` | 24 | 0.19773 |

Unknown query parameters are ignored rather than rejected, so a client sending
`geo_id` would get peninsula prices and no indication it had asked for anything
else. `GET /api/sources` lists three series and none of them carries a region.

The API documents itself, which the first pass of this note wrongly said it did
not: `GET /` answers `{"docs":"/swagger/index.html"}` and the spec is at
`/swagger/doc.json`. It lists twenty-two operations and confirms the gap rather
than contradicting it. `GET /api/powerbills` takes `source`, `date`, `start`,
`end`, `currency` and `resolution`, and nothing else.

A region picker on top of this would be a control that changes nothing. The app
has shipped one of those before, in the notification topics that never fired,
and it is the specific kind of thing the 4.2 rejection is about.

### The smallest change that unblocks it

Publish the regions as **sources**, not as a parameter:

    ree_pvpc            PVPC (peninsula)      is_default: true
    ree_pvpc_canarias   PVPC (Canarias)
    ree_pvpc_baleares   PVPC (Baleares)
    ree_pvpc_ceuta      PVPC (Ceuta)
    ree_pvpc_melilla    PVPC (Melilla)

The client already carries a source code end to end. `source=` is honoured
today and genuinely selects a different series, measured:

| request | rows | first amount |
|---|---|---|
| `?source=ree_pvpc` | 24 | 0.19773 |
| `?source=omie_spot` | 96 | 0.19530 |
| `?source=tarifaluzhora_pvpc` | 24 | 0.20070 |

So the day fetch, the drift cache, the stats and the Compare screen would carry
regional series with no client change at all. What the app would still need is
small and honest work: a picker that chooses which source the dashboard reads,
and a stored preference for it.

One thing to fix while doing it: an unknown source is a 500, not a 404.

    ?source=ree_pvpc_canarias  ->  {"error":{"code":"internal_error"}}

A client that asks for a region an older backend has never heard of should get
something it can recognise and fall back from, rather than a server error it
has to treat as an outage.

---

## 2. Solar surplus

A household with panels is paid for what it exports, at a compensation price
published separately from the import price. Showing the two together is the
whole feature: "you are exporting at 0.06 and buying at 0.19, so run the
dishwasher now."

The API carries no export price. A priced row has these fields and no others:

    id, starts_at, ends_at, amount, currency, cheapest, source,
    local_date, local_start_time, local_end_time, hour_label,
    amount_label, amount_with_tax, amount_with_tax_label

No source in the catalogue is a surplus series, and every surplus-shaped code
is a 500 rather than a 404:

    ?source=pvpc_surplus         -> internal_error
    ?source=ree_surplus          -> internal_error
    ?source=excedentes           -> internal_error
    ?source=ree_pvpc_excedentes  -> internal_error

OMIE spot is **not** a stand-in. The compensation price is its own published
series, and putting a different number under the word "exporting" would be
inventing data rather than showing it.

### The smallest change that unblocks it

Same shape as the regions: publish it as a source, e.g. `ree_pvpc_surplus`.
The client already carries a source code end to end. What the app would then
need is a second series fetched alongside the day and shown beside the import
price, which is real but ordinary work.

---

## 3. Generation mix and carbon intensity

"Cheapest and greenest" was going to add a second axis to Best hours: the
share of renewables in each hour, so a window could be chosen on both. REData
publishes the mix; this API does not carry it.

    GET /api/generation   404
    GET /api/mix          404
    GET /api/co2          404
    GET /api/carbon       404
    GET /api/emissions    404
    GET /api/renewable    404

The spec agrees: none of its twenty-two operations returns anything about
generation, and `GET /api/ingest/status` reports three ingested series, all of
them prices.

    ?source=ree_generation  -> internal_error
    ?source=ree_mix         -> internal_error
    ?source=ree_co2         -> internal_error

`GET /api/prices/stats` returns min, max and average with and without tax, and
nothing about how the power was made.

### The smallest change that unblocks it

This one does not fit the source model, because it is not a price. It needs an
endpoint of its own, per hour and per day, something like:

    GET /api/generation?date=2026-08-18
    -> [{ local_date, local_start_time, renewable_share, co2_grams_per_kwh }]

---

## A note on the tax rate, which is not a gap

Every row already carries `amount_with_tax`, and `meta` carries `tax_rate` and
`tax_label`. The app ignores all three and multiplies by a hard-coded `1.21` in
`price_extension.dart`.

That is currently correct and is a latent bug. Spanish electricity VAT has been
moved by decree several times in recent years, and on the day it moves again
every taxed figure in the app is wrong until a new build ships, while the API
would already be right. Worth fixing independently of anything above.

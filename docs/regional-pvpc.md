# Regional PVPC, and why the picker is not in the app

PVPC is not one price. Peninsula, Canarias, Baleares, Ceuta and Melilla are
priced separately, and REData publishes them under different `geo_id` values.
A household in Las Palmas reading this app today is being shown a peninsula
price and told nothing about it.

The picker was planned. It is not shipped, because the backend has no concept
of a region and the app cannot invent one.

## What was measured, on 18 August 2026

Every request below was made against the production API.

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
There is no discovery endpoint: `/api`, `/openapi.json`, `/api/docs`,
`/api/meta` and `/api/health` are all 404.

A region picker on top of this would be a control that changes nothing. The app
has shipped one of those before, in the notification topics that never fired,
and it is the specific kind of thing the 4.2 rejection is about.

## The smallest backend change that unblocks it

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

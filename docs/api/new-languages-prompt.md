# Answer in four more languages, and render the hour range too

The app now ships seventeen languages. Four of them are new, and the server
does not know them yet, so every label it renders for those users comes back
in Spanish. This closes that, and adds the one display field the client still
cannot localize on its own.

## The gap

The client sends the language it is rendering in as `X-Language`, built from
its locale with `toLanguageTag()`. The home screen widget's background refresh
sends the same locale from storage with underscores. The four new tags are:

| Language | Foreground tag | Background tag |
|---|---|---|
| Galician | `gl-ES` | `gl_ES` |
| European Portuguese | `pt-PT` | `pt_PT` |
| Dutch | `nl-NL` | `nl_NL` |
| Simplified Chinese | `zh-CN` | `zh_CN` |

Today none of them resolves, so resolution falls through to Spanish. A Dutch
user sees `0,23052 €/kWh` (right by accident) next to Spanish push copy and
Spanish terms of service (wrong).

The existing thirteen are unchanged: `es`, `en`, `ca` (with `ca-ES-valencia`),
`eu`, `de`, `fr`, `it`, `pl`, `ro`, `ru`, `sv`, `uk`, `ar`.

## What to add

### 1. Resolve the four tags

`gl`, `pt`, `nl` and `zh` as base languages, with the same regional and
underscore fallback the others already get. `pt-BR` should resolve to `pt` as
well. One case needs care: iOS can report Chinese as `zh-Hans-CN`. Treat a
`Hans` script subtag as `zh`, and do not let `zh-Hant` or `zh-TW` fall back to
Simplified, because Traditional readers would rather get the Spanish fallback
than the wrong script. Send `Vary: X-Language` wherever it is sent today.

### 2. Render every existing label in them

Everything the server already localizes, now in these four too:

- `amount_label` and `amount_with_tax_label` on every price row
- the aggregate labels on `/api/prices/stats` and `/api/prices/compare`
- `kind_label` on `/api/sources`
- `renewable_share_label` and `co2_grams_per_kwh_label` on `/api/generation`
- `meta.tax_label`
- push notification copy for every topic in the catalogue
- the legal endpoints (privacy policy and terms of service)
- error `message` text, if it is localized for the others

Numbers follow CLDR for the language, exactly as the existing ones do. For
`0.23052` with the unit:

| Tag | `amount_label` |
|---|---|
| `gl` | `0,23052 €/kWh` |
| `pt` | `0,23052 €/kWh` |
| `nl` | `0,23052 €/kWh` |
| `zh` | `0.23052 €/kWh` |

Keep the number then `€/kWh` order in all four, as the other languages do. The
client fences that run as one left-to-right unit and expects that shape.

The legal text needs real translations reviewed by someone who reads the
language, not machine output shipped unread. If any of the four cannot be
reviewed in time, leave that language falling back to Spanish for the legal
endpoints only and say which, rather than shipping an unchecked contract.

### 3. A localized hour range: `period_label`

Each price row carries `hour_label`, the publisher's own text (`12-13h`, or
`00:00-00:15` on the 15 minute wholesale series). The client prints it as is
everywhere, in every language. It is the one time on screen that no longer
matches the rest. The client now writes every other time in the reader's
convention (`2:00 PM` in English, `14:00` in Spanish), and it should not build
ranges itself from `local_start_time` and `local_end_time`. That would put the
range format into the app and drift from the server again.

Add `period_label`, beside `hour_label`, rendered for `X-Language`:

| Tag | Hourly row | 15 minute row |
|---|---|---|
| `es` | `12-13h` | `00:00-00:15` |
| `en` | `12-1 PM` | `12:00-12:15 AM` |
| `de` | `12-13 Uhr` | `00:00-00:15` |
| `fr` | `12h-13h` | `00:00-00:15` |
| `zh` | `12-13时` | `00:00-00:15` |

Keep it as short as the language allows. It sits in a small tile and in every
row of the hourly list. The wall clock is the publication zone's (Madrid),
exactly as `local_start_time` is. Never convert it to the caller's zone.

**Leave `hour_label` exactly as it is.** Cached rows and the home screen
widget read it, and it keeps meaning "what the publisher printed". The client
will prefer `period_label` when present and fall back to `hour_label`.

## One thing to leave alone

Do not put directional marks in any label. No left-to-right marks, isolates
or overrides. The client owns the bidi, as agreed for the tax labels.

## Tests worth having

1. Each of `gl-ES`, `gl_ES`, `pt-PT`, `pt-BR`, `nl-NL`, `zh-CN`, `zh_CN` and
   `zh-Hans-CN` resolves to its language, and `zh-TW` does not resolve to `zh`.
2. `amount` and `amount_with_tax` are byte-identical across all seventeen
   languages. Only the labels change.
3. `period_label` for a Madrid 12:00 to 13:00 row is the same whatever zone
   the server runs in.
4. `period_label` is `""` when the row has no start or end, never `"-"`.
5. No label in any of the seventeen languages contains a Unicode directional
   formatting character.
6. A push topic or legal document missing in one of the four falls back to
   Spanish and is reported, not served empty.

## Do not

- Change `hour_label`, `local_start_time` or `local_end_time`.
- Localize any canonical field (`amount`, `amount_with_tax`, `tax_rate`,
  `renewable_share`, `co2_grams_per_kwh`).
- Map `zh-TW` or `zh-Hant` to Simplified Chinese.

## Related

Unchanged by this: the request signing, `X-Device-Token`, the `lang` query
parameter's precedence over the header, and the Spanish default when nothing
resolves.

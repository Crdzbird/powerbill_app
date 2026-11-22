# Polish the localized labels: hour ranges, midnight, spaces and Arabic

The new languages landed and were tested against a local build. Resolution,
translations, legal documents, canonical values and the absence of directional
marks are all correct. The client now reads `period_label` and shows it
whenever the row was fetched in the language on screen.

Seventeen languages ship, across thirty-seven tag files: `ar`, `ca`, `de`,
`en`, `es`, `eu`, `fr`, `gl`, `it`, `nl`, `pl`, `pt`, `ro`, `ru`, `sv`, `uk`,
`zh`. Every table below covers all seventeen.

What is left is four details in how the labels are written. None needs a new
field. All are changes to text the server already renders.

## Which side is the authority

Every rule here exists so the phone, the watch and the widget show the same
string for the same number. Where the client and a CLDR release disagree, the
client wins, because a user comparing two screens sees the disagreement and
never sees the standard.

The tables below were measured against the client, by formatting the same
value through the app's own `intl` in every shipped language and dumping the
code points. They are not quoted from a CLDR table. If a future `intl` upgrade
moves one of them, this document is wrong and the client is right.

## 1. Keep the hour suffix where the language writes one

`period_label` follows CLDR, which drops the suffix that Spanish and French
readers expect on an hour range:

| Tag | Today | Wanted |
|---|---|---|
| `es` 24-hour form | `12-13` | `12-13h` |
| `ca`, `ca-ES-valencia` | `12-13` | `12-13h` |
| `gl` | `12-13` | `12-13h` |
| `eu` | `12-13` | `12-13h` |
| `fr` | `12-13` | `12h-13h` |

`12-13h` is how the publisher, the regulator and every Spanish price site write
it, and it is what these users read in the app until this change. A bare
`12-13` reads as a number range, not a time. Leave every other language as it
is: `12-1 PM`, `12-13 Uhr` and `12-13` in Chinese are right.

`es-NI` is not in that table and takes no suffix. It stays 12-hour, as it is
now (`12-1 p. m.`), and a 12-hour label has its own marker already.

This applies to whole hours only. Leave the 15 minute rows as they are, in
every language, including French: `0:00-0:15` in Spanish stays, and the French
15 minute row keeps whatever form it has now rather than gaining `h` or moving
to `0 h 00`. They match how the app writes a single time in the same language,
and adding a suffix to a range that already has minutes is not something these
languages do.

## 2. Write midnight the same way on both series

The hourly series ends the day at `23-24`, but the 15 minute series ends it at
`23:45-0:00`. On a screen that shows both, the day ends at 24 in one list and
at 0 in the other.

In 24-hour languages, end the day at 24 on both: `23:45-24:00` (or
`23:45-24:00 Uhr`). In 12-hour languages, nothing changes, since
`11 PM-12 AM` and `11:45 PM-12:00 AM` already agree.

No formatter emits `24:00` on its own, and no CLDR skeleton asks for it. This
is a deliberate substitution applied after formatting, on the end of the last
interval only. Do not go looking for a pattern that produces it.

Only the end of the last interval is affected. A range that starts at midnight
still starts at `0:00` (or `00:00`, as the language writes it).

## 3. Never break a line between a number and its unit

Every label that joins a number to a unit or a symbol uses an ordinary space
(U+0020):

```
"0,22717 €/kWh"      amount_label, every language
"147,81 gCO2/kWh"    co2_grams_per_kwh_label
"45,2 %"             renewable_share_label
```

The app shows these in narrow tiles, where an ordinary space is a legal line
break and the unit wraps onto a line of its own. Use U+00A0 NO-BREAK SPACE
between a number and its unit, in every label and every language.

Grouping separators need no change. Where a language already groups with a
non-breaking space the client uses one: U+00A0 in `pl`, `ru`, `sv` and `uk`,
and U+202F in `fr`.

### The percent sign is not one rule

`renewable_share_label` is `45.2 %` with an ordinary space in every language,
including English. Three different things are correct, and which one depends
on the language:

| Form | Languages | Example for 0.452 |
|---|---|---|
| No space at all | `ar`, `en`, `it`, `nl`, `pl`, `pt`, `uk`, `zh` | `45.2%` |
| Number, U+00A0, sign | `ca`, `de`, `es`, `fr`, `gl`, `ro`, `ru`, `sv` | `45,2` U+00A0 `%` |
| Sign, U+00A0, number | `eu` | `%` U+00A0 `45,2` |

Three of these will be unexpected, so they are worth stating plainly.

`fr` uses U+00A0 before the percent sign, not U+202F. U+202F is the French
grouping separator, which is a different position in a different label. An
earlier draft of this document had the two the wrong way round.

`it`, `pl`, `pt` and `uk` take no space before the sign. They are Latin or
Cyrillic European languages that group with a separator, which makes them look
like the U+00A0 group, and they are not.

`eu` puts the sign first. A rule written as "number, then no-break space, then
sign" produces `45,2 %` in Basque, which no Basque reader writes. This is the
one language where the order changes, not just the spacing.

## 4. Write Arabic decimals the way the app does

The server renders Arabic prices with a comma (`0,22717 €/kWh`). The app's own
number formatting writes Arabic with a point, because it follows CLDR's Arabic
with Latin digits: point for decimals, comma for thousands. Formatting
1234.5678 through the client in `ar` gives `1,234.568`. The Apple Watch shows
the server's label, so an Arabic reader sees a comma on the watch and a point
on the phone for the same price.

Use a point as the decimal separator and a comma for grouping in `ar` and
`ar-SA`, with Latin digits, in every label (prices, aggregates, generation
figures, percentages). Do not switch to Arabic-Indic digits: the app does not
use them, and the two would disagree again.

### Arabic percent is the one place marks exist

The client's Arabic percent carries two U+200E LEFT-TO-RIGHT MARKs, one each
side of the sign:

```
45 U+200E % U+200E
```

That is `intl` doing it, not the app. So the server has a choice, and it should
be made deliberately rather than by default:

- Emit `45.2%` with no marks, and accept that the watch and the phone differ by
  two invisible characters that may or may not change how the line renders
  beside Arabic text.
- Emit the same two U+200E marks, and match the phone exactly.

Match the phone. It is the only one of the two that satisfies the reason this
document exists. This is the single exception to the rule below, and it applies
to Arabic percent labels only.

## One thing to leave alone

No directional marks in any other label, in any language. The client fences
number runs itself. U+00A0 and U+202F are spaces, not directional characters,
and are fine. The Arabic percent marks above are the one exception and are
there to match the client, not to fence anything.

## Tests worth having

1. `period_label` for a 12:00 to 13:00 row is `12-13h` in `es`, `ca`, `gl`
   and `eu`, and `12h-13h` in `fr`. It is unchanged in `en`, `de` and `zh`.
2. `period_label` in `es-NI` has no `h` suffix.
3. A 15 minute row in `es` is still `0:00-0:15`, with no suffix, and the
   French 15 minute row is unchanged from today.
4. The last row of the day ends at 24 in every 24-hour language, on both the
   hourly and the 15 minute series.
5. In `amount_label`, `co2_grams_per_kwh_label` and every other label that
   joins a number to a unit, the character between the number and the unit is
   U+00A0 and never U+0020. Assert on those fields by name. A blanket search
   for a digit followed by a space will fire on ordinary prose labels.
6. `renewable_share_label` for 0.452 matches the three-form table above,
   asserted on code points: no space for the eight listed, U+00A0 for the
   eight listed, and sign-before-number for `eu`.
7. Every Arabic label uses `.` as its decimal separator, `,` for grouping, and
   Latin digits.
8. `renewable_share_label` in `ar` and `ar-SA` contains U+200E on both sides of
   the percent sign, and no other label in any language contains U+200E.
9. `amount`, `amount_with_tax` and `hour_label` remain byte-identical across
   all languages.

## Do not

- Change `hour_label`, `local_start_time`, `local_end_time` or any canonical
  value.
- Add a suffix to 15 minute ranges, or to `es-NI`.
- Use Arabic-Indic digits in any label.
- Assume the percent sign follows the number. In `eu` it precedes it.
- Use U+202F before a percent sign. It is the French grouping separator.
- Fix the spacing only in the languages named here. The no-break rule between
  a number and its unit is for every language.

## Related

Unchanged by this: language resolution, the new languages, the legal
documents, push copy and `X-Language` handling.

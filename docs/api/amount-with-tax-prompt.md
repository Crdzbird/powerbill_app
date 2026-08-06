# Render the tax-inclusive price too, and own the tax rate

The localized-fields work landed and the client no longer formats prices —
except for the one it shows largest, which it still has to. This closes that.

## The gap

PowerBill shows two figures for every price, stacked:

```
0.27893 €/kWh (incl. tax)     ← large, the number people read
0,23052 €/kWh (excl. tax)     ← small, underneath
```

`amount_label` renders `amount`, which is the **pre-tax** figure — so it covers
the small line only. The large line is the client multiplying `amount` by a
hard-coded `1.21` and formatting the result itself.

That is exactly the drift the original spec warned about, except it is now
*within one widget*: on a Spanish screen the two lines disagree about the
decimal separator, because one was rendered by the server and one by the
client. The screenshot above is real, not hypothetical.

## What to add

Two fields on every price-bearing response, beside `amount` / `amount_label`:

```jsonc
{
  "amount":                 "0.23052",            // pre-tax, canonical
  "amount_label":           "0,23052 €/kWh",      // pre-tax, rendered
  "amount_with_tax":        "0.27893",            // NEW, canonical
  "amount_with_tax_label":  "0,27893 €/kWh"       // NEW, rendered
}
```

Same rules as the existing pair, and they are not negotiable separately:

- `amount_with_tax` is a canonical dot-decimal string in **every** language,
  parsed with `Decimal.parse`, never localized.
- `amount_with_tax_label` is display text. It carries the currency symbol and
  `/kWh` already, and is never parsed.
- Both label fields are **empty strings** when the underlying value is null.
- Compute the taxed value at full decimal precision and round once, at render.
  Rounding `amount` first and taxing the rounded figure gives a different last
  digit, and the two labels would disagree by a cent per MWh.

## The part that matters more than the formatting

**The client should not know the VAT rate, and today it does.** There is a
`Decimal.parse('1.21')` compiled into the app.

Spanish electricity VAT is a policy lever and has been moved several times
since 2021 — 21 to 10 to 5 and back up again. Each of those moves would have
made every shipped build wrong, silently, showing a confidently formatted
price that is simply not what anyone pays, until a store update propagated.
The app cannot even tell it is wrong.

So `amount_with_tax` is the real ask and the label is the convenience. Once it
exists the client deletes its multiplication and stops having an opinion about
Spanish tax policy.

Please also expose the rate itself, so the app can say what it applied:

```jsonc
"meta": { "tax_rate": "0.21", "tax_label": "IVA 21%" }
```

Not for arithmetic — for the one line of UI that explains where the bigger
number came from.

## Aggregates

`/api/prices/stats` and `/api/prices/compare` currently return pre-tax
aggregates with no qualifier, and the app labels them with its own word. If
the taxed figures are cheap to add there (`min_with_tax_label` and friends),
say so and we will use them; if not, tell us and the app will label the
existing ones explicitly as pre-tax. Either is fine — silence is not, because
right now nothing on that screen says which of the two a number is.

## One thing to leave alone

**Do not put directional marks in the labels.** No `‎`, no `⁦`, no
RTL/LTR overrides.

The client wraps price runs in a left-to-right isolate itself, because a label
dropped into an Arabic sentence gets reordered — `€/kWh` was rendering as
`kWh/€` until we fenced it. Marks arriving pre-applied from the server would
nest inside that fence and are more likely to fight it than help.

Send plain text. The client owns the bidi.

## Tests worth having

1. `amount_with_tax` parses to the same number in `es` and in `en`.
2. The taxed value is derived from the unrounded `amount`, not from the
   rounded one.
3. Both `*_with_tax_label` fields are `""` — not `"0"`, not `"0,00 €/kWh"` —
   when the price is null.
4. Changing the configured rate changes `amount_with_tax` and leaves `amount`
   untouched.
5. No label contains a Unicode directional formatting character.

## Do not

- Return `amount_with_tax` as a number. It is a decimal string, like `amount`.
- Localize `amount_with_tax`.
- Apply tax to the wholesale series without checking that is meaningful —
  `omie_spot` is what generators are paid, and VAT on it may be nonsense. If
  so, send the fields as null/empty there rather than a figure nobody is
  billed.

## Related

Unchanged by this: `X-Language` resolution, the legal endpoints, the topics
catalogue, and the `X-Device-Token` header.

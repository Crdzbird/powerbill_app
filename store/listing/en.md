# App Store listing (English)

## Subtitle (30 max)

```
Spain's cheapest power hours
```
28. It used to read "Spanish electricity prices", which is 26 and accurate and
is also the sentence the 4.2 rejection wrote back to us. The subtitle is the
second thing anybody reads after the name, so it should say what the app works
out rather than what it displays.

"Spanish electricity, hour by hour" reads better and is 33, so it does not
fit, noted here so nobody tries it again and finds out in App Store Connect.

## Promotional text (170 max)

Editable without shipping a build, so this is the line to change when
something is worth saying. 163 characters.

```
Work out the cheapest hours to run the washing machine or charge the car, from Spain's PVPC and wholesale prices. No account, and every price with tax and without.
```

## Description (4000 max)

```
PowerBill works out when to use electricity in Spain, from the day's published prices.

Open it and the first thing you see is the price right now, and whether that is cheap, average or dear for today. No sign-up, no setup, no account.

WHAT IT WORKS OUT

• Best hours: pick a load and PowerBill finds the cheapest window of the day long enough to run it, and what that saves against the priciest window of the same length. A washing machine, a dishwasher, a tumble dryer, a water heater and a car are built in, and you can add your own with its wattage and how long it runs.
• Plan a charge: a car does not need its hours in a row, so this one does not ask for them. Give it the energy you need, the charger's power and a deadline, and it picks the cheapest hours before that deadline whether or not they touch.
• Your tariff against PVPC: enter what you actually pay, flat or by 2.0TD band, and see it measured against the regulated price over the days PowerBill has.
• Alerts, even with the app closed: the cheapest hour starting, the best block for a long load starting, a sharp rise coming, the price dropping below a figure you choose, tomorrow's cheapest hour once it publishes, and a Sunday summary of what you ran. Quiet hours keep them silent at night.

WHAT IT SHOWS

• Now: the price this hour, with and without tax, and where it sits in today's range.
• The day's prices: every interval as a chart, with the full list underneath.
• Compare: the regulated tariff against the wholesale market, side by side.
• History: every published day as a calendar shaded by price, with the month's average, cheapest and priciest. The service publishes a rolling window of recent days, and PowerBill keeps what it has already seen, so your history grows the longer you have it.
• Home screen widget in two sizes, plus a lock screen one. The home screen widget has a button that switches it between today and tomorrow without opening the app.
• Siri: ask "when is electricity cheapest in PowerBill" or "is electricity cheap now in PowerBill" and it answers without opening the app.

WHERE THE PRICES COME FROM

Red Eléctrica's public REData service: the PVPC regulated tariff that most homes pay, and the OMIE wholesale market that generators are paid. Both are shown, because they are not the same number and the difference is worth seeing.

Spain publishes the regulated tariff two ways, one for the peninsula with the Canaries and Balearics, and one for Ceuta and Melilla. You choose; PowerBill does not choose for you.

Every price appears with and without tax. The figure on your bill is not the figure in the market, and PowerBill does not quietly pick one for you.

BUILT TO BE READ

• Colour-vision modes for eight kinds of colour blindness, and a price band is never signalled by colour alone.
• Eight typefaces, light and dark, and larger text sizes throughout.
• Seventeen languages: Spanish, English, Catalan, Basque, Galician, Portuguese, German, French, Italian, Dutch, Polish, Romanian, Russian, Swedish, Ukrainian, Chinese and Arabic, which reads right to left, properly.
• An optional haptic cue that taps out today's price band in Morse, so you can check on the way out of the door without looking at anything.
• On iPhone, an optional Liquid Glass appearance.

PRIVACY

PowerBill has no accounts. It never collects your name, your email address or your location, and it links no location component at all.

Analytics and crash reports are off until you say otherwise. You are asked once, plainly, and you can change your mind in Settings at any time. A crash report carries the app version, language and price series, never anything about you.

No ads.

Free.
```

## What's New in This Version (4000 max)

Written against 1.1.2, the last version sent to the store. 1.2.0 was built
but never uploaded, so anyone updating comes from 1.1.2 or earlier.

```
New: an Apple Watch app. See the price right now, how it ranks against the rest of the day and the cheapest hour still to come, and put the price on your watch face with a complication.

Price alerts now arrive with the app closed. Quiet hours deliver them silently instead of dropping them, and tapping one opens the screen it is about.

Best hours shows what a run costs with tax, and when the cheapest window has already begun it tells you to start now and until when.

Once today's cheapest hour has passed, the dashboard shows the cheapest one still to come.

A redesigned dashboard and day chart, and layouts made for iPad.

Four new languages: Galician, Portuguese, Dutch and Chinese.

The app tells you when a newer version is on the App Store.

Crash reports now help fix problems, and like analytics they stay off until you agree.
```

## Keywords (100 max, comma-separated, no spaces)

```
luz,precio,pvpc,electricidad,tarifa,omie,factura,kwh,hora,barata,lavadora,coche,cargar,alertas
```
94 characters. `energia` and `consumo` came out to make room: the first is
carried by `electricidad` and `kwh`, and the second describes the thing the app
cannot see. `coche`, `cargar` and `alertas` are the three features somebody
would actually search for that the old set never mentioned.

## Notes on what is deliberately not claimed

* No savings figure. The app calls its own number an estimate assuming a
  wattage, so the listing does not turn it into a promise.
* No "works offline". Prices are cached, but the app needs the network for a
  new day, and a listing that says offline invites a one-star review the first
  time someone opens it on a plane.
* No months of history. The service holds a rolling window, about three and a
  half weeks when this was written, and the calendar pages back further only as
  far as a device has been running. "Past days and months" was the old wording
  and it promised a year to anybody who read it that way.
* The Apple Watch app is in the build from 1.2.3, embedded in the ipa, and
  only What's New mentions it so far. The description can claim it too.
* The Siri phrases are quoted in English because English is all they are.
  They live in `PowerbillIntents.swift` with no `AppShortcuts.strings` beside
  them, so a Spanish Siri does not match them, and the Spanish listing says so
  rather than promising otherwise. Worth localising: Spain is the market.
* No ads is checked, not assumed: `google_ads` is present in the repository
  but is not a dependency of the app.

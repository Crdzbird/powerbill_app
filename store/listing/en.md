# App Store listing (English)

## Subtitle (30 max)

```
Spanish electricity prices
```
26. "Spanish electricity, hour by hour" reads better and is 33, so it does not
fit, noted here so nobody tries it again and finds out in App Store Connect.

## Promotional text (170 max)

Editable without shipping a build, so this is the line to change when
something is worth saying. 148 characters.

```
See what electricity costs right now, and the cheapest hours to run the washing machine. Spanish PVPC and wholesale prices, with no account needed.
```

## Description (4000 max)

```
PowerBill shows what electricity costs in Spain, hour by hour.

Open it and the first thing you see is the price right now, and whether that is cheap, average or dear for today. No sign-up, no setup, no account.

WHAT IT DOES

• Now: the price this hour, with and without tax, and where it sits in today's range.
• The day ahead: every hour as a chart, with the full list underneath.
• Best hours: the cheapest window to run a washing machine, dishwasher, tumble dryer, water heater or electric car, and an estimate of what it saves against the priciest slot.
• Compare: the regulated tariff against the wholesale market, side by side.
• History: past days and months, so you can see how today compares.
• Home screen widget: today's price without opening the app.
• An optional notification when the cheapest hour of the day starts.

WHERE THE PRICES COME FROM

Red Eléctrica's public REData service: the PVPC regulated tariff that most homes pay, and the OMIE wholesale market that generators are paid. Both are shown, because they are not the same number and the difference is worth seeing.

Every price appears with and without tax. The figure on your bill is not the figure in the market, and PowerBill does not quietly pick one for you.

BUILT TO BE READ

• Colour-vision modes for eight kinds of colour blindness, and a price band is never signalled by colour alone.
• Eight typefaces, light and dark, and larger text sizes throughout.
• Thirteen languages: Spanish, English, Catalan, Basque, German, French, Italian, Polish, Romanian, Russian, Swedish, Ukrainian and Arabic, which reads right to left, properly.
• An optional haptic cue that taps out today's price band in Morse, so you can check on the way out of the door without looking at anything.
• On iPhone, an optional Liquid Glass appearance.

PRIVACY

PowerBill has no accounts. It never collects your name, your email address or your location.

Analytics are off until you say otherwise. You are asked once, plainly, and you can change your mind in Settings at any time.

No ads.

Free.
```

## Keywords (100 max, comma-separated, no spaces)

```
luz,precio,pvpc,electricidad,tarifa,omie,factura,energia,kwh,hora,barata,lavadora,consumo
```
89 characters.

## Notes on what is deliberately not claimed

* No savings figure. The app calls its own number an estimate assuming about
  800 W, so the listing does not turn it into a promise.
* No "works offline". Prices are cached, but the app needs the network for a
  new day, and a listing that says offline invites a one-star review the first
  time someone opens it on a plane.
* Only one notification is mentioned. Two of the topics are denylisted in the
  app because they never fire, so promising alerts for price spikes or
  above-average prices would be describing something that does not happen.
* No ads is checked, not assumed: `google_ads` is present in the repository
  but is not a dependency of the app.

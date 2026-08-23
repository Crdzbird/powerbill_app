# App Review Information

Paste the block below into App Store Connect > version > App Review
Information > Notes. Sign-In Required stays **off**: there is no account.
Attachment is `store/video/review-walkthrough.mp4`, re-recorded with
`make video` whenever a screen in the tour changes.

Every claim below is checkable in the build. Nothing here describes work that
is planned rather than shipped, because a reviewer who looks for something and
does not find it concludes the rest is unreliable too.

## Notes

```
No account is needed. There is no sign-in, no registration and no paid tier.
Everything below is reachable from a fresh install with no setup, and the
attached recording is a wiped device doing exactly that.

WHY THIS BUILD IS DIFFERENT

The previous submission was rejected under 4.2 as a price display. That was
fair for what was there. This build is not a longer list of prices; it is a
set of tools that take the prices as input and answer a question the price
alone does not. Each one below is a separate screen doing separate work, and
the recording visits them in the order they build on each other.

1. BEST HOURS, second tab. Choose a load and the app works out the cheapest
   window of the day long enough to run it, and what that saves against the
   priciest window of the same length.

   This is a search over the day, not a number that is published anywhere.
   Changing the load changes the answer, which is the quickest way to see it
   is computed: a dishwasher and an electric car get different windows
   because they need different lengths of time. Five loads ship with the app
   and anyone can add their own with its wattage and run time. The card also
   shows the runner-up windows, an estimate in euros for that specific load,
   and a Live Activity so a running load can be watched from the lock screen.

2. PLAN A CHARGE, under Best hours, with the car selected. A different
   problem, deliberately given its own screen. A washing machine stopped
   halfway through a cycle has washed nothing, so its hours have to be
   consecutive. A car stopped halfway through a charge is halfway charged,
   so its hours do not. Give it the energy needed, the charger power and a
   deadline, and it picks the cheapest hours before that deadline whether or
   not they are next to each other, and says so when the deadline cannot be
   met.

3. COMPARE, third tab. The regulated PVPC tariff against the OMIE wholesale
   market, side by side, each with and without tax. They are different
   numbers and the app does not quietly pick one. A household can also enter
   what it actually pays, flat or by 2.0TD band, and see it measured against
   PVPC over the cached days.

4. THE DAY AS A CHART, from the dashboard. Every interval of the day plotted
   and listed underneath, each with and without tax, each marked cheap,
   average or dear. The wholesale series publishes in 15 minute intervals
   rather than hourly and the screen handles both without assuming 24 rows.

5. HISTORY, the calendar icon in the top bar of the first tab. Every
   published day as a month grid shaded by price, with the month average and
   its cheapest and priciest days. Tap any day to open it as the chart above,
   titled with that date.

   This screen returned nothing at the last submission. That was a caching
   bug and it is fixed. Please note the fix only shows on a clean install,
   which is what the recording uses: the service holds a rolling window of
   published days, so months before that window are empty because nothing was
   published to show, not because the screen is broken.

6. PRICE ALERTS, Settings > Notifications. Six of them: the cheapest hour
   starting, the best block for a long load starting, a sharp rise coming,
   the price dropping below a figure you choose, tomorrow's cheapest hour
   once the day ahead publishes, and a weekly summary.

   Each is worked out on the device from that day's own prices and scheduled
   as a local notification, so an alert is tied to that day rather than being
   a broadcast everyone receives. Turning one on asks for notification
   permission. If permission is refused, nothing is scheduled rather than
   scheduled into silence.

7. HOME SCREEN WIDGET AND SIRI. Today's price without opening the app: two
   home screen sizes and a lock screen widget. The home screen ones carry a
   button that switches the widget between today and tomorrow in place, with
   the app closed, and a strip showing the shape of the day.

   Two Siri phrases work without the app being opened: "When is electricity
   cheapest in PowerBill" and "Is electricity cheap now in PowerBill". Both
   have to name the app, which is Apple's own rule for App Shortcuts.

8. WHICH SERIES THE PRICES COME FROM, Settings > PVPC series. Spain publishes
   the regulated tariff two ways, one for the peninsula with the Canaries and
   Balearics, one for Ceuta and Melilla. The app offers both rather than
   choosing for the household, and offers only what the service is actually
   publishing.

9. ACCESSIBILITY. Colour-vision modes for eight kinds of colour blindness,
   and a price band is never signalled by colour alone. Thirteen languages,
   including Arabic right to left. An optional haptic cue that taps out
   today's price band in Morse, so the price can be checked without looking
   at the screen.

Settings > Features lists all of this inside the app, so any claim here can
be checked against the screen it names.

FIRST LAUNCH

One sheet appears before the dashboard, and it does not block the app. It asks
about analytics, which stay off until someone accepts. The attached recording
declines, so what follows is the app in its default state.

A second sheet offers the haptic cue described in point 9, and it is held back
to the next launch on purpose: it is an offer rather than a question, and it
means more once the reader has seen a price band to feel. The cue can also be
switched on at any time from Settings > Appearance.

THE LOCATION PURPOSE STRINGS

PowerBill never requests location and no code path in the app asks for it.
NSLocationWhenInUseUsageDescription and
NSLocationAlwaysAndWhenInUseUsageDescription are present only because the
bundled notification SDK links a location component that this app does not
enable, and the binary is rejected without them. The strings themselves say
exactly that.

DATA AND PRIVACY

Prices come from Red Electrica's public REData service. The app has no
accounts and collects no name, email address or location. Analytics are off
until someone says otherwise and can be turned off again in Settings at any
time. No ads.

THE ATTACHMENT

review-walkthrough.mp4 is a screen recording of the tour above, just under
four minutes, in that order, captured on a device erased first so the first
run is part of it. It is a walkthrough for review, not an App Preview.

It ends with the iOS notification permission alert on screen, on purpose. The
recording is driven automatically and that alert belongs to the system rather
than to the app, so nothing in the script can answer it. Switching the alert on
is the last thing worth showing anyway.
```

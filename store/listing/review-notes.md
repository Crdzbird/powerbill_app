# App Review Information

Paste the block below into App Store Connect > version > App Review
Information > Notes. Sign-In Required stays **off**: there is no account.
Attachment is `store/video/review-walkthrough.mp4`, re-recorded with
`make video` whenever a screen in the tour changes.

**The block has a 4000 character limit** and App Store Connect rejects it
without saying by how much. It was 6476 once. Count before pasting:

    python3 -c "import re,sys; b=re.findall(r'\`\`\`\\n(.*?)\\n\`\`\`', open('store/listing/review-notes.md').read(), re.S)[0]; print(len(b), 'of 4000')"

Every claim below is checkable in the build. Nothing here describes work that
is planned rather than shipped, because a reviewer who looks for something and
does not find it concludes the rest is unreliable too.

## Notes

```
No account, no sign-in, no paid tier. Everything below works from a fresh
install with no setup, and the attached recording is a wiped device doing it.

WHY THIS BUILD IS DIFFERENT

The last review found the app limited to displaying a price. These are the
parts that go past that, and where each one is.

1. BEST HOURS, second tab. Pick a load and the app searches the day for the
   cheapest window long enough to run it, and what that saves against the
   priciest window of the same length. Changing the load changes the answer,
   which is the quickest way to see it is computed rather than published.
   Five loads ship, and you can add one with its wattage and run time.

2. PLAN A CHARGE, under Best hours with the car selected. A washing machine
   needs its hours consecutive; a car does not. Give it the energy needed,
   the charger power and a deadline, and it picks the cheapest hours before
   that deadline whether or not they touch.

3. COMPARE, third tab. The regulated PVPC tariff against the OMIE wholesale
   market, each with and without tax. You can also enter what you pay, flat
   or by 2.0TD band, and see it measured against PVPC.

4. THE DAY, from the dashboard. Every interval as a chart with the full list
   underneath, each with and without tax. The wholesale series publishes in
   15 minute intervals rather than hourly.

5. HISTORY, the calendar icon on the first tab. Every published day as a
   month grid shaded by price, with the month average and its cheapest and
   priciest days. Tap any day to open it.

   This screen returned nothing at the last submission. That was a caching
   bug and it is fixed. The service holds a rolling window of recent days, so
   months before that window are empty because nothing was published, not
   because the screen is broken.

6. PRICE ALERTS, Settings > Notifications. Six of them: cheapest hour, best
   block for a long load, sharp rise coming, price below a figure you set,
   tomorrow's cheapest hour, and a weekly summary. Four are sent as push
   notifications through Firebase Cloud Messaging, to a topic per alert, PVPC
   series and language, so they arrive with the app closed. The price below
   a figure you set and the weekly summary are worked out on the device and
   never leave it. Turning an alert on asks permission. Quiet hours, below
   the switches, deliver alerts silently between two times instead of
   dropping them. Tapping an alert opens the screen it is about.

7. WIDGET AND SIRI. Two home screen sizes plus a lock screen one. The home
   screen widget carries a button that switches it between today and tomorrow
   with the app closed. Siri answers "When is electricity cheapest in
   PowerBill" and "Is electricity cheap now in PowerBill" without opening it.

8. PVPC SERIES, in Settings. Spain publishes the regulated tariff two ways,
   one for the peninsula with the Canaries and Balearics, one for Ceuta and
   Melilla. Both are offered rather than chosen for you.

9. ACCESSIBILITY. Colour-vision modes for eight kinds of colour blindness,
   and a price band is never signalled by colour alone. Seventeen languages,
   including Arabic right to left. An optional haptic cue tapping out today's
   band in Morse.

Settings > Features lists all of this in the app.

FIRST LAUNCH

One sheet stands before the dashboard, asking about analytics and crash
reports, which both stay off until accepted. It does not block the app. The haptic cue is offered on the
next launch rather than this one, and is also in Settings > Appearance.

DATA AND PRIVACY

Prices come from Red Electrica's public REData service. There are no accounts
and no name, email address or location is collected. The app links no location
component at all. Analytics and crash reports (Firebase Crashlytics) stay off
until accepted, on the same single question, and turning it off again in
Settings at any time stops both. A crash report carries the app version, the
language and the PVPC series, and no user identifier. No ads.

THE ATTACHMENT

review-walkthrough.mp4 is a four minute recording of the tour above, in that
order, on a wiped device. It is a walkthrough for review, not an App Preview.
It ends on the iOS notification permission alert, which is where it has to
end: the tour is driven automatically and no script can answer a system
alert.
```

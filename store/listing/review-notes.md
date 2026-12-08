# App Review Information

Paste the block below into App Store Connect > version > App Review
Information > Notes. Sign-In Required stays **off**: there is no account.
Attachment is `store/video/review-walkthrough.mp4`, re-recorded with
`make video` whenever a screen in the tour changes.

`make video` records the iPhone tour only. The eleven seconds of Apple Watch
at the end were added by hand for 1.2.3: the production simulator build
installed on the iPhone simulator and its paired watch, the phone app opened
once to send the day, the watch screen recorded with `simctl io recordVideo`,
set on a navy card captioned "Apple Watch", and joined after the tour with
ffmpeg. A re-record drops it unless it is added again.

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

WHAT IT DOES BEYOND SHOWING A PRICE

1. BEST HOURS, second tab. Pick a load and the app searches the day for the
   cheapest window long enough to run it, what it costs with tax, and what
   that saves against the priciest window of the same length. When that
   window has already begun it says to start now, and until when. Changing
   the load changes the answer, which shows it is computed rather than
   published. Five loads ship, and you can add one with its wattage and run
   time.

2. PLAN A CHARGE, under Best hours with the car selected. A washing machine
   needs its hours consecutive; a car does not. Give it the energy needed,
   the charger power and a deadline, and it picks the cheapest hours before
   that deadline whether or not they touch, priced with tax like Best hours.

3. COMPARE, third tab. The regulated PVPC tariff with tax against the OMIE
   wholesale market, which is published before tax; a note on the screen
   says so. You can also enter what you pay, flat or by 2.0TD band, and see
   it measured against PVPC.

4. THE DAY, from the dashboard. Every interval as a chart with the full list
   underneath, each with and without tax. Once the cheapest hour has passed,
   the dashboard shows the cheapest one still to come.

5. HISTORY, the calendar icon on the first tab. Every published day as a
   month grid shaded by price, with the month average and its cheapest and
   priciest days. Tap any day to open it. Months before the service's
   rolling window are empty because nothing was published there.

6. PRICE ALERTS, Settings > Notifications. Six: cheapest hour, best block
   for a long load, sharp rise coming, price below your figure, tomorrow's
   cheapest hour, weekly summary. Four are Firebase Cloud Messaging pushes,
   so they arrive with the app closed; two are computed on the device. Quiet
   hours deliver alerts silently instead of dropping them. Tapping one opens
   its screen.

7. APPLE WATCH, new in this version. The watch app shows the price now, its
   band and the cheapest hour still to come, and a complication puts the
   price on the watch face. It gets the day from the iPhone app, so open the
   iPhone app once with the watch paired; it then keeps working out of the
   phone's range.

8. WIDGET AND SIRI. Two home screen sizes plus a lock screen one, with a
   button that switches the widget between today and tomorrow with the app
   closed. Siri answers "When is electricity cheapest in PowerBill" and "Is
   electricity cheap now in PowerBill" without opening it.

9. PVPC SERIES, in Settings. Spain publishes the regulated tariff for the
   peninsula with the islands, and for Ceuta and Melilla. Both are offered.

10. ACCESSIBILITY. Colour-vision modes for eight kinds of colour blindness,
    and a price band is never shown by colour alone. Seventeen languages,
    including Arabic right to left. An optional haptic cue taps out today's
    band in Morse.

Settings > Features lists all of this in the app.

FIRST LAUNCH

One sheet stands before the dashboard, asking about analytics and crash
reports, which both stay off until accepted.

DATA AND PRIVACY

Prices come from Red Electrica's public REData service. No accounts, and no
name, email address or location is collected. Analytics and crash reports
(Firebase Crashlytics) stay off until accepted, and turning them off in
Settings stops both. A crash report carries the app version, language and
PVPC series, and no user identifier. No ads.

THE ATTACHMENT

review-walkthrough.mp4 is a four minute recording of the iPhone tour above,
in that order, on a wiped device, followed by the Apple Watch app showing the
same price as the phone. It is a walkthrough for review, not an App Preview.
```

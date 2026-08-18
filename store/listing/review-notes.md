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
Everything below is reachable from a fresh install with no setup.

WHAT ANSWERS THE PREVIOUS 4.2 REJECTION

The last review found the app limited to displaying a price. These are the
parts that go past that, and where each one is:

1. Best hours, second tab. Choose an appliance, such as a washing machine,
   dishwasher, tumble dryer, water heater or electric car, and the app works
   out the cheapest window of today to run it in and what that saves against
   the most expensive slot of the same length. This is a calculation over the
   day, not a number that is published anywhere.

2. Compare, third tab. The regulated PVPC tariff against the OMIE wholesale
   market, side by side, each with and without tax. The two are different
   numbers and the app does not quietly pick one.

3. History, the calendar icon in the top bar of the first tab. Past days and
   months. This screen returned nothing at the last submission, which was a
   bug, and it is fixed. The service holds a rolling window of published days
   that currently begins on 3 August 2026, so months earlier than that are
   empty because there is no published data, not because the screen is broken.

4. Price alerts, Settings > Price alerts. Three switches: cheapest hour,
   cheapest window and price spike. Each is worked out on the device from the
   day's own prices and scheduled as a local notification, so an alert is tied
   to that day rather than being a broadcast everyone receives. Turning one on
   asks for notification permission. If permission is refused, nothing is
   scheduled rather than scheduled into silence.

5. Home screen widget. Today's price without opening the app. Add it from the
   iOS widget gallery.

6. Accessibility. Colour-vision modes for eight kinds of colour blindness, and
   a price band is never signalled by colour alone. Thirteen languages,
   including Arabic right to left. An optional haptic cue that taps out today's
   price band in Morse, so the price can be checked without looking at the
   screen.

FIRST LAUNCH

Two sheets appear before the dashboard. Neither blocks the app. The first asks
about analytics, which stay off until someone accepts. The second offers the
haptic cue. The attached recording declines both, so what follows is the app in
its default state.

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

review-walkthrough.mp4 is a two and a half minute screen recording of the tour
above, in that order. It is a walkthrough for review, not an App Preview.

It ends with the iOS notification permission alert on screen, on purpose. The
recording is driven automatically and that alert belongs to the system rather
than to the app, so nothing in the script can answer it. Switching the alert on
is the last thing worth showing anyway.
```

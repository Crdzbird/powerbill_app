# Answering the 4.2 rejection

Apple's words, and the test everything below is measured against:

> The usefulness of the app is still limited by the minimal functionality it
> currently provides. Apps should provide valuable utility, draw people in by
> offering compelling capabilities, or **enable people to do something they
> couldn't do before or in a way they couldn't do it before**.

Note "still". This is a repeat, so a cosmetic pass will not clear it. The
honest read is that a reviewer opened the app, saw today's price, and concluded
they could have got that from a web page.

So the plan is not "add more screens". It is: make the app do things a web page
cannot, and make the things it already claims to do actually work.

## Phase 0: the free one, today

**2.3.6 needs no build.** App Store Connect > PowerBill > App Information >
Age Rating > Edit > set **Age Assurance** to **None**. The rejection says the
questionnaire declares In-App Controls and the app has no parental controls.
That is a questionnaire answer, not a code change.

Do this now, independently of everything below.

## Phase 1: make the advertised features work

Nothing here is new functionality. It is closing the gap between what the app
says it does and what it does, which is the cheapest credibility available and
the part a reviewer will hit first.

### 1.1 History is empty, and it should not be (DONE, ac5007d)

The server has ten days of prices. The app asks for them in a way the server
answers with nothing.

| request | rows |
|---|---|
| `/api/powerbills?date=2026-08-05` | 24 |
| `/api/powerbills?start=...&end=...` | **0** |
| `/api/powerbills` with no range params | 240, covering Aug 3 to Aug 12 |

`fetchRange` in `powerbill_usecase.dart` sends `start`/`end` as RFC3339
instants. The server accepts them and returns an empty set. Everything else
about the client is fine: the widening, the `local_date` filter, the drift
cache fallback.

Two ways out, and the client-side one does not need the backend:

* fetch the visible month a day at a time with the `date` parameter, which
  demonstrably works, and cache into drift as it already does. Thirty calls a
  month is not free, but the cache means it happens once;
* or fix the range filter server-side and keep the single call.

Either way, History stops being an empty screen. **Do this first.** A headline
feature that renders "No prices published" is the single most damaging thing a
reviewer can find.

Related: the server only holds ten days. Once History works, the month grid
will still be mostly blank for older months. Decide whether the backend starts
retaining history, or whether the app stops offering a month browser it cannot
fill and offers "the last ten days" honestly instead.

### 1.2 Notifications mostly do not fire

`suppressedTopics` denylists `cheapest_window` and `price_spike` with the
comment "Never fires". One topic works. The Features screen still promises
alerts "when the price climbs above average".

A price alert is the reason most people install an app like this rather than
bookmarking a page. Right now it is the weakest part of the product.

## Phase 2: the actual answer to 4.2

This is the part that makes the app personal. A web page shows everyone the
same number. An app knows *your* situation. That difference is exactly what
Apple's wording is asking for.

### 2.1 Your price threshold, your alert

Let someone say "tell me when it drops below 0.10 EUR/kWh" and mean it.

This is the strongest single feature available, because it is:

* personal, so it cannot be a static page;
* a reason to keep the app installed;
* already most of the way there. The prices, the bands and the notification
  plumbing all exist.

Needs a per-install threshold and a server-side check when the day's prices
publish, or a local notification scheduled from the day's data once fetched.
The local route needs no backend at all and works offline.

### 2.2 Your appliances, not a generic list

`AppliancePreset` is five hardcoded presets and an assumed 800 W. Let people
add their own with a real wattage and duration, and the cost estimate becomes
theirs. The calculation is already written.

### 2.3 What it actually cost, and what it saved

Once History works, the data is there to answer "you ran the washing machine at
14:00 instead of 20:00 and that saved 0.42 EUR". Retrospective value is what
turns a lookup tool into something worth keeping.

## Phase 3: capabilities a web page cannot have

Apple's phrase is "in a way they couldn't do it before". These are the features
that are literally impossible in a browser, and reviewers recognise them.

* **App Intents and Siri.** "When is electricity cheapest today?" answered
  without opening the app. High value for the effort, and very visible to a
  reviewer.
* **Live Activity** counting down to the cheapest window.
  `OneSignalLiveActivities` is already linked into the binary, so the
  dependency is paid for.
* **Lock Screen and Control Center widgets.** The home screen widget exists;
  the accessory families are a small extension of it.
* **Interactive widget.** Refresh, or switch between today and tomorrow,
  without launching the app.

Pick two. App Intents plus Live Activity is the pairing I would choose.

## Phase 4: iPad

Real, and worth doing, but it is not what 4.2 is about. Do it after Phase 2.

`PowerbillLayout.contentMaxWidth` is defined as 720 and **used nowhere**. That
is why Settings rows stretch across a 1400pt screen and the dashboard is one
number in a large empty space.

* apply the cap that already exists;
* give the extra width something to hold: the day chart beside the price, not
  under a separate tap;
* Best hours and Compare as a split view rather than full-screen tabs.

## Phase 5: resubmitting

Do not resubmit silently. Reply in Resolution Center and say what changed, in
their terms: what the app now does that it did not, and specifically what it
does that a website cannot. Reviewers read that reply.

Add review notes pointing at the new features, because a reviewer who does not
find them will conclude they are not there.

`make video` records the walkthrough that goes with those notes, into
`store/video/review-walkthrough.mp4`, for App Review Information > Attachment.
It is not an App Preview: those are capped at thirty seconds, have to be
886x1920 for the 6.9" slot, and Apple wants footage captured on a real device.

The tour is scripted, in `packages/app/integration_test/review_walkthrough.dart`,
so re-recording after a copy change is one command rather than a careful
afternoon. It ends by switching a price alert on, which puts the iOS permission
alert on screen, and it ends *there* because nothing can answer that alert:
`simctl privacy` has no notifications service and the alert belongs to
SpringBoard rather than to the Flutter view. Two consequences worth knowing
before editing the script: the recorder stops on a clock as well as on the tour
exiting, so a driver stalled behind the alert cannot truncate the file; and the
simulator is restarted first, because an unanswered alert survives the app that
raised it and would otherwise cover the whole of the next recording.

## Order, and why

1. Phase 0, today, no build.
2. History (1.1). It is a bug, it is visible, and it is quick.
3. Threshold alerts (2.1). The strongest 4.2 answer per hour spent.
4. App Intents plus Live Activity (3). Unmistakably app-like.
5. Appliances and savings (2.2, 2.3).
6. iPad (4).
7. Resubmit with a written reply.

## A caveat worth stating

Nobody can promise a 4.2 clearance. It is a judgement call by a reviewer, and
the guideline is deliberately broad. What can be said is that the app currently
has a headline feature returning nothing, notifications that mostly do not
fire, and no capability that a browser lacks. Those three are answerable, and
they are the ones a reviewer would have hit.

## Phase 1.2, what is left and in what order

Four pieces of the local price alerts have landed: `scheduleAt` on the
notification datasource, the planner in `local_powerbill`, `PriceAlertScheduler`
and the Settings rows that replaced the push topics. The feature is not working
yet. Three things remain, and the order matters.

**All three are done, and the dead plumbing with them.** What each turned out
to need is recorded under the step it belongs to. One thing found on the way is
worth reading first: the app had never asked iOS for permission *and* had never
called the plugin's `initialize`, so every alert it scheduled was dropped
without an error. That is now `NotificationPermit`, and the scheduler asks
before it books.

### 1. Reconcile instead of cancelling blind

`PriceAlertScheduler.reschedule` cancels ids 9001 to 9003 unconditionally and
then books whatever `alertsAfter` returns. That is destructive when the plan
comes back empty, and the plan comes back empty whenever prices are not loaded.

`price_alerts_tiles.dart` passes exactly that:

    prices: state is PowerbillLoaded ? state.powerbills : const [],

So toggling one switch while the dashboard is loading or errored cancels the
other two's valid bookings and books nothing back. Someone turns on the spike
alert and silently loses the cheapest-hour alert they had scheduled an hour
before. Nothing tells them, and the switch still reads as on.

Empty prices are not a decision to have no alerts. They are not knowing.

The fix is to make the OS's own list self-describing rather than keeping a
second copy in preferences, which would be a source of truth free to drift from
reality after an eviction, a failed cancel or a reinstall.

  * add `pending()` to `LocalNotificationDatasource`, over the plugin's
    `pendingNotificationRequests()`. It returns id, title, body and payload,
    but *not* the fire time, which is why the time has to go in the payload;
  * write the identity into the payload when booking: kind, the exact instant,
    and the `localDate` the plan was computed from. For example
    `cheapestHour|2026-08-12T12:00:00Z|2026-08-12`;
  * on reschedule, read what is pending, parse it, and compare against the new
    plan. Keep anything whose kind and instant still match, rather than
    cancelling and rebooking something identical, which is churn that can only
    lose. Cancel only what moved or is no longer wanted. Book only what is new;
  * and the guard that matters most: if the price list is empty, change
    nothing at all.

**Done.** `pending()` is on the datasource, the payload is
`PriceAlertBooking` (`cheapestHour|2026-08-12T12:00:00.000Z|2026-08-12`), and
`reschedule` keeps, cancels and books from the difference. Two details worth
knowing: a booking whose payload cannot be read is replaced rather than
trusted, since an older build wrote none and there is no way to tell what
moment it holds; and ids outside 9001 to 9003 are left alone, because they
belong to something else.

### 2. Reschedule when a day lands

Nothing calls `reschedule` except a Settings toggle, so the alerts work only
for the day they are switched on, and not even that if they are switched on
after the moment has passed. `alertsAfter` drops what is already gone, so
enabling the cheapest-hour alert at eight in the evening books nothing, ever.

`PowerbillCubit` emits `PowerbillLoaded` in three places, which covers first
load, refresh and resume. A widget listening for it can call `reschedule` with
`context.l10n`, which is the reason to do it from the tree rather than from
inside the cubit: a cubit has no context, and injecting a resolved
`AppLocalizations` at construction goes stale the moment someone changes
language. `AnalyticsConsentGate` already has a post-frame hook of this shape to
follow.

Do this *after* step 1. Wiring it first only multiplies how often the
destructive path runs.

**Done.** `PriceAlertGate` wraps the dashboard inside its own `BlocProvider`,
reads the state once after the first frame and listens for the rest. It ignores
a re-emission carrying the same list, which is what `checkCurrentTariff` does
on every tick to move the "now" marker: reconciling once a minute to conclude
that nothing moved is a channel round trip for nothing.

### 3. Confirm iOS actually asked for permission

`scheduleAt` delivers nothing on iOS until notification permission is granted,
and it fails quietly. Whether anything in the app requests it has not been
checked. Until it has, none of the above can be called working on a device.

**It never asked, and it was worse than that.** Checked on a booted simulator
rather than read out of the source: the app was installed and had been used,
and `Library/BulletinBoard/VersionedSectionInfo.plist` held a section for seven
Apple apps and none for `ni.devotion.powerbill`. iOS had never heard of it.

Nothing called `LocalNotification.init` either, so the plugin was never handed
its platform settings. Permission was reachable only through
`NotificationPermission.ensure`, on the way into a topic write, and that path
went away with the topic switches.

Both live in `NotificationPermit` now. `prepare()` initialises once, lazily,
with Darwin settings that deliberately ask for **nothing** — initialising and
asking are different moments, and the defaults would put the system prompt on
screen during the first launch, before there is anything on screen to explain
it. `ensure()` asks, and `reschedule` calls it only when it has something to
book, so the prompt arrives right after someone switches an alert on. Refused,
the scheduler books nothing rather than booking into silence.

Verified the same way: with `alertCheapestHour` seeded on in the container and
the day's prices loaded, the prompt comes up on the dashboard. The screenshot
is `docs/images/ios-notification-prompt.png`.

### And then delete the dead plumbing

`suppressedTopics`, the topics fetch and `OnesignalBuilder` are unreachable
once the section stops listing server topics. They are the record of two
notifications that never fired, and keeping them implies the app still offers
something it does not.

**Gone**, and further down than that list reads. The fetch was one endpoint
threaded through four layers, so `GET /api/subscriptions/topics` took with it
`NotificationTopic`, its decoder, its endpoint, `fetchTopics`, the repository's
`topics()`, `loadCatalogue`, `OnesignalState.catalogue`, `setAll` and
`OnesignalTile`. Five entries came off the size backlog in `conventions_test`
as a result.

What stayed: `OnesignalCubit` still initialises the OneSignal SDK at start-up
and still holds the subscription read and write. Nothing calls those either,
but they are push infrastructure, and Phase 3 wants a Live Activity, which is
the same dependency. Deleting them is a decision about push, not the clean-up
this was.

**Later, push came back on Firebase Cloud Messaging, and OneSignal went.**
The local alerts only fired when the app had been opened that day, so four of
them (cheapest hour, cheapest window, price spike, tomorrow's cheapest hour)
are now sent by the backend to topics named `alerts.<kind>.<series>.<lang>`
and arrive with the app closed. The threshold alert and the weekly summary
stayed local, because each depends on something only the device knows. The
`onesignal_notify` package, `OnesignalCubit` and the `onesignalApiKey` define
are gone; `fcm_notify` replaces the first. Settings gained quiet hours, which
move alerts to a silent channel rather than dropping them.

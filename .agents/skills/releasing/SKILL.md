---
name: releasing
description: How a version reaches riders - the release PR, the signed .iq package and the manual upload to the Connect IQ Store, with the texts its form asks for. Use when a release, a version bump, the store listing, What's New or publishing to the Garmin marketplace is involved.
---

# Releasing

## From commit to package

`release-please` is the only thing that bumps a version. It keeps an open release PR that
rewrites `version.txt` and `CHANGELOG.md`; merging it tags `garmin-race-stats-v<version>`,
creates the GitHub Release and attaches the signed `GarminRaceStats.iq` to it. Only `feat`
and `fix` subjects produce a release.

## The app in the store

- Public listing: https://apps.garmin.com/apps/f6c7ff39-6c4e-411c-9204-20b1d74245c8
- Developer dashboard: https://apps-developer.garmin.com
- It is `Live Race Stats` in the store and `RaceStats` on the device.
- The beta is a separate listing with its own app id; see the README.

Garmin has no publish API, so the maintainer uploads by hand. When asked to publish, check
that the release has its package, write What's New, and hand over the download link, the
version and that text as copyable blocks, together with the steps below.

## Uploading a new version

1. Download the package from the release. A local build may be signed with another key:
   `https://github.com/dchernykh1984/GarminRaceStats/releases/download/garmin-race-stats-v<version>/GarminRaceStats.iq`
2. In the dashboard open `Live Race Stats` and press `Upload New Version`.
3. `Step 1: Attach File`: choose the file and type the version into `App Version`, for
   example `0.7.1`. The package does not carry it. Press `Upload and publish` and go
   straight on to step 4.
4. `Step 2: Update Details`: the green `App File` box must show `Status: Verified`,
   `Signature: Verified` and the new version. Replace `What's New`, leave the other fields
   as they came, press `Submit`.
5. The app's page now says `Version update pending`. The new texts are public at once; the
   version follows when Garmin approves it, which "could take up to 2 hours".

The version the public sees:

```bash
curl -sL https://apps.garmin.com/apps/f6c7ff39-6c4e-411c-9204-20b1d74245c8 |
  grep -o '"latestExternalVersion":"[^"]*"'
```

## What's New

Garmin fills this field with the previous version's text, so replace it every time. Write
it in English for riders: what changes for them, taken from the release's `feat` and `fix`
entries, without commit wording. The text of 0.7.1:

```text
Fixed: after you change the competition ID or bib number, the field no longer shows the place and gaps from the previous race. It shows -- until data for the new race arrives.
```

## The other fields

They come filled in from the previous version. Change them only when the app changes, for
example when a new metric belongs in the description, and update them here too.

| Field                          | Value                                                |
| ------------------------------ | ---------------------------------------------------- |
| Title                          | Live Race Stats                                      |
| Category                       | Competition; no subcategory                          |
| Collects user data             | No                                                   |
| ANT+ profiles, regional limits | No                                                   |
| Cover image                    | The stopwatch icon, 500 x 500, under 300 KB          |
| Icons for App Store on Device  | No                                                   |
| Screen images                  | An Edge and a round watch, each under 150 KB         |
| Activity types                 | Other, Running, Cycling, Winter Sports, Water sports |
| Email address                  | The contact in `PRIVACY.md`                          |
| Source code URL                | https://github.com/dchernykh1984/GarminRaceStats     |
| Review notification            | Yes                                                  |
| App migration                  | Yes                                                  |
| Monetization                   | No                                                   |
| Left empty                     | Hero image, preview video, companion apps, hardware  |

Description, in English only, up to 4000 characters:

```text
Live Race Stats is a data field that shows your live standing during any timed
race - cycling, running, ski, kayak and more: your place, time gaps to the
competitors ahead and behind and to the leader, per-lap gap dynamics, and laps.

The values come from the race's timing site. It works out of the box with
universalbicycle.team - most riders only need their competition id and bib.
Event organizers who self-host the open-source timing system
(github.com/dchernykh1984/cycling-site) can point the field at their own server.

Try it: keep the default site, set Competition ID 259 and Bib number 1, and the
field will show sample data from a demo race.

Settings (in the Connect IQ phone app):
- Site URL: the timing site. Default universalbicycle.team; change only if your
  event runs on another server.
- Competition ID: the numeric id in the race page URL, e.g. the 259 in
  .../calendar/259/.
- Bib number: your start number.
- Rows and Row 1..10: how many metrics to show and which metric each row shows.

Show up to 10 metrics in a single field. On a full-screen data page it draws a
two-column grid like the native data screen; in a smaller slot it adapts to fit.
Each row is overall or group scope. Data refreshes in the background about every
5 minutes while your phone is connected. Localized in 10 languages.

Add the field to a data screen of your activity profile.

When available, also shows the time gap and participant count for the nearest pack ahead and behind.
```

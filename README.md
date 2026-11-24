# TruckStart USA MVP

Flutter starter app for comparing U.S. trucking job offers and checking
carriers. The app currently includes a basic monthly income calculator and a
comparison of two offers using the same inputs.

## Requirements

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (includes Dart)
- A configured Android emulator/device, or Chrome for web

## Run

Open a terminal in this directory. Generate the platform runner folders once,
then fetch packages:

```sh
flutter create --platforms android,ios,web .
flutter pub get
```

Run on the currently selected device:

```sh
flutter run
```

To run in Chrome:

```sh
flutter run -d chrome
```

To run the tests:

```sh
flutter test
```

## Current scope

- Monthly estimate: pay per paid mile minus user-entered expenses.
- Side-by-side comparison of two monthly estimates before taxes.
- Manual carrier-check guidance for FMCSA SAFER and Licensing & Insurance.
- No automatic FMCSA lookup, tax calculation, or employment-status decision.

The calculator excludes taxes, benefits, unpaid miles, detention, layover, and
other unentered amounts. Its result is an estimate before taxes, not a promise
of earnings. Verify a carrier directly with official FMCSA sources:

- https://safer.fmcsa.dot.gov/
- https://li-public.fmcsa.dot.gov/

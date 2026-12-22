# ShopDemo — Flutter ecommerce demo with Firebase Analytics

A demo ecommerce app built in the **same structure as CardSelling Sales KPI**
(MVVM + GetX: every screen is `*_view` / `*_logic` / `*_state` / `*_binding`,
models under `lib/model/`, a repository seam under `lib/data/`, and global
services registered permanent in `main()`).

Splash → Login/Register (Firebase Auth; "Continue as guest" also works) →
Home with **32 demo products** in 5 categories, search, product details,
cart, favourites, and a full demo checkout that fires the complete GA4
ecommerce funnel. Registration details are saved to Firestore (see §7).

## 1. Create the Flutter project and drop this code in

```bash
flutter create shop_demo
# copy this folder's pubspec.yaml over the generated one
# copy this folder's lib/ over the generated lib/
cd shop_demo
flutter pub get
```

## 2. Create the Firebase project (your Google account, ~5 minutes)

1. Go to <https://console.firebase.google.com> → **Add project**.
2. Name it (e.g. `shop-demo-analytics`) → when asked, **enable Google
   Analytics** → pick (or create) a Google Analytics account → Create.
   This creates the GA4 property your events will land in.
3. You do **not** need Firestore, Auth, or Storage for this demo.

## 3. Connect the app — FlutterFire CLI (do this, not manual downloads)

```bash
npm install -g firebase-tools        # Firebase CLI (skip if installed)
firebase login
dart pub global activate flutterfire_cli
flutterfire configure --project=shop-demo-analytics
```

`flutterfire configure` registers the Android/iOS apps, downloads
`google-services.json` / `GoogleService-Info.plist` into the right places,
adds the Android Gradle plugin lines, and **overwrites
`lib/firebase_options.dart`** with your project's real options (the file in
this repo is a placeholder stub).

> Manual alternative: Project settings → "Your apps" → add Android app with
> the exact `applicationId` from `android/app/build.gradle.kts`, download
> `google-services.json` to `android/app/`; same for iOS with the bundle ID
> and `GoogleService-Info.plist` into `ios/Runner/`. The CLI does all of
> this for you — prefer it.

Then run the app: `flutter run`. Until step 3 is done the app still runs —
analytics no-ops and every event is printed to the debug console as
`[Analytics] <event_name>`.

## 4. See your events live — DebugView

GA4 reports take up to 24h, so verify with **DebugView**
(Firebase console → Analytics → DebugView). Enable debug mode:

```bash
# Android
adb shell setprop debug.firebase.analytics.app com.example.shop_demo
# (use your applicationId; remove later with: adb shell setprop debug.firebase.analytics.app .none.)

# iOS: add launch argument  -FIRAnalyticsDebugEnabled  in Xcode scheme
```

Events appear in DebugView within seconds. Also mark `purchase` as a
**Key event** (GA4 → Admin → Events) once it shows up.

## 5. Event map — what the app fires

| App action | GA4 event | Where in code |
|---|---|---|
| App opens | `app_open`, `session_start` (automatic) | SDK |
| Register / Log in | `sign_up` / `login` + `user_id` set on all later events | `AuthService` |
| Every screen change | `screen_view` (automatic) | `FirebaseAnalyticsObserver` in `main.dart` |
| Home / category list shown | `view_item_list` | `HomeLogic._refresh()` |
| Promo banner seen / tapped | `view_promotion` / `select_promotion` | `HomeLogic` |
| Product card tapped | `select_item` | `HomeLogic.openProduct()` |
| Details screen opened | `view_item` | `ProductDetailsLogic.onInit()` |
| Add to cart (any screen, qty changes) | `add_to_cart` | `CartService.add()` (central) |
| Remove / qty lowered | `remove_from_cart` | `CartService` (central) |
| Cart screen opened | `view_cart` | `CartLogic.onInit()` |
| Heart tapped | `add_to_wishlist` | `FavouritesService.toggle()` |
| Search submitted | `search` | `HomeLogic.onSearchSubmitted()` |
| Checkout tapped | `begin_checkout` | `CartLogic.checkout()` |
| Shipping tier chosen | `add_shipping_info` | `CheckoutLogic.selectShipping()` |
| Payment method chosen | `add_payment_info` | `CheckoutLogic.selectPayment()` |
| Order placed | `purchase` (with `transaction_id`, items, value, shipping) | `CheckoutLogic.placeOrder()` |
| Category browsed | user property `favourite_category` | `HomeLogic.selectCategory()` |

All calls funnel through `lib/services/analytics_service.dart` — screens
never touch `FirebaseAnalytics` directly.

## 6. How the BACKEND gets the events

Analytics data lives in **GA4, not in a Firebase database** — there is no
Firebase API to "fetch events". The three real routes:

1. **BigQuery export (recommended for a backend).**
   GA4 → Admin → **BigQuery Links** → link your Google Cloud project.
   Every event lands in `analytics_<property_id>.events_YYYYMMDD`
   (daily tables on the free Spark plan; **streaming** intraday tables
   need the Blaze plan). Your backend queries it with the BigQuery API
   and a service account — full raw events: name, params, items, user
   properties, device, timestamps.
2. **GA4 Data API** — aggregated *reports* only (totals by event, day,
   country…). Good for dashboards, not for per-order/per-user data.
3. **Measurement Protocol** — the reverse direction: your *server* sends
   events to GA4 (e.g. a `refund` or an offline conversion). Needs an
   `api_secret` (GA4 → Admin → Data Streams → Measurement Protocol) and
   the user's `client_id`/`session_id` captured in the app.

If the backend needs an event *the moment it happens* (not GA4's
batch timing), dual-write just that event from the app to Firestore or
your own API as well — Analytics is a reporting pipeline, not a webhook.

## 7. Registration & login (Firebase Auth + Firestore)

Accounts are created by **Firebase Authentication** (email/password);
the registration details are saved by `AuthService` to **Firestore** at
`users/{uid}` = `{name, email, phone, createdAt}`. Two one-time console
steps are required — adding the packages is not enough:

1. **Enable the sign-in method:** Firebase console → Build →
   **Authentication** → Get started → **Sign-in method** tab →
   **Email/Password** → Enable → Save. (Users you register then appear
   under Authentication → Users.)
2. **Create the database:** Build → **Firestore Database** →
   **Create database** → choose **Start in test mode** → Create.
   Test-mode rules expire after 30 days; for anything real, switch to
   production mode with rules like:

   ```
   rules_version = '2';
   service cloud.firestore {
     match /databases/{database}/documents {
       match /users/{uid} {
         allow read, write: if request.auth != null && request.auth.uid == uid;
       }
     }
   }
   ```

No `flutterfire configure` re-run is needed for Auth/Firestore — just
`flutter pub get` for the new packages.

Flow: Splash checks the persisted Auth session → Home if signed in,
Login otherwise. Login/Register set the GA4 `user_id` (and fire
`sign_up`/`login`); logout clears it. Guest mode skips all of this and
events stay anonymous — which GA4 still counts: **reports do not need
registered users**. The Events *report* is batch-processed and lags
DebugView by up to ~24 hours on a new property; use DebugView or the
GA4 **Realtime** report for live confirmation.

## Structure

```
lib/
  main.dart                     Firebase init + permanent services
  firebase_options.dart         placeholder — replaced by flutterfire configure
  routes/                       app_routes.dart, app_pages.dart
  model/                        product.dart, cart_item.dart
  data/                         demo_products.dart (32 products), product_repository.dart
  services/                     analytics_service.dart, auth_service.dart, cart_service.dart, favourites_service.dart
  ui/screen/                    splash, login, register, main (bottom-nav shell), home, product_details, cart, favourites, checkout, order_success, account
  ui/widget/                    product_card.dart
```

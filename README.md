# 📍 Location Finder (Flutter + Google Maps + Firebase)

A Flutter app for **real-time location tracking**, **route drawing with polylines**, and **online/offline awareness** using **Google Maps**, **Directions API**, and **Firebase**.

<p align="center">
  <img src="images/Image1.jpeg" width="180" />
  <img src="images/Image2.jpeg" width="180" />
  <img src="images/Image3.jpeg" width="180" />
  <img src="images/Image4.jpeg" width="180" />
</p>

---

## 🧭 Table of Contents

* [Features](#-features)
* [Demo Screenshots](#-screenshots)
* [Prerequisites](#-prerequisites)
* [Quick Start](#-quick-start)
* [Android Setup](#-android-setup)
* [iOS Setup](#-ios-setup)
* [Google Maps & Directions API](#-google-maps--directions-api)
* [Firebase Setup](#-firebase-setup)
* [Environment & Secrets](#-environment--secrets)
* [Usage Notes](#-usage-notes)
* [Troubleshooting](#-troubleshooting)
* [Tech Stack](#-tech-stack)
* [License](#-license)

---

## 🚀 Features

* 🗺️ Google Maps with markers & camera controls
* 📡 Live user location tracking
* ➡️ Route rendering with **polylines** from Directions API
* 🔥 Firebase Authentication & Realtime Database
* 🌐 Connectivity monitoring (online/offline)
* 🎨 Clean, modern UI

---

## 📱 Screenshots


<p>
  <img src="images/Image1.jpeg" width="180" />
  <img src="images/Image2.jpeg" width="180" />
  <img src="images/Image3.jpeg" width="180" />
  <img src="images/Image4.jpeg" width="180" />
  <img src="images/Image5.jpeg" width="180" />
  <img src="images/Image6.jpeg" width="180" />
  <img src="images/Image7.jpeg" width="180" />
  <img src="images/Image8.jpeg" width="180" />
  <img src="images/Image9.jpeg" width="180" />
</p>

---

## ✅ Prerequisites

* **Flutter** 3.22+ (check with `flutter --version`)
* **Dart** 3+
* Android SDK / Xcode (for platform builds)
* A **Google Cloud** project (for Maps & Directions)
* A **Firebase** project (Auth + Realtime Database)

---

## ⚡ Quick Start

```bash
# 1) Clone
git clone https://github.com/your-username/location-finder.git
cd location-finder

# 2) Install deps
flutter pub get

# 3) Add environment file (see below)
cp .env.example .env
# then edit .env with your API keys

# 4) Run
flutter run
```

> **Tip:** On Android, connect a device/emulator with Google Play Services.

---

## 🤖 Android Setup

### Gradle & Android Gradle Plugin (AGP)

Update `android/gradle/wrapper/gradle-wrapper.properties`:

```
distributionUrl=https\://services.gradle.org/distributions/gradle-8.12-all.zip
```

Ensure **AGP** (Android Gradle Plugin) in `android/build.gradle` is recent, e.g.:

```gradle
plugins {
    id 'com.android.application' version '8.5.2' apply false
    id 'com.android.library' version '8.5.2' apply false
    id 'org.jetbrains.kotlin.android' version '1.9.24' apply false
}
```

### Minimum SDK & Compile SDK

In `android/app/build.gradle`:

```gradle
android {
    namespace "com.example.location_finder"
    compileSdkVersion 34

    defaultConfig {
        applicationId "com.example.location_finder"
        minSdkVersion 21
        targetSdkVersion 34
        multiDexEnabled true
    }
}
```

### Location Permissions

**AndroidManifest.xml** (`android/app/src/main/AndroidManifest.xml`):

```xml
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
<!-- Optional for background tracking -->
<uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" />

<application ...>
    <!-- Google Maps key (provided via manifestPlaceholders or hardcoded) -->
    <meta-data
        android:name="com.google.android.geo.API_KEY"
        android:value="${MAPS_API_KEY}" />
</application>
```

Request runtime permissions in Dart (example using **geolocator**):

```dart
final permission = await Geolocator.checkPermission();
if (permission == LocationPermission.denied) {
  await Geolocator.requestPermission();
}
```

> If you already manage permissions elsewhere, keep your current approach.

---


## 🔑 Google Maps & Directions API

This app uses two Google services:

* **Maps SDK for Android (MSA)** — renders the map
* **Directions API (DA)** — returns routes & polylines

### 1) Enable APIs

* Go to Google Cloud Console → **APIs & Services** → **Enable APIs and Services**
* Enable **Maps SDK for Android** and **Directions API**

### 2) Create API Keys

* Console → **APIs & Services → Credentials → Create credentials → API key**
* You can use one key for both, but **separate keys** are recommended

### 3) Add Keys to the Project

**Option A — Safer (recommended):** use Gradle & `.env` (see [Environment & Secrets](#-environment--secrets))

**Option B — Direct:**

* `AndroidManifest.xml`:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_MAPS_API_KEY"/>
```

* `lib/global/global_var.dart`:

```dart
const String directionKey = "YOUR_DIRECTIONS_API_KEY";
```

### 4) Test the Directions API

Paste in browser/Postman:

```
https://maps.googleapis.com/maps/api/directions/json?origin=37.7749,-122.4194&destination=37.7849,-122.4094&key=YOUR_DIRECTIONS_API_KEY
```

✅ You should get JSON with `routes[]` and `overview_polyline`

> If you see `REQUEST_DENIED`, check **key restrictions** and **billing**.

---

## 🔥 Firebase Setup

1. Go to Firebase Console → create a project

2. Add **Android app**

* Package name must match `applicationId`
* **Add SHA-1 & SHA-256** (Project settings → Your apps) for Google sign-in & secure auth flows
* Download `google-services.json` → place in `android/app/`

3. Gradle integration

**android/build.gradle**

```gradle
dependencies {
    classpath 'com.google.gms:google-services:4.4.2'
}
```

**android/app/build.gradle**

```gradle
plugins {
    id 'com.google.gms.google-services'
}
```

4. Enable needed products (Authentication, Realtime Database)

5. Realtime Database rules (starter example):

```json
{
  "rules": {
    ".read": "auth != null",
    ".write": "auth != null"
  }
}
```

> Adjust rules to your data model and security needs.

---

## 🔐 Environment & Secrets

**Why:** Avoid hardcoding keys in source control.

### Flutter (Dart side)

Add [`flutter_dotenv`](https://pub.dev/packages/flutter_dotenv) and create `.env`:

```
MAPS_API_KEY=xxxx
DIRECTIONS_API_KEY=yyyy
```

Load it in `main.dart`:

```dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: ".env");
  runApp(const MyApp());
}

final directionsKey = dotenv.env['DIRECTIONS_API_KEY'];
```

### Android (Manifest placeholder)

In `android/app/build.gradle`:

```gradle
def MAPS_API_KEY = project.findProperty('MAPS_API_KEY') ?: System.getenv('MAPS_API_KEY')

android {
    defaultConfig {
        manifestPlaceholders = [
            MAPS_API_KEY: MAPS_API_KEY ?: "CHANGE_ME"
        ]
    }
}
```

In your local `~/.gradle/gradle.properties` or project `local.properties` (ignored by git):

```
MAPS_API_KEY=xxxx
```

This injects `${MAPS_API_KEY}` into the Manifest meta-data.

---

## 🧩 Usage Notes

* When drawing polylines, either decode `overview_polyline.points` using a library like `google_polyline_algorithm` or `flutter_polyline_points`.
* Use `connectivity_plus` and `internet_connection_checker_plus` to reflect online/offline state in the UI.
* Consider throttling location updates to reduce battery drain.

**Polyline decode example (Dart, using google\_polyline\_algorithm):**

```dart
import 'package:google_polyline_algorithm/google_polyline_algorithm.dart';

List<List<double>> decodePath(String encoded) {
  final points = decodePolyline(encoded);
  return points.map((p) => [p[0].toDouble(), p[1].toDouble()]).toList();
}
```

---

## 🧰 Troubleshooting

* **Map is blank / gray**

  * Ensure Maps key is correct, not restricted incorrectly
  * On Android, device must have Google Play Services

* **`REQUEST_DENIED` from Directions API**

  * Billing enabled? API enabled? Key restricted to **Directions API**?
  * Are you calling from client side? Consider proxying via backend for security

* **`MissingPermissionException` when accessing location**

  * Add Manifest/Info.plist entries and request runtime permission

* **`This API project is not authorized to use this API`**

  * Check you’re using the right **project** and **key**

* **`myHash` debug certificate not recognized**

  * Add SHA-1/SHA-256 in Firebase → Android app settings

---

## 🧱 Tech Stack

* **Flutter**
* **Google Maps SDK for Android**
* **Google Directions API**
* **Firebase** (Auth, Realtime Database)
* **Packages**: `google_maps_flutter`, `connectivity_plus`, `internet_connection_checker_plus`, `google_fonts` *(optionally:* `geolocator`, `google_polyline_algorithm`, `flutter_dotenv`*)*



Perfect 👍 I’ll make you a **complete README.md in markdown** that you can copy-paste into your project. It will include:

* 📌 Project intro
* 🚀 Features
* 🛠️ Setup & installation
* 🔑 Google Maps & Directions API setup instructions
* 🔥 Firebase setup
* ▶️ How to run
* ❗ Troubleshooting
* 📜 License

Here’s the **ready-to-use README.md**:

---

````markdown
# 📍 Location Finder (Flutter + Google Maps + Firebase)

A Flutter application that integrates **Google Maps**, **Google Directions API**, and **Firebase** to provide **real-time location tracking, route drawing with polylines, and connectivity monitoring**.

---

## 🚀 Features
- 🗺️ Google Maps integration  
- 📡 Live location tracking  
- ➡️ Route drawing with polylines (Google Directions API)  
- 🔥 Firebase Authentication & Realtime Database  
- 🌐 Internet connectivity check (`connectivity_plus` + `internet_connection_checker_plus`)  
- 🎨 Modern UI 

---
## 📱 Screenshots


<img src="images/image1.jpeg" width="100" />
<img src="images/image2.jpeg" width="100" />
<img src="images/image3.jpeg" width="100" />
<img src="images/image4.jpeg" width="100" />
<img src="images/image5.jpeg" width="100" />
<img src="images/image6.jpeg" width="100" />
<img src="images/image7.jpeg" width="100" />
<img src="images/image8.jpeg" width="100" />
<img src="images/image9.jpeg" width="100" />


## 🛠️ Setup & Installation

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/location-finder.git
cd location-finder
````

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Configure Gradle

Update `android/gradle/wrapper/gradle-wrapper.properties`:

```
distributionUrl=https\://services.gradle.org/distributions/gradle-8.12-all.zip
```

---

## 🔑 Google Maps & Directions API Setup

This app uses two APIs:

* **Maps SDK for Android** → to display the map
* **Directions API** → to fetch route polylines

---

### Step 1: Enable APIs

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Create/select a project
3. Enable these APIs:

    * **Maps SDK for Android**
    * **Directions API**

---

### Step 2: Create API Keys

1. In **Google Cloud Console → Credentials → Create API Key**
2. Copy the generated key(s)

👉 You can use one key for both, but using **separate keys** for Maps and Directions is recommended.

---

### Step 3: Add Keys to Project

#### `AndroidManifest.xml` (Maps key)

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="YOUR_MAPS_API_KEY"/>
```

#### `lib/global/global_var.dart` (Directions key)

```dart

String directionKey = "YOUR_DIRECTIONS_API_KEY";
```

---

### Step 4: Test Directions API

Run this in Postman or browser:

```
https://maps.googleapis.com/maps/api/directions/json?origin=37.7749,-122.4194&destination=37.7849,-122.4094&key=YOUR_DIRECTIONS_API_KEY
```

✅ Success → returns JSON with `routes[]` and `overview_polyline`
⚠️ Error `"REQUEST_DENIED"` → Check API restrictions

---

### Step 5: Restrict Keys (for production)

In **Google Cloud Console → Credentials → Key restrictions**:

* **Maps SDK Key** → restrict to *Maps SDK for Android*
* **Directions Key** → restrict to *Directions API*

During testing, you may leave restrictions disabled.

---

## 🔥 Firebase Setup

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a Firebase project
3. Add your Android app (use package name from `AndroidManifest.xml`)
4. Download `google-services.json` → place it inside `android/app/`
5. Update Gradle:

#### `android/build.gradle`

```gradle
classpath 'com.google.gms:google-services:4.4.2'
```

#### `android/app/build.gradle`

```gradle
apply plugin: 'com.google.gms.google-services'
```

6. Enable Firebase services you need (Auth, Database, etc.)

---

## ▶️ Run the App

```bash
flutter run
```

---


## 📌 Tech Stack

* **Flutter**
* **Google Maps SDK for Android**
* **Google Directions API**
* **Firebase (Auth, Database)**
* **Packages**:

    * `google_maps_flutter`
    * `connectivity_plus`
    * `internet_connection_checker_plus`
    * `google_fonts`

---

## 📜 License

This project is licensed under the **MIT License**.

```

---

⚡ I can also add a **Postman API Testing Guide section** with an example JSON response, if you want to show developers how to verify that their Directions API works before connecting it to Flutter.  

👉 Do you want me to add that as well?
```

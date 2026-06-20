# 🚀 SpaceNews Core — Advanced International News Portal

Aplikasi berita antariksa berbasis Flutter dengan Firebase Authentication, Firestore, dan REST API.

---

## 📁 STRUKTUR PROYEK

```
spacenews/
├── lib/
│   ├── main.dart                    ← Entry point + Firebase init
│   ├── models/
│   │   └── article_model.dart       ← Model data artikel dari API
│   ├── services/
│   │   ├── auth_service.dart        ← Firebase Auth + SharedPreferences
│   │   ├── firestore_service.dart   ← Favorites & User Profile (Firestore)
│   │   └── news_service.dart        ← HTTP request ke SpaceFlight API
│   ├── utils/
│   │   └── app_theme.dart           ← Theme, warna, typography
│   ├── widgets/
│   │   ├── spacenews_logo.dart      ← Logo komponen reusable
│   │   ├── article_card.dart        ← Kartu berita reusable
│   │   └── custom_text_field.dart   ← Input field reusable
│   └── screens/
│       ├── splash_screen.dart       ← Splash 3 detik + session check
│       ├── welcome_screen.dart      ← Halaman sambutan setelah register
│       ├── home_screen.dart         ← Shell dengan BottomNavigationBar
│       ├── detail_screen.dart       ← Detail artikel + favorite toggle
│       ├── auth/
│       │   ├── register_screen.dart      ← Halaman daftar akun
│       │   ├── login_screen.dart         ← Halaman login
│       │   └── forgot_password_screen.dart ← Reset password via email
│       └── tabs/
│           ├── feed_tab.dart         ← Home: Banner headline + list berita
│           ├── favorite_tab.dart     ← Daftar favorit dari Firestore
│           ├── notification_tab.dart ← Feed notifikasi
│           └── profile_tab.dart      ← Profil user + logout
├── android/
│   ├── build.gradle                 ← Google Services plugin
│   └── app/
│       ├── build.gradle             ← Firebase BOM dependency
│       └── google-services.json     ← ⚠️ GANTI dengan file asli
├── pubspec.yaml                     ← Dependencies
└── README.md                        ← Panduan ini
```

---

## 🛠 CARA MENJALANKAN PROYEK

### 1. Buat Firebase Project
1. Buka https://console.firebase.google.com
2. Klik "Add project" → beri nama → lanjutkan
3. Di sidebar kiri: **Authentication** → Get Started → Enable Email/Password
4. Di sidebar kiri: **Firestore Database** → Create Database → Start in test mode

### 2. Tambahkan Aplikasi Android ke Firebase
1. Di Firebase Console → Project Settings → Add App → Android
2. Package name: `com.example.spacenews`
3. Download `google-services.json`
4. Taruh di `android/app/google-services.json` (ganti yang template)

### 3. Setup FlutterFire CLI
```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Di dalam folder proyek spacenews/
flutterfire configure

# Pilih project Firebase yang sudah dibuat
# Ini akan generate: lib/firebase_options.dart
```

### 4. Update main.dart
Setelah `flutterfire configure` berhasil, edit `lib/main.dart`:
```dart
import 'firebase_options.dart';  // ← Uncomment baris ini

// Lalu di dalam main():
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,  // ← Uncomment ini
);
// Hapus/comment: await Firebase.initializeApp(); yang kosong
```

### 5. Install Dependencies & Jalankan
```bash
cd spacenews
flutter pub get
flutter run
```

---

## 📐 ALUR APLIKASI

```
App Launch
    │
    ▼
SplashScreen (3 detik)
    │
    ├─ Sudah login (SharedPrefs) ──► HomeScreen
    │
    └─ Belum login ──► RegisterScreen
                           │
                     ┌─────┴──────────────┐
                     │                    │
              LoginScreen        [Daftar baru]
                     │                    │
              ForgotPassword     WelcomeScreen
                                          │
                                     HomeScreen
                                     (4 tab BottomNav)
                                          │
                         ┌────────────────┼──────────────────┐
                         │                │                  │
                      FeedTab      FavoriteTab         ProfileTab
                         │
                    DetailScreen
                    (+ Favorite toggle → Firestore)
```

---

## 🗄 STRUKTUR DATA FIRESTORE

```
users/
  {uid}/
    - uid: string
    - name: string
    - email: string
    - instagram: string
    - photoUrl: string
    - createdAt: timestamp
    
    favorites/
      {articleId}/
        - articleId: int
        - title: string
        - savedAt: timestamp
```

---

## 📦 DEPENDENCIES UTAMA

| Package | Fungsi |
|---|---|
| `firebase_auth` | Login, Register, Logout, Reset Password |
| `cloud_firestore` | Simpan favorites & profil user |
| `shared_preferences` | Session login lokal |
| `http` | Fetch artikel dari SpaceFlight API |
| `cached_network_image` | Load gambar dengan cache |
| `carousel_slider` | Banner headline berita |
| `shimmer` | Loading skeleton effect |
| `google_fonts` | Font Space Grotesk + Inter |

---

## 🎨 DESAIN

- **Tema**: Dark mode — deep space aesthetic
- **Warna primer**: Cosmic Blue (#3B82F6)
- **Warna aksen**: Starlight Gold (#F59E0B)
- **Font display**: Space Grotesk (judul)
- **Font body**: Inter (konten)
- **API**: https://api.spaceflightnewsapi.net/v4/articles/?limit=20

---

## ⚠️ CATATAN PENTING

- `google-services.json` di repo ini adalah **placeholder** — WAJIB diganti file asli
- Jalankan `flutterfire configure` dan uncomment kode di `main.dart`
- Atur Firestore Rules untuk production (jangan test mode selamanya)
- Minimal Android SDK: 21 (karena Firebase Auth requirement)

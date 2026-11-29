# 📰 News App

A Flutter news application that fetches the latest headlines and allows users to search for news articles using the [NewsAPI](https://newsapi.org/).

---

## ✨ Features

- 🗞️ Browse **Top Headlines** from around the world
- 🔍 **Search** for news articles by keyword
- 📄 **Article Details** screen with full content view
- 🌐 **Open articles** in browser via URL Launcher
- 🌍 **Localization** support (Easy Localization)
- 📱 **Responsive UI** with ScreenUtil & Google Fonts
- 🖼️ **Cached images** for smooth performance

---

## 📸 Screenshots



| ![SplashScreen](Screenshot_1795892723.png) |![HomeScreen](Screenshot_1795912251.png) | ![HomeScreenWithSearchFild](Screenshot_1795912309.png) | ![SearchScreen](Screenshot_1795912514.png) | ![DetailsScreen](Screenshot_1795912355.png)


---

## 🌍 Supported Languages

| Language | Code |
|---|---|
| English | `en` |
| Arabic | `ar` |

---

## 🛠️ Tech Stack

| Category | Technology |
|---|---|
| Framework | Flutter |
| State Management | flutter_bloc (Cubit) |
| Navigation | go_router |
| Networking | Dio + Pretty Dio Logger |
| Fonts | Google Fonts |
| UI Responsive | flutter_screenutil |
| Image Caching | cached_network_image |
| Localization | easy_localization |
| Date Formatting | intl |
| News Data | NewsAPI |

---

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── constants.dart
│   ├── networking/
│   │   ├── api_endpoints.dart
│   │   └── dio_helper.dart
│   ├── routing/
│   │   ├── app_routes.dart
│   │   └── router_generation_config.dart
│   └── styles/
│       ├── app_colors.dart
│       └── app_text_styles.dart
├── features/
│   └── home_screen/
│       ├── cubit/
│       │   ├── home_cubit.dart
│       │   └── home_state.dart
│       ├── details_screen/
│       │   └── details_screen.dart
│       ├── models/
│       │   └── top_headlines_model.dart
│       ├── repo/
│       │   └── home_repo.dart
│       ├── search_results_screen/
│       │   ├── service/
│       │   │   └── search_result_service.dart
│       │   └── widget/
│       │       ├── search_widget.dart
│       │       └── search_result_screen.dart
│       ├── services/
│       │   └── home_screen_services.dart
│       └── widgets/
│           ├── article_card_widget.dart
│           ├── custom_category_item_widget.dart
│           ├── top_headline_item_widget.dart
│           └── home_screen.dart
└── main.dart
```

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- A valid [NewsAPI](https://newsapi.org/) key

### Installation

1. **Clone the repository**

```bash
git clone https://github.com/A7-samie/News_app.git
cd News_app
```

2. **Install dependencies**

```bash
flutter pub get
```

3. **Add your API key**

In `lib/core/constants/constants.dart`:

```dart
const String newsApiKey = String.fromEnvironment('NEWS_API_KEY');
```

Then run the app with:

```bash
flutter run --dart-define=NEWS_API_KEY=your_api_key_here
```

> 🔒 **Never hardcode your API key in the source code.** Add `.env` to your `.gitignore`.

4. **Run the app**

```bash
flutter run
```

---

## 📦 Dependencies

```yaml
dependencies:
  cupertino_icons: ^1.0.8
  cached_network_image: ^3.4.1
  go_router: ^14.6.4
  google_fonts: ^6.2.1
  flutter_screenutil: ^5.9.3
  easy_localization: ^3.0.0
  dio: ^5.7.0
  pretty_dio_logger: ^1.4.0
  intl: ^0.20.3
  flutter_bloc: ^9.1.1
  url_launcher: ^6.3.1
```

---

## 🌐 API Reference

This app uses [NewsAPI.org](https://newsapi.org/).

| Endpoint | Description |
|---|---|
| `/v2/top-headlines` | Fetch top headlines |
| `/v2/everything` | Search articles by keyword |

> ⚠️ **Note:** The free tier of NewsAPI only works on `localhost`. For production builds, a paid plan is required.

---

## 💡 How It Works

The app fetches news data from **NewsAPI** using **Dio** as the HTTP client with **Pretty Dio Logger** for debugging. Articles are displayed using a clean feature-based architecture where **Cubit** handles all business logic separately from the UI. Navigation is managed by **go_router**, images are cached with **cached_network_image** for smooth performance, and the UI adapts to all screen sizes using **flutter_screenutil**. Localization is handled by **easy_localization** supporting both English and Arabic.

---

## 🔗 Repository

[https://github.com/A7-samie/News_app](https://github.com/A7-samie/News_app)

---

## 👨‍💻 Author

**A7-samie**
GitHub: [@A7-samie](https://github.com/A7-samie)

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
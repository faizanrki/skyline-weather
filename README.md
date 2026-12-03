
<div align="center">

# ☁️ Skyline Weather

### Modern Weather Forecast Application

A modern and user-friendly weather application built with
Flutter, Dart and SQLite. Get real-time weather updates,
explore seven-day forecasts and save weather records offline.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

</div>

---

## 📱 Application Screenshots

<div align="center">

| Home Page | Search Your City | Offline History |
|:---:|:---:|:---:|
| <img src="README/screenshots/Home_Page.jpeg" width="250"> | <img src="README/screenshots/Search_Your_City.jpeg" width="250"> | <img src="README/screenshots/Save_Offline.jpeg" width="250"> |

</div>

## 📖 About the Project

Skyline Weather is a Flutter-based mobile application
that provides real-time weather information through
a clean, modern and responsive interface.

The application integrates the Open-Meteo API to retrieve
weather information and uses SQLite to store saved weather
records for offline access.

## ✨ Key Features

- Live weather updates
- Worldwide city search
- Seven-day weather forecast
- Current and feels-like temperature
- Humidity and wind speed information
- Dynamic weather icons
- Modern dark-themed user interface
- SQLite local database
- Offline weather history
- CRUD database operations
- Input validation and error handling
- Automated test cases

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Mobile application framework |
| Dart | Programming language |
| SQLite | Local database storage |
| sqflite | Database integration |
| HTTP | API communication |
| Open-Meteo | Weather data provider |
| Material Design 3 | User interface |
| Flutter Test | Automated testing |

## 🗄️ SQLite Database

The application uses SQLite to store and manage weather
records locally.

| Operation | Functionality |
|---|---|
| Create | Save new weather records |
| Read | Display saved weather history |
| Update | Modify existing records |
| Delete | Remove saved records |

Previously saved weather records can be accessed without
an internet connection.

## 📂 Project Structure

```text
skyline-weather/
│
├── android/
├── lib/
│   ├── main.dart
│   ├── database_helper.dart
│   ├── history_screen.dart
│   └── weather_service.dart
│
├── test/
│   ├── database_test.dart
│   ├── weather_test.dart
│   └── widget_test.dart
│
├── README/
│   └── screenshots/
│       ├── Home_Page.jpeg
│       ├── Search_Your_City.jpeg
│       └── Save_Offline.jpeg
│
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## ⚙️ Getting Started

### Prerequisites

- Flutter SDK
- Android Studio or Visual Studio Code
- Android emulator or physical Android device
- Internet connection for live weather updates

### Installation

Clone the repository:

```bash
git clone https://github.com/faizanrki/skyline-weather.git
```

Navigate to the project directory:

```bash
cd skyline-weather
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

## 🧪 Testing

The project includes unit tests, widget tests and
database tests covering:

- API response parsing
- Weather condition mapping
- City search validation
- Error handling
- User interface rendering
- SQLite database operations

Run static analysis:

```bash
flutter analyze
```

Run automated tests:

```bash
flutter test
```

## 🌐 API Integration

Weather data is provided by the Open-Meteo API.

- Website: https://open-meteo.com/
- API Key: Not required for the free public API
- Response Format: JSON

## 🚀 Future Improvements

- Automatic location detection
- Hourly weather forecasts
- Weather notifications
- Favorite cities
- Light and dark theme switching
- Celsius and Fahrenheit conversion

## 👨‍💻 Developer

**Faizan RKI**

Software Engineering Student

[![GitHub](https://img.shields.io/badge/GitHub-FaizanRKI-181717?style=for-the-badge&logo=github)](https://github.com/faizanrki)

---

<div align="center">

**Skyline Weather**

Built with Flutter, Dart and SQLite.

⭐ If you like this project, consider starring the repository.

</div>

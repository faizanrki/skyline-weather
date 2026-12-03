
<div align="center">

# ☁️ Skyline Weather

### Modern Weather Forecast Application

A modern, lightweight and user-friendly weather application
built with Flutter, Dart and SQLite. Explore live weather
conditions, seven-day forecasts and offline weather history.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![SQLite](https://img.shields.io/badge/SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

</div>

---

## 📱 Application Screenshots

| Home Page | Search Your City | Offline History |
|:---:|:---:|:---:|
| <img src="./Home_Page.jpeg" width="250" alt="Home Page"> | <img src="./Search_Your_City.jpeg" width="250" alt="City Search"> | <img src="./Save_Offline.jpeg" width="250" alt="Offline History"> |

---

## 📖 About the Project

Skyline Weather is a Flutter-based mobile application
designed to provide real-time weather information through
a modern, clean and responsive user interface.

The application integrates the Open-Meteo API to retrieve
live weather information and uses SQLite to store weather
records locally for offline access.

This project demonstrates mobile application development,
REST API integration, local database management and
automated software testing.

## ✨ Key Features

- Real-time weather updates
- Worldwide city search
- Seven-day weather forecast
- Current temperature
- Feels-like temperature
- Humidity and wind speed
- Dynamic weather icons
- Modern dark-themed interface
- Responsive application design
- SQLite local database
- Offline weather history
- CRUD database operations
- Input validation
- Loading indicators
- API error handling
- Automated test cases

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Mobile application development |
| Dart | Programming language |
| SQLite | Local database storage |
| sqflite | Database integration |
| HTTP | API communication |
| Open-Meteo | Weather data provider |
| Material Design 3 | User interface |
| Flutter Test | Automated testing |

## 🗄️ SQLite Database

Skyline Weather uses SQLite to store and manage saved
weather records directly on the user's device.

### CRUD Operations

| Operation | Functionality |
|---|---|
| Create | Save new weather records |
| Read | Retrieve saved weather records |
| Update | Modify existing records |
| Delete | Remove saved weather records |

Previously saved weather information remains accessible
without an internet connection.

## 📂 Project Structure

```text
skyline-weather/
│
├── android/
│
├── lib/
│   ├── main.dart
│   ├── database_helper.dart
│   ├── history_screen.dart
│   └── weather_service.dart
│
├── Screenshots/
│   ├── Home_Page.jpeg
│   ├── Search_Your_City.jpeg
│   ├── Save_Offline.jpeg
│   └── Readme.md
│
├── test/
│   ├── database_test.dart
│   ├── weather_test.dart
│   └── widget_test.dart
│
├── .gitignore
├── analysis_options.yaml
├── pubspec.yaml
├── pubspec.lock
└── README.md
```

## 📄 Source Code Overview

| File | Description |
|---|---|
| main.dart | Main application and weather dashboard |
| database_helper.dart | SQLite database operations |
| history_screen.dart | Saved weather history interface |
| weather_service.dart | Weather API integration |
| database_test.dart | Database operation tests |
| weather_test.dart | Weather functionality tests |
| widget_test.dart | User interface tests |

## 🔄 Application Workflow

```mermaid
flowchart TD
    A[Launch Application] --> B[Search City]
    B --> C[Open-Meteo API]
    C --> D[Fetch Weather Data]
    D --> E[Display Weather Dashboard]
    E --> F[Seven-Day Forecast]
    E --> G[Save Weather Record]
    G --> H[SQLite Database]
    H --> I[Offline Weather History]
    I --> J[Manage Saved Records]
```

## ⚙️ Getting Started

### Prerequisites

- Flutter SDK
- Android Studio or Visual Studio Code
- Android emulator or physical Android device
- Internet connection for live weather updates

### Step 1: Clone the Repository

```bash
git clone https://github.com/faizanrki/skyline-weather.git
```

### Step 2: Navigate to the Project

```bash
cd skyline-weather
```

### Step 3: Install Dependencies

```bash
flutter pub get
```

### Step 4: Run the Application

```bash
flutter run
```

## 🧪 Application Testing

The project includes automated unit, widget and database
tests to evaluate application functionality.

| Test Category | Description |
|---|---|
| Unit Testing | Weather data and API response parsing |
| Widget Testing | User interface components |
| Database Testing | SQLite CRUD operations |
| Input Validation | Empty and invalid city inputs |
| Error Handling | API and network error scenarios |

### Run Static Code Analysis

```bash
flutter analyze
```

### Run Automated Tests

```bash
flutter test
```

## 🌐 Weather API Integration

Weather information is provided by the Open-Meteo API.

| API Information | Details |
|---|---|
| Provider | Open-Meteo |
| API Key | Not required for the free public API |
| Response Format | JSON |
| Weather Forecast | Seven days |
| Website | https://open-meteo.com/ |

## 🎯 Project Objectives

- Understand Flutter mobile application development.
- Learn Dart programming fundamentals.
- Implement REST API integration.
- Perform SQLite database operations.
- Develop modern and responsive user interfaces.
- Understand automated software testing.
- Provide offline access to saved information.

## 🚀 Future Improvements

- Automatic GPS location detection
- Hourly weather forecasts
- Weather alerts and notifications
- Favorite cities
- Light and dark theme switching
- Celsius and Fahrenheit conversion
- Interactive weather maps
- Home screen weather widgets

## 👨‍💻 Developer

<div align="center">

### Faizan RKI

Software Engineering Student

[![GitHub](https://img.shields.io/badge/GitHub-FaizanRKI-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/faizanrki)

</div>

---

<div align="center">

### ☁️ Skyline Weather

Built with Flutter, Dart and SQLite.

⭐ If you find this project useful, consider starring the repository.

</div>

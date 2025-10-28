# 🎮 Vyro Analytics - Mobile Legends Analytics App

A modern, feature-rich Mobile Legends analytics application built with Flutter. Track your performance, analyze heroes, and improve your gameplay with beautiful visualizations and comprehensive statistics.

## ✨ Features

### 📊 Dashboard

- **Overall Statistics**: View your complete gaming profile at a glance
- **Performance Chart**: Track your K/D/A trends across recent matches
- **Recent Matches**: Quick overview of your latest games with detailed stats
- **Real-time KDA Tracking**: Monitor your kills, deaths, and assists

### 🦸 Heroes Section

- **Hero Database**: Browse through popular Mobile Legends heroes
- **Filter by Role**: Sort heroes by Assassin, Mage, Fighter, Marksman, Tank, and Support
- **Tier Rankings**: See hero rankings (S+, S, A, B tiers)
- **Win Rate Analysis**: View win rate, pick rate, and ban rate for each hero
- **Beautiful Hero Cards**: Modern card design with gradient accents

### 👤 Profile

- **Player Statistics**: Comprehensive view of your gaming stats
- **Rank Display**: Show off your current rank and stars
- **MVP Count**: Track your MVP achievements
- **Performance Breakdown**: Detailed K/D/A statistics
- **Win/Loss Ratio**: Monitor your competitive progress

## 🎨 Modern Design

- **Dark Theme**: Eye-friendly dark mode with vibrant accent colors
- **Gradient Accents**: Beautiful color gradients throughout the UI
- **Custom Icons**: Intuitive iconography for easy navigation
- **Smooth Animations**: Fluid transitions and interactions
- **Responsive Layout**: Optimized for various screen sizes

## 🏗️ Architecture

This app follows modern Flutter best practices:

### State Management

- **Riverpod**: Modern, compile-safe state management solution
- **Provider Pattern**: Clean separation of business logic and UI

### Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/                   # Data models
│   ├── hero.dart
│   ├── match.dart
│   └── player_stats.dart
├── providers/                # Riverpod providers
│   ├── heroes_provider.dart
│   ├── matches_provider.dart
│   └── stats_provider.dart
├── screens/                  # Main screens
│   ├── home_screen.dart
│   ├── heroes_screen.dart
│   └── profile_screen.dart
├── widgets/                  # Reusable widgets
│   ├── hero_card.dart
│   ├── performance_chart.dart
│   ├── recent_matches_list.dart
│   └── stats_overview_card.dart
└── theme/                    # App theming
    └── app_theme.dart
```

## 📦 Dependencies

- **flutter_riverpod**: State management
- **google_fonts**: Custom typography (Inter font family)
- **fl_chart**: Beautiful charts and graphs
- **shimmer**: Loading animations
- **intl**: Date formatting
- **uuid**: Unique ID generation

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.7.2 or higher)
- Dart SDK
- Android Studio / VS Code with Flutter extensions

### Installation

1. Navigate to the project directory:

```bash
cd vyro_analytics
```

2. Install dependencies:

```bash
flutter pub get
```

3. Run the app:

```bash
flutter run
```

## 🎯 Roadmap

Future enhancements planned:

- [ ] Real API integration with Mobile Legends data
- [ ] Match history with pagination
- [ ] Hero detail screens with abilities and counters
- [ ] Team composition analyzer
- [ ] Build recommendations
- [ ] Friend comparison
- [ ] Push notifications for updates
- [ ] Cloud sync across devices

## 🛠️ Built With

- **Flutter** - UI framework
- **Riverpod** - State management
- **FL Chart** - Data visualization
- **Google Fonts** - Typography

## 🤝 Contributing

Contributions are welcome! Feel free to:

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

This project is for educational and personal use.

## 🙏 Acknowledgments

- Mobile Legends: Bang Bang for inspiration
- Flutter community for amazing packages
- All contributors and testers

---

**Note**: This is a demo application with mock data. For production use, integrate with official Mobile Legends APIs or authorized third-party services.

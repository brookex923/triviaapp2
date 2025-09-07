# Trivia Game iOS App

A simple full-stack-style trivia game built with SwiftUI and MVVM architecture. Users can select categories and difficulty levels, play 5-question games, and view detailed score summaries.

## Features

- **30 Hardcoded Questions**: Diverse questions across 5 categories (Science, History, Sports, Pop Culture, Tech) with 3 difficulty levels
- **Category & Difficulty Selection**: Filter questions by category and/or difficulty
- **5 Questions Per Game**: Each game consists of 5 randomly selected questions
- **Question Shuffling**: Options are shuffled for each question to prevent memorization
- **Score Summary**: Detailed results showing correct/incorrect answers with explanations
- **Play Again**: Reshuffle questions and start a new game with the same settings
- **Modern UI**: Clean SwiftUI interface with haptic feedback and accessibility support
- **Unit Tests**: Comprehensive test coverage for all major components

## Technical Specifications

- **Platform**: iOS 17+
- **Language**: Swift 5.9+
- **Framework**: SwiftUI
- **Architecture**: MVVM
- **Dependencies**: None (pure Swift)

## Project Structure

```
TriviaGame/
├── Models/
│   ├── Question.swift
│   └── GameModels.swift
├── Data/
│   └── questions.json
├── Services/
│   ├── QuestionRepository.swift
│   └── GameEngine.swift
├── ViewModels/
│   ├── SettingsViewModel.swift
│   └── GameViewModel.swift
├── Views/
│   ├── HomeView.swift
│   ├── QuizView.swift
│   ├── SummaryView.swift
│   └── Components/
│       ├── PrimaryButton.swift
│       ├── OptionRow.swift
│       └── TagChip.swift
├── Utilities/
│   └── Array+Sample.swift
└── TriviaGameApp.swift
```

## Setup Instructions

1. **Open in Xcode**: Open `TriviaGame.xcodeproj` in Xcode 15.0 or later
2. **Select Target**: Choose your target device or simulator
3. **Build & Run**: Press Cmd+R to build and run the app
4. **Run Tests**: Press Cmd+U to run the unit tests

## Game Flow

1. **Home Screen**: Select category and difficulty preferences
2. **Start Game**: Tap "Start Game" to begin with 5 random questions
3. **Answer Questions**: Select your answer for each question
4. **View Results**: See your score and detailed breakdown
5. **Play Again**: Reshuffle questions and start a new game

## Key Components

### Data Models
- `Question`: Represents a trivia question with options, correct answer, category, and difficulty
- `Difficulty`: Enum for easy, medium, hard difficulty levels
- `Score`: Tracks correct answers and percentage
- `SummaryItem`: Detailed result for each question

### Services
- `QuestionRepository`: Manages question data and filtering
- `GameEngine`: Handles game logic, question selection, and scoring

### ViewModels
- `SettingsViewModel`: Manages category and difficulty selection
- `GameViewModel`: Controls game state, navigation, and user interactions

### Views
- `HomeView`: Category and difficulty selection
- `QuizView`: Question display and answer selection
- `SummaryView`: Score display and detailed results

## Testing

The project includes comprehensive unit tests covering:
- Question loading and filtering
- Game engine functionality
- ViewModel state management
- Score calculation
- Question shuffling

Run tests with: `Cmd+U` in Xcode

## Accessibility

The app includes VoiceOver support and Dynamic Type compatibility:
- Proper accessibility labels for all interactive elements
- Semantic grouping for screen readers
- Support for larger text sizes

## Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## License

This project is created for educational purposes.

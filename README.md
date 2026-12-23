# BMI Calculator

A two-screen Flutter app that calculates Body Mass Index from height and weight, then shows the result with a category.

> Course project: I built this while working through The App Brewery's Flutter course, starting from their BMI Calculator starter project.

## Features

- Height slider from 100 to 216 cm
- Plus and minus buttons for weight and age, with press and hold to change values quickly
- Selectable gender cards
- Results screen with the BMI to one decimal place and a color-coded category

## How it works

| File | What it does |
| --- | --- |
| `lib/main.dart` | Starts the app with a dark theme |
| `lib/input_page.dart` | Input screen, press-and-hold timer, BMI formula and reusable card and button widgets |
| `lib/result_page.dart` | Turns the BMI value into a category, message and color |

BMI is weight in kilograms divided by height in meters squared.

## Built with

Flutter, Dart, Font Awesome icons

## Running it

Install [Flutter](https://docs.flutter.dev/get-started/install), then run:

```bash
flutter pub get
flutter run
```

## Limitations and next steps

- Age and gender can be selected but do not affect the result, because the standard adult BMI formula does not use them
- Move the BMI formula out of the screen and into its own class so it can be tested
- Add unit tests for the category boundaries
- Add pounds and inches

This app is a learning project and does not give medical advice.

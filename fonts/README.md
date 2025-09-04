# Roboto Fonts

This directory contains placeholder files for Roboto fonts. To use the actual fonts, you need to download them from Google Fonts.

## Download Instructions

1. **Visit Google Fonts**: Go to https://fonts.google.com/specimen/Roboto
2. **Download Fonts**: Download the following font files:
   - Roboto-Light.ttf (weight: 300)
   - Roboto-Regular.ttf (weight: 400)
   - Roboto-Medium.ttf (weight: 500)
   - Roboto-Bold.ttf (weight: 700)

## Alternative Download Methods

### Method 1: Direct Download
- Visit: https://github.com/google/fonts/tree/main/apache/roboto
- Download the TTF files from the `static` folder

### Method 2: Using Google Fonts CSS
- Add this to your HTML: `<link href="https://fonts.googleapis.com/css2?family=Roboto:wght@300;400;500;700&display=swap" rel="stylesheet">`

### Method 3: Using Flutter Google Fonts Package
- Add `google_fonts: ^6.1.0` to your pubspec.yaml
- Use `GoogleFonts.roboto()` in your Text widgets

## File Structure
```
fonts/
├── README.md
├── Roboto-Light.ttf      (weight: 300)
├── Roboto-Regular.ttf    (weight: 400)
├── Roboto-Medium.ttf     (weight: 500)
└── Roboto-Bold.ttf       (weight: 700)
```

## Usage in Flutter
Once you have the actual TTF files, the fonts will automatically be used throughout your app since they're configured in:
- `pubspec.yaml` (font declarations)
- `lib/app/theme.dart` (fontFamily: 'Roboto')

## Note
The current placeholder files will cause compilation errors. Replace them with actual TTF files before building your app.

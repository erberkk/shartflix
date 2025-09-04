# Assets Directory

This directory contains all the static assets for the Shartflix app.

## Required Assets

### Splash Screen Images
Place the following files in `assets/images/`:

- `splash_logo.png` - Main splash screen logo (512x512px recommended)
- `splash_logo_dark.png` - Dark theme splash screen logo (512x512px recommended)

### App Icons
Place the following files in `assets/icons/`:

- `app_icon.png` - Main app icon (1024x1024px)
- `app_icon_foreground.png` - Adaptive icon foreground (432x432px with 108px padding)

## Generating Assets

After adding the required image files, run these commands:

```bash
# Generate splash screens
flutter pub run flutter_native_splash:create

# Generate app icons
flutter pub run flutter_launcher_icons:main
```

## Asset Guidelines

### Splash Screen
- Use a simple, recognizable logo
- Ensure good contrast on both light and dark backgrounds
- Keep the design minimal for fast loading

### App Icon
- Follow platform-specific guidelines (Material Design for Android, Human Interface Guidelines for iOS)
- Ensure the icon is recognizable at small sizes
- Use consistent branding with your app

### File Formats
- PNG format is recommended for all assets
- Use high-resolution images to support various screen densities
- Optimize file sizes for better app performance

## Example Commands

```bash
# Install dependencies
flutter pub get

# Generate splash screen
flutter pub run flutter_native_splash:create

# Generate launcher icons
flutter pub run flutter_launcher_icons:main

# Clean and rebuild
flutter clean
flutter pub get
```

## Notes

- The current configuration uses black (#000000) as the splash screen background color
- Dark theme also uses black (#000000) background
- Assets should be optimized for production use
- Consider using vector graphics (SVG) for scalable icons where possible

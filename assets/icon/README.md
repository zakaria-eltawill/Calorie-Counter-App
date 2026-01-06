# App Icon Setup

The launcher icon for Calorie Counter is configured and ready to use.

## Current Configuration

- **Icon File**: `lib/assets/launcher_icon.jpg`
- **Design**: Red apple with white heartbeat/ECG line
- **Style**: Rounded square border (matches other Android apps)
- **Background**: White (#FFFFFF) for adaptive icon

## Icon Generation

The icon has been configured in `pubspec.yaml`. To regenerate icons:

```bash
flutter pub get
flutter pub run flutter_launcher_icons
```

## Adaptive Icon Setup

The app uses Android adaptive icons with:
- **Foreground**: Apple icon with heartbeat line
- **Background**: White color for rounded square border
- **Configuration**: Automatic rounded square shape matching device style

The icon will automatically adapt to the device's icon shape (typically rounded square on modern Android devices).


# streaklet

A small mobile habit tracker. One habit per row, tap to mark today done.
Long-press to delete.

```
┌──────────────────────────────────────────┐
│ ✓  morning walk                          │
│    ▣▣·▣▣▣▣           5 d                 │
├──────────────────────────────────────────┤
│ ○  stretch                               │
│    ····▣▣·           0 d                 │
└──────────────────────────────────────────┘
```

The strip below each habit is the last 7 days, oldest to newest. Built
with Flutter + sqflite, offline-only, no analytics.

## Build

```bash
flutter pub get
flutter run -d <device>
```

## Streak rules

The current streak is forgiving by exactly one day: if you haven't marked
today yet but you did yesterday, the count still includes yesterday.
Skip 24+ hours after that and it resets.

## License

MIT.

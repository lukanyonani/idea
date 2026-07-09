# I D E A

A dark-themed, multimodal thought-capture app built with Flutter and Riverpod. IDEA lets you jot, record, photograph, or film a fleeting thought the moment it happens, then organize captures into connected "threads" on a mind-map-style canvas.

## Concept

- **Capture** — quick-entry hub for text, audio, photo, and video "sparks"
- **Canvas** — mind-map view for linking related sparks into threads, with a focus mode and mood-based clustering
- **Vault** — searchable, filterable library of past captures with a weekly highlights view
- **Insights** — trends and reflections drawn from your capture history
- **Settings** — theme ("Mood Lab"), focus modes, and privacy controls

Full product/design rationale lives in [`APPDESIGN.md`](APPDESIGN.md).

## Architecture

Riverpod + MVVM, organized by feature:

```
lib/src/
  app/            # theme, router, shared widgets
  features/
    onboarding/
    capture/
    canvas/
    vault/
    insights/
    settings/
```

Each feature follows `view/` + `viewmodel/` + `providers/` separation.

## Getting started

```bash
flutter pub get
flutter run
```

Originally scaffolded with [FlutLab](https://flutlab.io).

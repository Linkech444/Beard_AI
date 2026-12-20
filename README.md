# BEARD AI

An Android beard analysis and shaving assistant focused on practical guidance, privacy, and reliable results.

## Project direction

- **Platform:** Android
- **App stack:** Flutter and Dart
- **AI approach:** Hybrid, on-device first
- **Offline support:** Core features must work without an internet connection
- **Cloud AI:** Optional only; the user must explicitly consent before any facial image is uploaded
- **Development principle:** Prefer free and open-source tools; add dependencies and services only when needed

## Planned capabilities

1. Face detection and facial landmark analysis.
2. Beard, moustache, and sideburn region analysis using a dedicated segmentation model.
3. Beard coverage and density estimates, with uncertainty shown when image quality is insufficient.
4. Face-shape and proportion analysis.
5. Beard-style recommendations with explanations.
6. Beard-style preview and guided trimming-line overlays.
7. Step-by-step shaving guidance.

These are product goals, not claims that the features are already implemented.

## Current status

The repository is at the documentation and project-planning stage. No working application implementation has yet been verified in this repository.

See [PROJECT_SPEC.md](PROJECT_SPEC.md) for requirements and [PROJECT_STATUS.md](PROJECT_STATUS.md) for verified progress.

## Privacy principles

- Process facial images on the device by default.
- Do not upload images unless the user chooses an optional cloud feature and gives clear consent.
- Explain what will be sent and why before upload.
- Do not retain cloud-uploaded images longer than required for the requested operation.
- Do not describe appearance analysis as medical advice or guaranteed measurement.

## Development

The initial development environment and build workflow have not yet been configured. Do not assume that CI, cloud builds, model hosting, or backend services are available.


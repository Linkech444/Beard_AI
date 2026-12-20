# BEARD AI — Product and Technical Specification

**Status:** Initial baseline. Requirements may be refined as implementation proceeds.

## 1. Product purpose

BEARD AI is an Android assistant that helps users understand their beard coverage, explore suitable beard styles, and follow clearer shaving and trimming guidance.

The app must communicate that image-based results are estimates. It must not promise perfect measurements or guaranteed outcomes.

## 2. Confirmed product constraints

- Android first.
- Flutter and Dart.
- Hybrid AI with on-device processing as the default.
- Core functionality must be usable offline.
- Cloud AI is optional and must never receive a facial image without explicit user consent.
- Prefer free and open-source components.
- Keep the development workflow lightweight because available local disk space is limited.

## 3. Functional requirements

### F1 — Image capture and input
- Allow the user to capture a face image or select an image from the device.
- Provide basic guidance for lighting, framing, and face position.
- Let the user review and retake an image before analysis.
- Handle camera and photo permissions clearly.

### F2 — Face and landmark analysis
- Detect whether a usable face is present.
- Estimate facial landmarks needed for face geometry and overlay placement.
- Handle unsupported poses and poor-quality images with a clear retry message.
- Do not treat landmarks as beard-hair detection.

### F3 — Beard-region analysis
- Identify beard-related regions such as moustache, chin, jaw, cheeks, and sideburns.
- Use a dedicated segmentation model or validated alternative; landmarks alone are insufficient.
- Estimate coverage or density only when the model and image quality support it.
- Show uncertainty and avoid unsupported precision.

### F4 — Face-shape analysis
- Estimate face proportions from valid landmarks.
- Present the result as an approximate classification, not a definitive biological measurement.
- Explain which visible proportions contributed to the estimate.

### F5 — Style recommendations
- Recommend beard styles using available face-shape and beard-coverage information.
- Explain the reason for each recommendation.
- Allow user preferences to influence recommendations.
- Do not recommend a style based on missing or unreliable analysis data.

### F6 — Beard preview
- Provide a visual preview of selected beard styles.
- Clearly distinguish a simulated preview from a prediction of the user's exact appearance.
- Preserve the user's original image and allow the preview to be cleared.

### F7 — Trimming and shaving guidance
- Display suggested cheek and neckline guides as adjustable overlays.
- Provide step-by-step instructions and optional trimmer-guard suggestions.
- Make clear that guides are recommendations, not guaranteed safe cutting boundaries.
- The first version may use static overlays; real-time mistake detection is not an MVP requirement.

### F8 — Optional cloud features
- Cloud processing is disabled unless the user chooses to use it.
- Before upload, explain what image/data will be sent and the purpose.
- Obtain explicit consent for each relevant upload flow.
- Provide a way to cancel before upload.
- Do not make core offline features depend on cloud availability.

## 4. Non-functional requirements

### Privacy and security
- Local processing and local storage by default.
- Request only permissions needed for a feature.
- Do not include facial images, biometric templates, credentials, or API secrets in logs or source control.
- Use secure transport for any future cloud communication.
- Define retention and deletion behavior before enabling cloud image storage.

### Reliability and usability
- Explain low-confidence or failed analysis.
- Support retaking an image.
- Keep the interface understandable to non-technical users.
- Avoid presenting estimates as facts.

### Performance and resource use
- Prefer compact models suitable for Android devices.
- Measure model size, memory use, and inference time on target devices.
- Avoid adding a backend, database, or large dependency unless a concrete requirement needs it.

## 5. Initial technical direction

The following is a direction, not a commitment to specific packages until compatibility is checked:

- **App:** Flutter / Dart.
- **Camera:** Flutter camera integration compatible with Android.
- **Face landmarks:** A maintained Android-compatible face-landmark solution.
- **Beard segmentation:** A separate model to be trained or evaluated using appropriately licensed, annotated data.
- **On-device inference:** Select a maintained mobile inference runtime after validating model compatibility.
- **Training:** Python and PyTorch in a hosted notebook environment if available; free GPU availability is not guaranteed.
- **Cloud:** No backend is required for the initial offline foundation. Choose cloud infrastructure only when an approved feature needs it.

Do not add MediaPipe, LiteRT, OpenCV, FastAPI, a database, or other packages solely because they appear in an early proposal. Validate current maintenance, platform support, licensing, model compatibility, and storage impact first.

## 6. MVP scope

Build in this order:

1. Flutter project foundation and navigation.
2. Image capture/import and image-quality guidance.
3. Face detection and landmark visualization.
4. Beard segmentation feasibility test and evaluation.
5. Basic coverage analysis with confidence/limitations.
6. Face-shape estimate and explainable style recommendations.
7. Static beard preview and adjustable trimming guides.
8. Privacy review, device testing, and release preparation.

A feature is not complete merely because its screen or UI exists. AI features require working inference and appropriate evaluation.

## 7. Later possibilities — not MVP commitments

- Real-time camera guidance and mistake detection.
- Growth-direction analysis.
- Progress photos and reminders.
- Optional account sync or cloud model inference.
- Barber-oriented workflow.

These require separate feasibility, privacy, and validation decisions.

## 8. Validation and acceptance

For each feature:
- Define expected inputs and outputs.
- Test normal, poor-lighting, varied-pose, and failure cases where relevant.
- Record device and model constraints.
- Evaluate AI output on representative data before describing it as reliable.
- Document known limitations.

## 9. Open technical decisions

- Which face-landmark implementation is currently maintained and practical for Flutter/Android?
- Which on-device inference runtime best fits the chosen model and target devices?
- What annotated beard dataset can be used legally, and what are its demographic and image-quality limitations?
- Which Android devices and minimum OS version will be supported?
- Which cloud features, if any, are worth their cost and privacy impact?

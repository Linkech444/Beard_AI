# BEARD AI — Development Instructions

## Source of truth
Before starting a task, read:
- `PROJECT_SPEC.md` for product requirements and architecture.
- `PROJECT_STATUS.md` for verified progress and current blockers.
- `README.md` for the public project overview.

If these files conflict, stop and report the conflict instead of guessing.

## Confirmed direction
- Android application built with Flutter and Dart.
- Hybrid AI architecture, on-device first.
- Core functionality must work offline.
- Cloud AI is optional and requires explicit, informed user consent before facial images are uploaded.
- Prefer free and open-source tools.
- Keep local storage use low; the user's available local disk space is limited (approximately 1.5 GB at project start).

## Engineering rules
1. Implement only the requested task.
2. Inspect relevant files before editing.
3. Preserve working features and avoid unrelated rewrites.
4. Avoid unnecessary dependencies, services, and infrastructure.
5. Never claim a feature works unless its implementation and relevant tests provide evidence.
6. Never replace a real AI capability with fabricated or random results.
7. Clearly label estimates, uncertainty, and unsupported cases.
8. Keep facial-image processing local by default.
9. Never upload facial images without explicit user action and consent.
10. Add tests for changed behavior where practical.
11. Do not add secrets, API keys, or private user data to the repository.
12. Update `PROJECT_STATUS.md` after a task is completed, distinguishing implemented, tested, unverified, and planned work.

## AI-specific constraints
- Face landmarks locate facial geometry; they do not identify individual beard hairs or measure beard density by themselves.
- Beard coverage analysis requires a separate beard-region segmentation approach and suitable annotated training/evaluation data.
- Do not claim reliable density, growth-direction, skin, or trimming-error detection until validated against representative images.
- If image quality, lighting, pose, or occlusion makes a result unreliable, say so rather than guessing.

## Token and resource efficiency
- Keep explanations concise.
- Read only files relevant to the task.
- Do not print entire files unless requested.
- Prefer small, reviewable changes.
- Avoid large local downloads and heavyweight toolchains unless necessary.
- Do not assume free cloud GPU or CI capacity is always available.

## Completion checklist
A task is complete only when:
- The requested implementation or documentation change is finished.
- Relevant checks/tests have been run, or the reason they could not be run is stated.
- No unrelated files were changed.
- Known limitations and remaining blockers are documented.

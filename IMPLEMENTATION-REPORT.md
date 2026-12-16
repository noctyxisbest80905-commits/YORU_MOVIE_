# Yoru safety, interface and iOS handoff

**Status: development prototype. Not cleared as a clean/sanitized release.** Do not distribute it as safe for children or as guaranteed free of adult content.

## Safety audit and changes

- The shared generated Java, Python and JavaScript keyword policy now also rejects the phrases `ecchi` and `anime edition` in searchable text. Existing category checks already rejected an exact Ecchi genre. This is a conservative block and can hide harmless matches.
- Desktop and Android search/discovery gates verify provider details, reject unverified results and filter playback/release metadata. These controls depend on provider metadata; poster images and video are not visually classified. A mislabeled result, image or stream can still be unsafe. Offline index coverage is incomplete. A keyword block is not a guarantee of safety.
- **Critical remaining gap:** the Rust TUI and Rust library, including direct service calls, do not enforce the Python/Java ContentGate. Direct use of the desktop bridge bypasses its Python gate. Do not run or ship the TUI or invoke the Rust service directly as a sanitized product. A shared native safety boundary is needed before this requirement can be called complete.
- Existing desktop/Android favorites and history outside Kids Mode use local metadata checks rather than verifying all stored entries before listing; nested related items may be locally checked rather than fully verified. These paths are additional leak risks. Android download and other native paths require a full end-to-end audit. Do not treat mock tests as proof of universal enforcement.
- Desktop Kids Mode is opt-in; checked provider genres must all be exactly Action, Comedy or Fantasy, and missing/unknown genres fail closed. It rechecks cached details and suppresses related lists. History/favorites without a directly verifiable ID may be omitted. No parental PIN, age-rating determination or image/video classification is supplied. **Kids Mode is not implemented on Android, TV, TUI or iOS.**
- Update the shared policy by editing `safety/policy.json` then running `python safety/generate.py`; see `safety/README.md`. Changes can overblock innocent content. The bundled precompiled Android shared libraries and local SDK path were removed; rebuild native libraries using the project Android build instructions. Existing release workflows have not been audited for old artifacts.

## Interface

The existing code already contained card rows and a responsive layout; this is an incremental refresh, not a from-scratch replacement. It adds blurred poster atmosphere, clear poster focus and reduced-motion handling on desktop and Android. Desktop settings adds a Kids Mode checkbox. Android retains its existing remote navigation. Browser validation used mocked provider results, not actual content; visual checks used empty home/settings states. No physical device or remote-control validation was available.

## iOS

See `ios/README.md`: SwiftUI / AVPlayer shell, XcodeGen structure, experimental static-library probe, unsigned CI and optional signed IPA export. The shell cannot load content or play a URL. The Rust FFI, complete native safety gate and actual provider integration do not yet exist. No Rust, Android, Xcode, signing, IPA or device build was run in this environment.

## Validation performed

- Python desktop unit tests, including Kids Mode and existing ContentGate tests.
- Playwright safety corpus across desktop, Android mobile and Android TV WebViews with mocked native transport; desktop UI regression with mock responses.
- Desktop 1440px and mobile 390px screenshots plus settings; no horizontal document overflow in those mocked states.

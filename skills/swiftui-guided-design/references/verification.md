# Verification

Visual work is accepted on what people will see, not on what the code says.

## Evidence ladder

Say which rung each claim reached. Higher rungs do not need to repeat lower ones, but never skip to a conclusion the evidence does not support.

1. **Read the code.** Fine for finding risks. Not acceptance.
2. **It builds.** Necessary. Not acceptance.
3. **Simulator render.** Static layout, type, colour, states.
4. **Continuous recording.** Anything that moves: transitions, gestures, loading, keyboard.
5. **Physical device.** Touch feel, haptics, performance, real latency, display colour.
6. **The person approved it.** Only after they actually looked and said so.

Write results as: "Home H1–H3: simulator render (iPhone, iOS 27.2, Light, default text size) matches the approved board. Not checked: largest text size, device."

## Reference surface

- Primary: the project's reference phone in portrait (for example the current Pro-size iPhone). Approve on this first.
- Then: the smallest supported phone, the largest Dynamic Type size you support, Dark appearance if supported, Reduce Motion, short heights (keyboard up, landscape if supported).
- Other device classes (iPad, Mac, foldables) only when the task includes them.

## Reproducible captures

Make every screen in scope reachable directly, with fixture data, so captures are repeatable:

```swift
// Debug-only: launch with `-screen home` to open Home with fixture data.
if let id = UserDefaults.standard.string(forKey: "screen") { ... }
```

Then capture with `simctl` (see [`scripts/capture.sh`](../scripts/capture.sh)):

```sh
xcrun simctl status_bar "$UDID" override --time 9:41 --batteryState charged --batteryLevel 100 --cellularBars 4 --wifiBars 3
xcrun simctl ui "$UDID" appearance light            # or dark
xcrun simctl ui "$UDID" content_size large          # or accessibility-extra-extra-extra-large
xcrun simctl launch --terminate-running-process "$UDID" "$BUNDLE_ID" -screen home
xcrun simctl io "$UDID" screenshot home.png
xcrun simctl io "$UDID" recordVideo --codec h264 home.mp4   # Ctrl-C to stop
```

Use a dedicated simulator for design captures so other work does not change its state. Wait for launch animations to settle before capturing.

## Comparing

- **Against the approved board:** same device frame and scale; look at alignment, spacing, radii, type and colour item by item, using the IDs.
- **Against a frozen baseline:** pixel identity with [`scripts/pixeldiff.swift`](../scripts/pixeldiff.swift). See [approval and freeze](approval-and-freeze.md).
- **Motion:** step through the recording frame by frame (`ffmpeg -i in.mp4 -vf fps=30 frames/%03d.png`) for occlusion and ordering; check quick repeated input.

## Reporting

- Attach the renders and recordings, not descriptions of them.
- Name the device, OS, appearance, text size and data used.
- List what was not verified and why.
- Never call a design approved on the person's behalf.

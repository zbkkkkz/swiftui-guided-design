# Motion and interaction

Motion explains cause and effect. It never stands in for speed.

## Write the interaction contract first

For each screen in scope, describe interactions from the person's action outwards. Keep it in `INTERACTIONS.md`.

| When the person… | The app… | Easy to miss in acceptance |
|---|---|---|
| taps a card at the back of a stack | brings it to the front; only the front card opens | test both a back tap and a front tap, not only the highlight colour |
| starts recording on a slow network | captures locally at once, connects in parallel, buffers in order | the control may say "Starting"; never block the first tap |

The right column is where review time goes. It lists the cases a quick look would not catch.

## Rules

- **State first, animation second.** Update the model and the accessible state immediately; let the animation catch up. A tap must never wait for an animation to finish before it counts.
- **Interruptible and retargetable.** A new input during an animation retargets to the newest goal. Use springs for anything the person can interrupt. Never queue animations behind each other.
- **Duration follows distance.** A short snap is quicker than a long one. Scale duration with the remaining distance inside a small range instead of using one fixed value.
- **Spend motion on what the person caused.** The strongest movement belongs to the direct result of their action. Ambient motion stays quiet or absent.
- **One item per slot.** When content replaces content in the same place, shrink the old one out and the new one in quickly, rather than stacking or cross-fading for a long time.
- **Scope animations.** Use `withAnimation` around the state change or `.animation(_:value:)` with a specific value. Avoid `.animation` without `value:`.
- **Reduce Motion.** Provide a quiet path: a short opacity change or none. Navigation and meaning must not depend on movement.
- **Haptics and sound** only where they carry information, always with a silent visual equivalent.
- **Never hide latency.** Do not lengthen a transition or add a spinner to cover slow work. Measure tap feedback, first data, local save, server confirmation and audible or visible result as separate events, and fix the slow one.

## Starting values

Use these as a first draft and tune them on a device. They come from a shipped app and felt right there; your product may differ.

| Interaction | Start with |
|---|---|
| Pressed state of a physical-looking key | press in about 55 ms (`.easeOut`), release with a spring of about 300 ms and bounce about 0.2 |
| Replace content in the same slot | out about 100 ms, in about 100 ms |
| First appearance of a transient element | about 300 ms |
| Snap after a drag | about 0.2–0.35 s, scaled by remaining distance |
| Push-like transitions between related objects | about 0.6–0.7 s in, slightly shorter back |

In SwiftUI, inside a `ButtonStyle`:

```swift
.scaleEffect(configuration.isPressed ? 0.97 : 1)
.animation(configuration.isPressed ? .easeOut(duration: 0.055) : .spring(duration: 0.3, bounce: 0.2),
           value: configuration.isPressed)
```

## Acceptance

Static screenshots cannot accept motion. Record the simulator (`xcrun simctl io <device> recordVideo`) or a device, and check:

- the sequence matches the contract, including occlusion and layering at every frame;
- quick repeated input retargets without jumps;
- Reduce Motion takes the quiet path;
- the state is correct even if the animation is cut short.

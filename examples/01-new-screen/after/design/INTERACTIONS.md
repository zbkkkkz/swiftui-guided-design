# Interactions

From the person's action outwards. The last column is what a quick check would miss.

| When the person… | The app… | Easy to miss in acceptance |
|---|---|---|
| presses Log reading session | scales the button to 0.97 within 55 ms; releases with a 0.3 s spring. The action is empty for now (no log flow yet) | With Reduce Motion: opacity 0.85 instead of scale; quick repeated taps must retarget, not queue |
| scrolls at large text sizes | content scrolls under the pinned button bar; the button stays reachable | The last row (streak) must be reachable above the bar |

**Timing is measured per event.** Tap feedback, first data, local save, server confirmation and visible result are different events. Never shorten an animation to hide a slow one.

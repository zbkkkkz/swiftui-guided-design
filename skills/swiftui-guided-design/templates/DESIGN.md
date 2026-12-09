# Design

The parameters this app actually ships, per object, with links to the code. Update it in the same change as the code.

**Approved direction.** One paragraph: what the person approved as the overall look, and when.

## Tokens

| Token | Light | Dark | Used for |
|---|---|---|---|
| `ink` | #1C1B18 | #F2EFE6 | Primary text |
| `surface` | #FAF8F2 | #1E1D1A | Screen background |
| `accent` | … | … | The one primary action per region |

Type: display face …; body: system text styles. Spacing scale: 4, 8, 12, 16, 24, 32. Radius scale: 9 / 12 / 16 (concentric).

## Objects

| Object | Values and composition (link to source) | Check when designing |
|---|---|---|
| Primary button | 52 pt high, radius 14 continuous, `accent` fill, `.headline`; press 55 ms, release spring 0.3 s / bounce 0.2. [`PrimaryButtonStyle`](…) | One per region; label fits at the largest text size |
| Card | … | … |

## References

What each outside reference is used for, and what it must not be copied for.

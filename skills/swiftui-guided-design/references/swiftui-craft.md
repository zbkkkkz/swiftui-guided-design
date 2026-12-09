# SwiftUI craft rules

Rules that held up while shipping a real SwiftUI app. They apply in Propose (as review criteria) and in Build (as implementation rules). A project's own approved decisions override them.

## Tokens before views

- Keep colour, type, spacing, radius and motion values in one place (an asset catalog plus a small `enum` or `extension`). Give colours semantic names (`ink`, `secondaryInk`, `surface`, `raised`, `accent`, `divider`) with Light and Dark values side by side.
- No literal hex, magic font sizes or one-off radii inside views once a system exists. A new value is a design decision; propose it.
- Write the values you ship into `DESIGN.md` next to the object they belong to, with a link to the source file.

## Surfaces, light and depth

- Choose one light direction for the whole app (usually top-left). Highlights sit on edges facing the light; shadows appear only where a surface touches or floats above another.
- Depth comes from structure: a visible edge, a contact shadow, a change of material. A blur panel, two opposing soft shadows, or a grid of identical rounded cards does not explain anything on its own.
- Use dividers, spacing and alignment before boxes. Not every group needs a card.
- Use `RoundedRectangle(cornerRadius:style: .continuous)` for app-drawn shapes so they match system curvature.

## Concentric radii

Nested rounded shapes must share a centre: **inner radius = outer radius − inset**. A 16 pt container with a 4 pt inset holds a 12 pt shape; that shape with a 3 pt inset holds a 9 pt shape. When an inner radius equals the outer one, the gap pinches at the corners and looks wrong even to people who cannot say why.

## Typography

- Set hierarchy by reading distance: one large element that carries the screen, a body size for reading, a small size only for labels and metadata.
- Use text styles (`.title`, `.body`, `.caption`) or `Font.custom(_:size:relativeTo:)` so Dynamic Type works. Use `@ScaledMetric` for spacing and icon sizes that must grow with text.
- Numbers that change or align in columns get `.monospacedDigit()`.
- Let long titles wrap. Truncate only metadata, and only after testing the largest Dynamic Type size you support.
- Choose a font for its job, not for decoration. One display face plus the system face is usually enough.

## Content restraint

A screen explains itself through hierarchy, state and action.

- Show the title, the current state, the information needed for the task and the next action. Nothing else on the first screen.
- One primary action per region. Demote secondary actions visually.
- At most one short supporting line per major region. Delete any sentence whose removal does not reduce clarity or confidence.
- Never use dense small text, counters or decorative components to fill empty space. Whitespace is fine.
- Keep the home screen minimal; move secondary features (counts, settings, history, sharing) to second-level screens.
- Do not add instruments, gauges or ornaments that do nothing.

## Layout by space, not by device

- Do not branch on `UIScreen.main`, `userInterfaceIdiom` or device model names. Read the available size once near the root (for example with `onGeometryChange` or a `GeometryReader` that publishes into the environment) together with the horizontal size class, and let pages respond to that.
- Compact width keeps the phone layout. Wide windows get a rearranged layout (side by side, columns, more whitespace), not a scaled-up phone layout. Objects keep their maximum size; reading text stays in a column of roughly 640–720 pt.
- Keep one view tree across sizes. Switch containers with `AnyLayout` (for example `VStackLayout` ↔ `HStackLayout`) so scroll position, text input, playback and in-progress work survive rotation and resizing.
- Give each half of a split layout one job. Decide which side holds the controls (usually the side of the dominant hand and the navigation) and keep it consistent on every page.
- Respect safe areas and short heights. Test with the keyboard up and on the smallest supported phone.

## Native behaviour inside custom styling

- Custom look, native behaviour. Style controls with `ButtonStyle`, `ToggleStyle`, `LabelStyle` and similar rather than replacing them with tap gestures, so accessibility, keyboard, pointer and pressed states keep working.
- Keep system navigation, sheets, menus and context menus unless the person approved a replacement.
- Prefer system materials and controls over imitations of them.

## States

Every state keeps its functions and its layout. Design and render loading, empty, error, disabled and in-progress states for each screen in scope. Reserve space for content that arrives late so nothing jumps.

## Accessibility

- Selection and status are never shown by colour alone; add shape, weight, a label or an icon.
- Touch targets at least 44 × 44 pt.
- Every interactive element has an accessible name. Decorative lettering or artwork that repeats visible text is hidden from VoiceOver.
- Check contrast for text on every surface in both appearances.
- Test the largest Dynamic Type size you support and Reduce Motion. Bold Text and Increase Contrast are worth a look on custom surfaces.

## Localisation

Leave room for longer strings (German, French, Vietnamese) and for CJK line breaking. Do not bake text into images. Proposals that change copy must show the longest supported translation, or say that it was not checked.

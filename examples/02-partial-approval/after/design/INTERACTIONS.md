# Interactions

| When the person… | The app… | Easy to miss in acceptance |
|---|---|---|
| presses Log reading session | scales the capsule to 0.97 in 55 ms; on release it springs back (0.3 s, bounce 0.2) and opens the Log session sheet at medium height | Check with Reduce Motion on: the press shows as opacity 0.85 with no scale. Check that a quick tap still opens the sheet |
| saves a session in the sheet | adds the minutes and sets the page inside `withAnimation(.smooth)`; the minutes figure rolls (`numericText`), and the ring and book progress animate | The ring animates with `.animation(.smooth, value: progress)`. When the goal is reached, the line reads "Goal reached. Nice work." |
| cancels the sheet | dismisses without changing anything | — |

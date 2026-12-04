# Demo recording plan - target 2 minutes 40 seconds

Record your own running application and **your own voice**. Read this as a rehearsal draft, then explain the changes in words you understand. Save the real recording as Demo.mp4 in COMP2042HeZhuohang. Do not submit this script as a substitute for the video.

| Time | Screen/action | Suggested explanation |
|---|---|---|
| 0:00-0:20 | Menu; select Meadow and Easy | "This is my COMP2042 maintenance project, based on the supplied Snake code. I used Codex assistance and documented it. The menu now supports three arenas, three difficulties and optional special collectibles." |
| 0:20-0:45 | Begin; steer, pause, resume | "Arrow keys or WASD control the snake. Easy wraps around borders. Pause freezes simulation steps and ability duration. Restart rebuilds the entire run, and returning to the menu closes the previous timer." |
| 0:45-1:10 | Show Gates, then Citadel | "Gates introduces broken walls, while Citadel creates corner formations. Twelve collections complete an arena. Blue allows temporary wrapping; Rainbow gives a timed speed and score boost; Silver adds connected obstacles. A short collection chain increases the multiplier up to four." |
| 1:10-1:40 | Show model/Game.tick, Snake.collides, CoinFactory | "My first highlighted achievement is isolating a deterministic model from JavaFX. Movement, collision and growth now happen atomically. Moving into a vacated tail is legal. The factory fixes the duplicated condition that made Rainbow unreachable and never loops indefinitely when the board is full." |
| 1:40-2:10 | Run tests; show results and ScoreStore | "My second highlighted achievement is making new mechanics testable. Seeded tests cover special effects, reset, input buffering, layouts and win conditions. ScoreStore separates persistence from the controller; disk failures leave the game playable with session scores." |
| 2:10-2:40 | Design.pdf, Javadoc, Git log; return to game | "The class diagram and generated Javadoc document the final design. Git preserves the upstream baseline and records the actual AI-assisted maintenance, tests and documentation work. I have also listed the limitations and tested the project from another folder." |

Use a normal visible run; do not claim to demonstrate a power-up that has not appeared. You can point to the HUD legend and explain the tested behavior. Keep the final file below three minutes. Verify sound is your voice, readable code is shown, the two achievements are explicit, and playback works before packaging.

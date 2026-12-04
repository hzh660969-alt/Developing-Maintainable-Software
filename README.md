# Snake / Field Notes - COMP2042

Student: **HeZhuohang**. Development: Codex-assisted editing and Maven CLI. Built and tested with **Oracle JDK 25**, targeting Java 21 bytecode, JavaFX 21.0.2, Maven 3.9.9 and JUnit 5.11.4.

## GitHub

**Personal repository: NOT YET PROVIDED. This must be completed before submission.**

Upstream: https://github.com/kooitt/CW2026 (commit `98a40f8`). This is the supplied project, not the student's personal submission repository. The supplied CW2026.zip matches this baseline after normalising line endings. Original assets and the Git history are retained and credited. The remote is named `upstream`; no changes have been pushed there. AI-assisted commits are explicitly attributed to `Codex (AI assistance)`. The history records this development session; it does not represent weeks of student activity.

Create your own empty repository, then run from Project:

```text
git remote add origin YOUR_PERSONAL_REPOSITORY_URL
git push -u origin master
git push origin maintenance/core docs/submission
```

Replace the personal-repository line above with the real URL. If private, invite `kooitt` as the coursework specification requires. Do not publish until you have reviewed the code and declaration.

## Compilation instructions

1. Install a **JDK 21 or later** with `java`, `javac` and `javadoc`. The verified environment uses JDK 25; only that environment is claimed as tested. Set JAVA_HOME to the JDK folder and add its bin directory to PATH.
2. Open a terminal in `Project`, the folder containing pom.xml. Internet is required for the first build; Maven resolves JavaFX natives for the build platform.
3. On Windows run `mvnw.cmd clean verify`. On macOS/Linux run `sh mvnw clean verify`.
4. Start with `mvnw.cmd javafx:run` (or `sh mvnw javafx:run`). Alternatively, run `java --enable-native-access=ALL-UNNAMED -jar target/snake-javafx.jar`. A Windows-built jar is included; rebuild on another operating system. On JDK 21 the native-access flag is optional.
5. `run.cmd` and `run.sh` launch the packaged jar from any current working directory. Run the build first if target/snake-javafx.jar is absent.
6. Generate API documentation with `mvnw.cmd javadoc:javadoc`; the configured output is `Javadoc`. `generate-javadoc.cmd` is an alternative that uses a fresh output directory to accommodate a Windows sandbox preflight problem encountered during development.
7. Default scores live in `${user.home}/.comp2042-snake/scores.properties`. To choose another file, place `-Dsnake.scores=PATH` before `-jar`. A storage failure keeps scores for the current session and displays a notice.

The wrapper's invalid Maven distribution URL was corrected to a pinned 3.9.9 distribution. Removing unused FXML/media dependencies also avoids a redundant media runtime. No source code refers to the developer's Desktop, Downloads or workspace path.

## Controls and rules

| Input | Action |
|---|---|
| Arrows / WASD | Start and steer; one accepted direction per simulation step |
| P / Space | Pause or resume |
| R / Tab | Save current score and start a clean run |
| Esc | Save and return to arenas |
| F11 | Toggle fullscreen |

Select Meadow, Gates or Citadel; each has its own wall arrangement. Collect **12 items** to complete the selected arena. Easy wraps around borders; Normal and Hard have solid edges. All modes retain body and obstacle collision. Arena and difficulty have separate best-score entries. Special collectibles can be disabled.

Red gives 5 base points and Gold gives 15. Blue grants wrapping for 45 active steps. Rainbow grants 40 active steps of faster movement and double points; its collecting step is not doubled. Silver adds up to three unique walls while preserving static open-cell connectivity and protecting the next three forward cells. The snake itself can still trap the player. Eating within 35 active steps chains multipliers from x1 up to x4; pausing never drains an effect or combo window. Baseline speed rises gradually with collections and is capped at 18 steps per second.

## Implemented and working properly

- Three selectable playable arenas and three difficulty modes.
- Original five-coin hierarchy retained, with reachable and distinct special effects.
- Atomic movement/growth/collision, safe tail-vacating moves, wrapping and finite food placement.
- Expiring abilities, combo scoring, collection target, responsive board/HUD, keyboard and button controls.
- Full reset, focus-loss pause, one-window navigation and timer cleanup.
- Atomic best-score persistence with malformed-data handling and session fallback.
- Seeded model tests, filesystem tests, an opt-in JavaFX smoke test and generated Javadoc.

## Implemented but not working properly

No known failures in the tested Windows/JDK 25 environment after the checks documented in `docs/TESTING.md`. This does not claim exhaustive gameplay verification. The bundled fat jar contains Windows native libraries; other operating systems must rebuild using Maven. Desktop tests require a display and are deliberately opt-in.

## Features not implemented / submission tasks outstanding

- A personal GitHub URL, remote push and any required collaborator invitation need the student's account.
- Demo.mp4 requires the student's own voice and a recording of the running game. A timed script is included; no AI narration or simulated student recording is supplied.
- Complete the official COMP2042 AI Use Declaration Form. `docs/AI_USE_DECLARATION_DRAFT.md` supplies factual material, not the official form.
- Testing on a genuinely different computer remains outstanding. A relocated build on this computer was performed; that is not an equivalent claim.
- Online multiplayer, sound and automatic campaign progression were not added. Three arenas are selected independently. The unused audio resource was removed rather than presenting silent audio as a working feature.

## Maintenance and modified Java classes

This is a maintenance adaptation of the supplied project. Its two-cell left-facing snake, tail-to-head body representation, grid movement, five coin classes, JavaFX application and menu/controller/view responsibilities are retained. Responsibilities and representations were changed substantially to isolate rules from graphics; it should be reviewed as a substantial refactoring, not a claim that the original implementation was written by the student.

All paths below are relative to `src/main/java/com/comp2042/`.

| Original class | Final location | Purpose and reason |
|---|---|---|
| Main | Main.java | Uses JavaFX's supplied stage and injected score storage; closes resources on shutdown. |
| ViewManager | view/ViewManager.java | One stage, explicit controller ownership; fixes hidden windows and abandoned timers. |
| MainMenuController | controller/MainMenuController.java | Replaces hardcoded globals with per-run arena, difficulty and powers choices. |
| GameController | controller/GameController.java | Input and monotonic timing only; removes static direction fields, dead bonus code and gameplay type checks. |
| GameView | view/GameView.java | Read-only canvas/HUD; removes turn-array coupling, mutable public controls and per-frame sprite snapshots. |
| Game | model/Game.java | Central deterministic state machine; fixes win accounting, reset order and effect expiry. |
| Snake | model/Snake.java | Retains tail-to-head movement; immutable coordinates, atomic growth and accurate vacated-tail collision. |
| Obstacle | model/Obstacle.java | Set-based unique walls, correct bounds and finite insertion; rejects disconnected static layouts. |
| Coin | model/coin/Coin.java | Pure collectible coordinate/value; removes JavaFX image creation and unbounded placement loops. |
| GoldCoin, BlueCoin, RainbowCoin, SilverCoin | model/coin/ | Preserved subtypes dispatch abilities polymorphically; images are resolved only by the view. |

Specific original defects and their replacements:

1. `GameController.newCoin` tested `ran == 1` twice, so RainbowCoin was unreachable. `CoinFactory.create` has separate branches 1..4, covered with deterministic random sequences.
2. `valKey(DOWN)` rejected DOWN instead of UP. `Direction.opposite` checks the committed direction and `Game.turn` accepts at most one turn per tick, preventing same-tick reversal.
3. `Obstacle.newObstacles` used `nextInt(x)+1`, permitting x==width, and allowed duplicates. Finite in-bounds free-cell lists and a Set replace this.
4. Rejection sampling could loop indefinitely near a full board. `CoinFactory.create` returns Optional.empty for no candidates, which Game treats as a win.
5. Reset used stale walls when placing food and decremented a mutable maximum incorrectly. `Game.reset` rebuilds walls, snake, counters and food in that order; the target and full-capacity check replace decremented maximum tracking.
6. Collision and growth were split between `move` and `ateCoin`, with a short-body exception. `Game.tick` validates the entire step and `Snake.collides` excludes a tail only when it will vacate.
7. Blue's border effect could override the difficulty rule incorrectly. Wrapping now combines difficulty and remaining phase time, then checks the wrapped destination for walls.

## New Java classes

| Class | Location | Responsibility |
|---|---|---|
| Launcher | Launcher.java | Non-Application jar entry point for JavaFX packaging. |
| Cell | model/Cell.java | Immutable coordinate record; prevents external mutation. |
| Direction | model/Direction.java | Movement vectors and reversal rule. |
| Difficulty | model/Difficulty.java | Validated speeds and wrapping configuration. |
| GameStatus | model/GameStatus.java | READY/RUNNING/PAUSED/LOST/WON lifecycle. |
| Level | model/level/Level.java | Three immutable layout strategies. |
| CoinFactory | model/coin/CoinFactory.java | Bounded food creation using injected randomness. |
| ScoreStore | persistence/ScoreStore.java | Interface isolating controller from disk persistence. |
| FileScoreStore | persistence/FileScoreStore.java | Properties storage, replacement and failure fallback. |
| Assets | view/Assets.java | Shared classpath image cache. |

Tests are `ModelTest`, `ScoreStoreTest` and `UiSmokeTest` in `src/test/java/com/comp2042/`. See the supplied Design.pdf for class relationships and multiplicity, and Javadoc/index.html for API descriptions. The high-level diagram intentionally omits attributes and methods.

## Unexpected problems

- The original wrapper referenced a non-existent generic Maven 3 zip. It now pins 3.9.9.
- The starting pom mixed a Java 21 compilation target with JavaFX 25. The runtime dependencies now consistently use JavaFX 21.0.2; JDK 25 was used for actual verification.
- Windows sandbox temporary-file moves failed in redirected system temp. Surefire now sets its startup temporary directory inside target. Persistence itself still reports failures to the UI rather than crashing.
- The sandbox reported existing directories as not writable to Javadoc even though actual writes were allowed. The included fallback generates into a fresh directory and copies the genuine Javadoc output. No hand-written pages are represented as generated Javadoc.
- A relocation check using a folder name containing spaces exposed unquoted Surefire JVM arguments. Quoting both generated directory arguments fixed the relocated build.
- JavaFX/JDK 25 emits upstream native-access/Unsafe warnings. The application and desktop tests completed; the launcher enables native access. This is documented rather than claiming warning-free upstream dependencies.

## Testing, attribution and AI assistance

`docs/TESTING.md` describes the final verified commands and limits. Original project and supplied art: kooitt/CW2026. Original authorship is not claimed. All retained images were supplied in the coursework archive; no external art was added. Google Java Format was used for consistent source formatting.

Code changes, tests, README, diagram and study materials were generated with substantial Codex assistance. The student must review, understand, test and accurately disclose that assistance on the official form. `docs/QA_STUDY_NOTES.md` explains the implementation and likely questions; it does not certify the student's understanding.

# Test evidence

Date: 30 October 2026 (Asia/Singapore). Environment: Windows, Oracle JDK 25, Maven 3.9.9, JavaFX 21.0.2. Main code is compiled with `--release 21`.

## Automated checks

- 32 model test invocations: validated board dimensions, ready-state immobility, all direction opposites, up/down reversal, allowed downward turns, per-tick input buffering, wall collision, Easy/Phase wrapping, phase expiry, pause freeze, growth, gold values, Rush scoring, Blue/Silver effects, 12-coin victory, combo cap/expiry, reset, body snapshots/tail collision, all three layouts, bounded obstacle saturation, connectivity, reachable coin branches, powers-off and seeded reproducibility.
- 5 score-store tests: create/reload, improvement-only saves, corrupt values, malformed Properties data, unavailable storage and mode separation.
- 1 opt-in JavaFX smoke test: creates the real stage, selects Gates, starts, pauses/resumes, resets, returns to menu twice and captures real JavaFX snapshots.

The full desktop-enabled run reports **38 tests, 0 failures, 0 errors, 0 skipped**. Ordinary `verify` executes 37 tests and skips the desktop-only test; that skip is deliberate.

```text
mvnw.cmd clean verify
mvnw.cmd -Dsnake.uiTest=true test
```

The latter requires a local display. UI snapshots are generated under target/ui-smoke, and copied into the submission evidence folder. Maven Surefire XML/text reports are also included. The smoke test uses a dedicated score file and does not alter real player scores.

## Portability checks

The finished source was copied to a separately named directory on this same computer, built there, and the desktop smoke test rerun. A self-terminating smoke harness also loaded the packaged jar, opened its genuine JavaFX entry point and started a run from a different current working directory. These checks verify relative resources and relocatability in this environment. They do not replace the specification's separate-computer check, which the student still needs to perform.

## Review limits

The desktop test programmatically drives genuine JavaFX controls and event handlers, rather than proving all combinations of physical keyboard timing. Manual long-play, physical keyboard/focus changes, fullscreen on another monitor, other operating systems, another physical computer and audio recording remain student checks. Passing tests does not guarantee every procedurally generated obstacle configuration is winnable once the snake body is considered. Static open-cell connectivity and a forward safety corridor are enforced.

The Javadoc command produced genuine linked HTML documentation; the output was checked for the index and every production class page. Design.pdf was rendered and visually inspected.

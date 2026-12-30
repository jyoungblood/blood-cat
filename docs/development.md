# Development

[Set up the build tools](build.md) and quit any running copy of Blood Cat before rebuilding.

- `make check` runs the type checker, tests, and linter.
- `make run` builds and opens a local copy without installing it.

## How the clock works

- `art.blood` combines the original catback, catwhite, cattie and eyes XBM masks in drawing order. The bow tie is white and the background is transparent.
- `clock.blood` ports the projected pupils, two rotations of the seven-point tail and triangular clock hands from xclock.c. The original cat mode has no second hand.
- `bloodthirst.blood` draws the fangs and 32 frames of falling drops.
- `main.blood` plays 17 cat poses over a two-second round trip. The hands are a separate layer refreshed when the local minute changes. `mac.blood` declares the native APIs used directly by Blood.

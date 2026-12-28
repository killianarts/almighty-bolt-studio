# almighty-bolt studio

The studio of [almighty-bolt](vendored/almighty-bolt), a tool of its own: the library's GUI designer and theme designer, the app being made running on a canvas, its wiring, its events and a REPL, in one window. [`README.md`](README.md) says how to use it, [`docs/roadmap.md`](docs/roadmap.md) is the source of truth for what it is for, and [`docs/plan.md`](docs/plan.md) is the order the work is done in.

The library's `CLAUDE.md` (`vendored/almighty-bolt/CLAUDE.md`) holds here too: decisions in commit messages, integration tests only and each mutation-checked, commits with `scripts/auto-commit.sh` when `make test` passes, no push without Micah's say-so, one package per file, classic ASDF, `loop` keywords, and `:local-nicknames`. What is different here:

- `vendored/almighty-bolt` and `vendored/almighty-bolt-almighty` are links to `../almighty-bolt` and `../almighty-bolt-almighty` (`make deps`), so an edit under one is an edit to that project's own checkout, to be tested and committed there. Never delete through them.
- The designers (`apps/gui-designer`, `apps/theme-designer`), the bridge to Emacs (`src/emacs`, `emacs/`) and the examples the tests use (`examples/sign-in`) are the library's. Where a designer's part must look different in the studio, it has a variable for it (`*heading*`, `*tile-icon*`, `*ok-color*`), which `src/studio.lisp` binds.
- The studio is drawn in `:almighty`, of the design system `almighty-bolt-almighty` (`+studio-theme+` in `src/theme.lisp`), in a light window and a dark one; what is on the canvas is in the window's own theme or the one picked for it. A panel with an edge and no `:color` gets that theme's stippled shadow, and a `pressable` with an opaque `:color` a raised face: give a ring a color, and a row of a list a transparent one.
- `make shots` draws every mode; look at them after a change to how anything looks.

# Build from source

You'll need an Apple Silicon Mac running macOS 15 or later, Xcode Command Line Tools, and Blood. If you're missing them, run `xcode-select --install` and follow the [Blood installation instructions](https://blood-lang.org/).

```sh
git clone https://github.com/jyoungblood/blood-cat.git
cd blood-cat
make install
open "$HOME/Applications/Blood Cat.app"
```

This builds and signs the app locally, then copies it to **~/Applications**. No sudo required. The project pins Blood 0.0.28.

To update, quit the cat, then run `git pull --ff-only && make install` in the same folder and reopen the app.

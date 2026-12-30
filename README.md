# Blood Cat

The Plan 9 catclock utility, but it's on your macOS desktop. Written entirely in [Blood](https://blood-lang.org/).

Here's a sneak peek at **Bloodthirst Mode**. He grows vampire fangs and drips blood from his front paws, one drop per second.

| Original | Bloodthirst Mode |
| :---: | :---: |
| ![Cat clock with swinging tail and moving eyes](docs/blood-cat.gif) | ![Cat clock with fangs and blood dripping from alternating front paws](docs/bloodthirst.gif) |

## Install

[**Download Blood Cat for macOS**](https://github.com/jyoungblood/blood-cat/releases/latest/download/Blood-Cat-macOS-arm64.zip) · [Release notes](https://github.com/jyoungblood/blood-cat/releases/latest)

For Apple Silicon Macs running macOS 15 or later. No Blood or Xcode required.

1. Unzip the download and drag **Blood Cat.app** to **Applications**.
2. Open the app, then peek behind your windows.

This build is ad hoc signed and hasn't been notarized by Apple. If macOS can't verify the developer and you trust this download, try opening it once, then go to **System Settings → Privacy & Security → Open Anyway**. [Apple's first-open instructions](https://support.apple.com/en-us/102445)

## Build from source

You'll need an Apple Silicon Mac running macOS 15 or later, Xcode Command Line Tools, and Blood. If you're missing them, run `xcode-select --install` and follow the [Blood installation instructions](https://blood-lang.org/).

```sh
git clone https://github.com/jyoungblood/blood-cat.git
cd blood-cat
make install
open "$HOME/Applications/Blood Cat.app"
```

This builds and signs the app locally, then copies it to **~/Applications**. No sudo required. The project pins Blood 0.0.28.

To update, quit the cat, then run `git pull --ff-only && make install` in the same folder and reopen the app.

## Controls

Drag the cat to move it. Right-click for **Double Size**, **Always on Top**, **Chime Every Half Hour**, or **Quit**. The optional chime sounds once at half past and twice on the hour.

To start at login, add **Blood Cat.app** under **System Settings → General → Login Items & Extensions → Open at Login**.

## Development

Run `make check` to check, test, and lint the code. Use `make run` to build and open a local copy without installing it. Quit any running copy before rebuilding.

## Original

Port of the cat mode in [BarkyTheDog/catclock](https://github.com/BarkyTheDog/catclock), an X Window System xclock derivative. The original xclock code credits MIT Project Athena, Tony Della Fera, Dave Mankins, Ed Moy, Deanna Hohn, Philip J. Schneider and other contributors. See [COPYING](COPYING) for the original notices and terms.

- `art.blood` combines the original catback, catwhite, cattie and eyes XBM masks in drawing order. The bow tie is white and the background is transparent.
- `clock.blood` ports the projected pupils, two rotations of the seven-point tail and triangular clock hands from xclock.c. The original cat mode has no second hand.
- `main.blood` plays 17 poses over a two-second round trip. The hands are a separate layer refreshed when the local minute changes. `mac.blood` declares the native APIs used directly by Blood.

The X11 alarm-file editor, non-cat modes and optional music tracking are outside this port.

## License

Blood Cat is released under the [MIT License](LICENSE). The original catclock artwork and code retain their [upstream notices](COPYING).

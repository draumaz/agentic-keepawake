# agentic-keepawake

Keep a Linux machine awake with its displays off, so long-running agent sessions
(Claude Code, builds, downloads, remote work) can keep going while the screens stay
dark.

One command does both jobs. Run it with no argument to toggle between them:

- **`agentic-keepawake on`** starts a systemd service that holds a `systemd-inhibit`
  lock against sleep, idle, the lid switch and the suspend key, then turns every
  display off.
- **`agentic-keepawake off`** stops the service, so the machine can sleep again,
  and turns the displays back on.

The display step finds the `kwin_wayland` process that currently owns the screen,
whether that is the SDDM greeter or a logged-in session, and runs `kscreen-doctor`
as that user. This means it also works over SSH and when nobody is logged in at
the console.

## Requirements

- systemd
- KDE Plasma on Wayland (`kwin_wayland` and `kscreen-doctor`)
- `sudo` rights for the user running the script

## Layout

```
bin/agentic-keepawake                          # the on/off script
etc/systemd/system/agentic-keepawake.service   # the inhibitor service
Makefile                                       # install/uninstall (PREFIX, DESTDIR)
PKGBUILD                                       # Arch Linux package (-git)
```

## Install

### Arch Linux

```sh
makepkg -si
```

This builds `agentic-keepawake-git` from the latest commit on GitHub and installs
the script to `/usr/bin` and the unit to `/usr/lib/systemd/system`.

### With make

```sh
sudo make install                 # PREFIX=/usr by default
sudo systemctl daemon-reload
```

`make install` respects `PREFIX`, `BINDIR`, `UNITDIR` and `DESTDIR`.

### By hand

```sh
sudo install -Dm644 etc/systemd/system/agentic-keepawake.service \
    /etc/systemd/system/agentic-keepawake.service
sudo systemctl daemon-reload
install -Dm755 bin/agentic-keepawake ~/.local/bin/agentic-keepawake
```

Make sure `~/.local/bin` is on your `PATH`, or install the script to
`/usr/local/bin` instead. Do not `enable` the service: it is meant to be started
and stopped on demand.

## Usage

```sh
agentic-keepawake        # toggle: on if off, off if on
agentic-keepawake on     # block sleep, displays off
agentic-keepawake off    # allow sleep, displays on
```

It prints the service state and display state when it finishes:

```
agentic-keepawake: active, displays: off
```

To see the inhibitor lock that is held:

```sh
systemd-inhibit --list | grep agentic-keepawake
```

## Notes

- Moving the mouse or pressing a key may wake the displays. The sleep inhibitor
  stays in place until you run `agentic-keepawake off`.
- The service runs `sleep infinity` under `systemd-inhibit`, so stopping the
  service is what releases the lock.

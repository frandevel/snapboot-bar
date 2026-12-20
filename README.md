# Snapboot Bar

Open the [Snapboot](https://github.com/frandevel/snapboot) menu with a left
click on the Omarchy bar. Capture your current window layout, preview a restore
or apply it. Clicking the icon only opens the menu.

## Requirements

- Omarchy Shell on Hyprland (target version 4.6.1), with Bash and Git.
- Snapboot with `menu --gui` support, installed separately with its backends
  and dependencies. Follow the [Snapboot installation guide](https://github.com/frandevel/snapboot#quick-start).
  The widget looks for an executable named `snapboot` in the shell's `PATH`
  first, then in `~/.local/bin`.
- `omarchy-menu-select` or `walker` for the picker and `notify-send` (libnotify)
  for notifications, including a warning if Snapboot is missing.

## Install

Already used `snapboot install --bar`? Disable the bundled widget first with
`omarchy plugin disable snapboot.menu`. Alternatively, `snapboot uninstall --bar`
removes that old integration. Keep only one widget enabled to avoid duplicate
icons. Skip both steps on a fresh install.

Run the following in a terminal. Omarchy plugins run with your user permissions.
Review the downloaded files before enabling the widget.

```bash
omarchy plugin add https://github.com/frandevel/snapboot-bar.git
```

```bash
omarchy plugin enable io.github.frandevel.snapboot-bar
```

## Use

Left-click the Snapboot icon on the right of the bar. If the menu does not
appear, try `snapboot menu --gui` in a terminal or run
`~/.local/bin/snapboot menu --gui` for a local installation. The widget runs
that command on demand and has no background service.

## Remove

```bash
omarchy plugin disable io.github.frandevel.snapboot-bar
omarchy plugin remove io.github.frandevel.snapboot-bar
```

This removes only Snapboot Bar. Snapboot, its saved layout and your login
settings remain in place. If you disabled the bundled icon and want it back,
run `omarchy plugin enable snapboot.menu`. If you removed it, use
`snapboot install --bar` instead.

## License

Adapted from [Snapboot's original bar widget](https://github.com/frandevel/snapboot/tree/main/omarchy-plugin).
Copyright © 2026 Snapboot contributors. Distributed under the [MIT License](LICENSE).

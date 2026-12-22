<p align="center">
  <img src="preview.png" alt="Snapboot Bar: the Snapboot icon on the Omarchy bar" width="820">
</p>

<h1 align="center">Snapboot Bar</h1>

<p align="center">
  Capture your window layout and apply it again from the Omarchy bar with one click.
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="License: MIT"></a>
  <img src="https://img.shields.io/badge/Omarchy-4.6.1-1f6feb" alt="Omarchy 4.6.1">
  <img src="https://img.shields.io/badge/version-0.3.0-8250df" alt="Version 0.3.0">
</p>

<p align="center">
  <a href="#features">Features</a> ·
  <a href="#install">Install</a> ·
  <a href="#usage">Usage</a> ·
  <a href="#uninstall">Uninstall</a> ·
  <a href="#faq-and-troubleshooting">FAQ</a>
</p>

## Features

- **One click on the bar** opens the [Snapboot](https://github.com/frandevel/snapboot)
  menu: **Capture current screen**, **Dry run (open nothing)** or **Apply now**.
- **No terminal needed.** The menu uses Omarchy's picker and desktop
  notifications.
- **Nothing runs in the background.** The widget runs the menu only when you
  click, and clicking only opens the menu.
- **Tells you when Snapboot is missing** with a desktop notification.

<table>
  <tr>
    <th>The icon on the bar</th>
    <th>The Snapboot menu</th>
  </tr>
  <tr>
    <td><img src="docs/images/bar-button.png" alt="The Snapboot icon on the right of the Omarchy bar"></td>
    <td><img src="docs/images/menu.png" alt="The Snapboot menu open with its nine options, from Open the configurator to View log"></td>
  </tr>
</table>

<p align="center">
  <img src="docs/images/flow.png" alt="From the bar icon to the menu and the layout applied" width="820">
</p>

## Versions

Starting with 0.2.1, Snapboot Bar follows [Snapboot](https://github.com/frandevel/snapboot)’s
version numbering. The two projects are installed separately. Updating the
widget alone does not update the application.

## Requirements

- Omarchy Shell on Hyprland (target version 4.6.1), with Bash and Git.
- [Snapboot](https://github.com/frandevel/snapboot) with `menu --gui` support,
  installed separately with its backends and dependencies. Follow the
  [Snapboot installation guide](https://github.com/frandevel/snapboot#quick-start).
  The widget looks for an executable named `snapboot` in the shell's `PATH`
  first, then in `~/.local/bin`.
- `omarchy-menu-select` or `walker` for the picker, and `notify-send`
  (libnotify) for notifications, including the warning when Snapboot is
  missing.

## Install

Install it from the Omarchy plugin marketplace, or run this in a terminal:

```bash
omarchy plugin add https://github.com/frandevel/snapboot-bar.git --enable
```

Omarchy asks you to confirm and, in a terminal, which bar section to use
(right by default). If you added it without `--enable`, enable it later:

```bash
omarchy plugin enable io.github.frandevel.snapboot-bar --section right
```

Omarchy plugins run with your user permissions. Review the downloaded files
before you enable the widget.

> [!IMPORTANT]
> Already used `snapboot install --bar`? Keep only one widget enabled to avoid
> duplicate icons. Disable the bundled one first with
> `omarchy plugin disable snapboot.menu`, or remove that old integration with
> `snapboot uninstall --bar`. Skip this on a fresh install.

## Usage

Left-click the Snapboot icon on the right of the bar. The Snapboot menu opens
with these options:

| Option | What it does |
| --- | --- |
| Open the configurator | Opens the Snapboot configurator, if it is installed. |
| Start at login: yes / no | Turns starting Snapboot at login on or off. |
| Capture current screen | Replaces the configuration with what is on screen now, after you confirm. A backup is kept. |
| Dry run (open nothing) | Tells you in a notification how many apps would start and windows would be placed, without opening anything. Details go to the log. |
| Apply now | Applies the saved layout now. |
| Add active window | Adds the focused window to the configuration. |
| Remove app | Removes an entry from the configuration. |
| Edit configuration | Opens the configuration file in your editor. |
| View log | Opens the Snapboot log. |

The widget runs `snapboot menu --gui` on demand and has no background service.

## Uninstall

```bash
omarchy plugin disable io.github.frandevel.snapboot-bar
omarchy plugin remove io.github.frandevel.snapboot-bar
```

This removes only Snapboot Bar. Snapboot, its saved layout and your login
settings stay in place.

If you disabled the bundled icon and want it back, run
`omarchy plugin enable snapboot.menu`. If you removed it, use
`snapboot install --bar` instead.

## FAQ and troubleshooting

<details>
<summary><b>I click the icon and the menu does not appear</b></summary>

Run the same command in a terminal to see its output:

```bash
snapboot menu --gui
```

For a local installation, use `~/.local/bin/snapboot menu --gui`. If that
fails too, check the
[Snapboot installation guide](https://github.com/frandevel/snapboot#quick-start).

</details>

<details>
<summary><b>A notification says «Snapboot not found»</b></summary>

The widget found no executable `snapboot` in the shell's `PATH` or in
`~/.local/bin`. Install Snapboot in one of those places, then click the icon
again.

</details>

<details>
<summary><b>I see two Snapboot icons</b></summary>

The bundled widget from `snapboot install --bar` is still enabled. Run
`omarchy plugin disable snapboot.menu`, or `snapboot uninstall --bar`.

</details>

## Tests

Check the plugin folder against the Omarchy manifest schema:

```bash
omarchy plugin validate .
```

## License

Adapted from [Snapboot's original bar widget](https://github.com/frandevel/snapboot/tree/main/omarchy-plugin).
Copyright © 2026 Snapboot contributors. Distributed under the [MIT License](LICENSE).

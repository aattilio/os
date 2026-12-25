# Omarchy

Omarchy is a beautiful, fun and agentic Linux distribution by DHH.

## Git remotes

This checkout uses two remotes and no `origin`. `downstream` points to `aattilio/os`, where I publish the `local` branch. `upstream` points to `omacom/omarchy`, the upstream mainline. `origin` and `fork` are not used.

## The manual

The [Omarchy manual](manual/01-welcome-to-omarchy.md) is the authoritative guide. It covers [installing Omarchy](manual/02-getting-started.md), [the desktop](manual/07-coming-from-mac-or-windows.md), [themes](manual/39-themes.md), [updates](manual/47-updates.md) and [troubleshooting](manual/50-troubleshooting.md). Read more at [omarchy.org](https://omarchy.org).

## The downstream `local` branch

`local` is the default branch of `aattilio/os` and the only downstream channel. It follows upstream Omarchy's `quattro` branch and carries my personal changes. The desktop is pure-scrolling and debloated: windows do not float, and the dock, glass effects, the floating terminal launcher, theme previews and emoji menu glyphs are gone. Menus use icon glyphs instead. CI merges upstream and my pull requests into `local` every six hours, resolves conflicts only for the removals and files declared in its local policy, stops without pushing when anything else conflicts, and keeps the hidden built-in themes hidden. Upgrades run only from the published `local` ref. The `/omarchy` checkout fast-forwards to it and rebuilds the runtime packages. `omarchy-update-local-watch` can do that in the background when the branch moves, but not while a graphical session is running. A completed CI run can trigger a self-hosted full-system update, and a scheduled workflow builds the local ISO as parts that the assembly scripts download and verify. The details are in [`docs/local-runtime.md`](docs/local-runtime.md).

Thanks to David Heinemeier Hansson for making Omarchy and for letting people fork it, change it and publish their own version freely. Viva Omarchy, viva DHH.

## License

Omarchy is released under the [MIT License](https://opensource.org/licenses/MIT).

# Starship — Hell and Silver Sovereign

These standalone **Starship 1.27.0** configurations include the **TokyoFire Hell**
prompt and the personal **Silver Sovereign** prompt. They are not generated
by `scripts/build`.

| File | Purpose |
| --- | --- |
| `startship-hell.toml` | Default configuration |
| `startship-hell-ghostty.toml` | Ghostty variant; selected by `STARSHIP_CONFIG` when captured |
| `startship-hell-kitty.toml` | Kitty variant; currently identical to the default |
| `startship-silver.toml` | Original Silver Sovereign configuration |
| `startship-silver-ghostty.toml` | Silver Sovereign for Ghostty |
| `startship-silver-kitty.toml` | Silver Sovereign for Kitty |

## Hell

The Hell Ghostty variant uses `` instead of `◖` at the start of the first prompt
line. Otherwise, the three Hell configurations share the same layout and colors:

- Two-line prompt with Powerline segments and an Arch Linux symbol.
- Warm amber, orange, red, and dark brown segments with warm white text.
- `#2FE2A6` reserved for small details: Git status/icons, the success symbol,
  and the decorative second-line accent.
- Username, directory, Git branch/status, language indicators, command duration,
  hostname, time, and success/error symbols.
- Directory-name substitutions and a blank line between prompts.

A Nerd Font/Powerline-compatible terminal font and emoji support are recommended.
Usernames, hostnames, and paths are detected at runtime, not stored in these files.

## Silver Sovereign

The Silver Sovereign variants preserve the original `silver_sovereign` palette, two-line
layout, crown, Git information, language/container indicators, duration, and time.
This palette includes ruby and rose accents; it is not
the strictly grayscale TokyoFire `mono` palette.

Ghostty and Kitty use the same configuration: the original symbols do not need
terminal-specific Powerline substitutions. Use a font with the required Unicode
glyphs. The base configuration is `startship-silver.toml`.

## Preview

From the repository, render the Ghostty variant without changing your shell:

```sh
STARSHIP_CONFIG="$PWD/extras/starship/startship-hell-ghostty.toml" starship prompt
```

Replace the filename to preview another variant.

For the Silver Sovereign Ghostty variant:

```sh
STARSHIP_CONFIG="$PWD/extras/starship/startship-silver-ghostty.toml" starship prompt
```

## Installation

Back up your existing Starship configuration first. Copy the desired files into
`~/.config/`, then select a variant in your shell configuration.

For Bash/Zsh, for example:

```sh
export STARSHIP_CONFIG="$HOME/.config/startship-hell-ghostty.toml"
```

For Nushell:

```nu
$env.STARSHIP_CONFIG = ($nu.home-path | path join ".config" "startship-hell-ghostty.toml")
```

Keep your existing Starship shell initialization. `STARSHIP_CONFIG` overrides
the default `~/.config/starship.toml`; merely replacing that default file will
not change the prompt while the override is set. Adjust paths if you use a
different configuration directory.

Each Hell file selects `palette = "tokyofire_hell"` and defines the named colors in
`[palettes.tokyofire_hell]` at the end. Edit that table to customize the palette.
Silver Sovereign files instead use `[palettes.silver_sovereign]`.
These are standalone configurations, not automatically generated themes.
The locally installed Starship configurations are not modified.

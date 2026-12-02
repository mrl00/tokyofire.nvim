# TokyoFire for Waybar

Available styles: `fire`, `whitefire`, `hell`, `mono`, and `silver` (Silver Sovereign).

Copy the desired CSS file to your Waybar configuration directory:

```sh
cp extras/waybar/tokyofire_hell.css ~/.config/waybar/tokyofire.css
```

Add this import **at the top** of `~/.config/waybar/style.css`:

```css
@import "tokyofire.css";
```

Reload Waybar to apply the theme. It styles the bar, tooltips, workspaces
(Sway/Hyprland), River tags, modes, and common battery, network, and audio states.
It does not set fonts, spacing, module configuration, or bar position.
Your rules below the import can override the theme.

The theme exports GTK named colors such as `@background`, `@foreground`,
`@surface`, `@selection`, `@muted`, `@accent`, `@urgent`, `@warning`,
`@success`, and `@color0` through `@color15` for custom modules:

```css
#custom-launcher {
  color: @accent;
  background-color: @surface;
}
```

The `hell` variant uses `#2FE2A6` for small accents. The `mono` variant uses
only black, white, and shades of gray.

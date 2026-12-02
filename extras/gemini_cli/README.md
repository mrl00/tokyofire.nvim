# Tokyo Fire for Gemini CLI

This directory contains the Tokyo Fire color scheme for the [Gemini CLI](https://github.com/google-gemini/gemini-cli).

## Installation

1. Choose your preferred Tokyo Fire style (Storm, Moon, Night, or Day).
2. Open your Gemini CLI `settings.json` file. You can find this in:
   - **Linux/macOS:** `~/.gemini/settings.json`
   - **Windows:** `%USERPROFILE%\.gemini\settings.json`
3. Add or update the `ui.theme` property with the absolute path to your chosen theme file:

```json
{
  "ui": {
    "theme": "/absolute/path/to/tokyofire_night.json"
  }
}
```

Alternatively, you can copy the contents of the JSON file into the `ui.customThemes` object in your `settings.json`:

```json
{
  "ui": {
    "customThemes": {
      "Tokyo Fire": {
        "name": "Tokyo Fire",
        "type": "custom",
        ...
      }
    },
    "theme": "Tokyo Fire"
  }
}
```

## Styles

- **tokyofire_storm.json**: Tokyo Fire Storm (Dark)
- **tokyofire_moon.json**: Tokyo Fire Moon (Dark)
- **tokyofire_night.json**: Tokyo Fire (Dark)
- **tokyofire_day.json**: Tokyo Fire Day (Light)

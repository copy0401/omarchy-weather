# cc.weather

An Omarchy bar weather widget — a temperature pill with a detail popup.

![Preview](screenshots/overview.png)

## Features

- **Always-visible bar pill**: shows the current temperature (`☼21°C`). Unlike
  Omarchy's built-in `omarchy.weather`, the pill never disappears — when the
  location cannot be resolved or the network is down it turns the urgent
  colour and shows a tooltip instead of vanishing.
- **Three-state condition glyph**: ☼ (sunny) / ☁ (cloudy) / ☂ (rain) is shown
  right before the temperature on the bar, derived from the same Open-Meteo /
  wttr codes used in the popup.
- **Detail popup** on click:
  - Big condition icon + temperature, location, and a stats row (feels-like /
    wind / humidity).
  - "Updated" timestamp in the top-left, showing when the reading was fetched.
  - A 4-day forecast row (today / tomorrow / day after / day 3), each with
    high/low temps, rain probability (💧 %) and rainfall total (mm).

![Popup](screenshots/popup-preview.png)

## Interaction

| Button | Action                              |
|--------|-------------------------------------|
| Left   | Toggle the detail popup             |
| Middle | Refresh the weather now             |
| Right  | Send the weather status notification |

## Sources

Uses [Open-Meteo](https://open-meteo.com/) for current conditions and the
daily forecast (when coordinates are known) and
[wttr.in](https://wttr.in/) for location lookup / fallback. Coordinates and
the configured location live in the plugin's `weather.json` state file.

## Install

Copy this directory into `~/.config/omarchy/plugins/cc.weather/` and enable
the plugin (`cc.weather`) in Omarchy settings. Keep the built-in
`omarchy.weather` disabled if you want this one on the bar instead.

> Personal widget — not published through the Omarchy plugin store flow.

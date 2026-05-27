# Activity Timer — Garmin Connect IQ App

A clean, minimal activity timer for the **Garmin Fenix 8** family, built with Monkey C.

## Features

| Button | Action |
|--------|--------|
| **SELECT** (middle-right) | Start / Stop timer |
| **DOWN** (lower-right) | Lap (while running) · Reset (while stopped) |
| **BACK** (lower-left) | Exit app |

- Large MM:SS elapsed display
- Green **● RUNNING** / Red **■ STOPPED** status badge
- Live lap counter with current lap time in yellow
- Black background optimised for AMOLED/MIP displays

## Supported Devices

- Fenix 8 (47 mm)
- Fenix 8S (43 mm)
- Fenix 8 Solar

## Prerequisites

1. **Garmin Connect IQ SDK** – download from  
   <https://developer.garmin.com/connect-iq/sdk/>
2. **VS Code** + the [Monkey C extension](https://marketplace.visualstudio.com/items?itemName=garmin.monkey-c) *(recommended)*,  
   **or** use the standalone SDK tools.
3. A free [Garmin developer account](https://developer.garmin.com/) (needed to generate an app ID and sideload).

## Project structure

```
garmin-activity-timer/
├── manifest.xml                 # App metadata & device targets
├── monkey.jungle                # Build configuration
├── source/
│   ├── ActivityTimerApp.mc      # App entry point
│   ├── ActivityTimerView.mc     # Rendering & timer logic
│   └── ActivityTimerDelegate.mc # Button input handling
└── resources/
    ├── strings/strings.xml      # Localised strings
    └── drawables/drawables.xml  # Icon declaration (placeholder)
```

## Build & Run

### With VS Code (Monkey C extension)

1. Open the `garmin-activity-timer/` folder in VS Code.
2. Press **F5** to open the *Build* command palette.
3. Select **"Build and Run"** → choose **fenix8** from the device list.
4. The simulator opens automatically.

### Command line

```bash
# From inside garmin-activity-timer/
monkeyc \
  -o ActivityTimer.prg \
  -f monkey.jungle \
  -y /path/to/developer_key.der \
  -d fenix8

# Run in simulator
monkeydos ActivityTimer.prg fenix8
```

### Sideload to a real Fenix 8

```bash
monkeyc \
  -o ActivityTimer.prg \
  -f monkey.jungle \
  -y /path/to/developer_key.der \
  -d fenix8

# Copy the .prg file to GARMIN/APPS/ on the watch via USB
```

## Customisation ideas

- **Intervals**: add configurable work/rest interval alerts
- **FIT recording**: log the session using `Toybox.ActivityRecording`
- **Heart rate**: overlay live HR from `Toybox.ActivityMonitor`
- **Vibration alerts**: pulse the motor on each lap via `Toybox.Attention`
- **Settings menu**: let the user pick a countdown target time

## API reference

- [Connect IQ API Docs](https://developer.garmin.com/connect-iq/api-docs/)
- [Monkey C Language Guide](https://developer.garmin.com/connect-iq/monkey-c/)
- [Fenix 8 Device Reference](https://developer.garmin.com/connect-iq/compatible-devices/)

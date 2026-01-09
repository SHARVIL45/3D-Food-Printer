# Firmware Setup Guide

## Overview

This guide covers the configuration and installation of Marlin firmware for the 3D food printer.

## Prerequisites

- Arduino IDE installed
- USB cable for Arduino Mega
- Text editor (VS Code recommended)
- Basic understanding of C/C++

## Marlin Firmware Version

This project uses **Marlin 1.1.9.1** (legacy) and **Marlin 2.1.2.5** (current).

- **Marlin 1.1.9.1**: Located in `3D-PRINTER/Marlin-1.1.9.1/`
- **Marlin 2.1.2.5**: Located in `code/Marlin-2.1.2.5/`

### Recommended: Start with Marlin 1.1.9.1
For beginners, Marlin 1.1.9.1 is more stable and easier to configure.

## Installation Steps

### 1. Install Arduino IDE

Download and install from [arduino.cc](https://www.arduino.cc/en/software)

### 2. Install Required Libraries

Open Arduino IDE:
1. Go to **Sketch → Include Library → Manage Libraries**
2. Install:
   - U8glib (for display, if using)
   - Any additional libraries listed in the Marlin documentation

### 3. Open Marlin Firmware

1. Navigate to `3D-PRINTER/Marlin-1.1.9.1/Marlin/`
2. Open `Marlin.ino` in Arduino IDE
3. All related files will load automatically

### 4. Board Selection

In Arduino IDE:
1. **Tools → Board → Arduino AVR Boards → Arduino Mega or Mega 2560**
2. **Tools → Processor → ATmega2560**
3. **Tools → Port → [Select your COM port]**

## Configuration Files

### Main Configuration Files

1. **Configuration.h** - Primary settings
2. **Configuration_adv.h** - Advanced features
3. **pins_RAMPS.h** - Pin definitions (usually don't need to modify)

## Key Configuration Settings

### Configuration.h

Open `Configuration.h` and modify the following:

#### 1. Board Selection
```cpp
#ifndef MOTHERBOARD
  #define MOTHERBOARD BOARD_RAMPS_14_EFB
#endif
```

#### 2. Serial Communication
```cpp
#define BAUDRATE 115200
```

#### 3. Extruder Configuration
```cpp
// Number of extruders
#define EXTRUDERS 1

// For food printing, disable temperature control
// Comment out or set to 0 if not using heated extrusion
#define TEMP_SENSOR_0 0    // 0 = disabled
#define TEMP_SENSOR_BED 0  // 0 = disabled (no heated bed)

// Prevent cold extrusion (disable for food printing)
#define PREVENT_COLD_EXTRUSION
#define EXTRUDE_MINTEMP 0  // Set to 0 to allow extrusion at any temp
```

#### 4. Movement Settings
```cpp
// Steps per unit (calibrate these values!)
#define DEFAULT_AXIS_STEPS_PER_UNIT   { 80, 80, 400, 93 }
// Format: { X, Y, Z, E }
// These are example values - you must calibrate for your setup

// Maximum feedrates (mm/s)
#define DEFAULT_MAX_FEEDRATE          { 200, 200, 5, 25 }

// Maximum acceleration (mm/s²)
#define DEFAULT_MAX_ACCELERATION      { 1000, 1000, 100, 3000 }

// Default acceleration for printing moves
#define DEFAULT_ACCELERATION          500
#define DEFAULT_RETRACT_ACCELERATION  1000
#define DEFAULT_TRAVEL_ACCELERATION   1000
```

#### 5. Machine Dimensions
```cpp
// Travel limits (mm) - adjust to your printer size
#define X_BED_SIZE 200
#define Y_BED_SIZE 200
#define Z_MAX_POS 200

// Home position
#define X_MIN_POS 0
#define Y_MIN_POS 0
#define Z_MIN_POS 0
```

#### 6. Endstop Configuration
```cpp
// Endstop settings
#define USE_XMIN_PLUG
#define USE_YMIN_PLUG
#define USE_ZMIN_PLUG

// Endstop inverting
#define X_MIN_ENDSTOP_INVERTING false  // Set to true if using NC
#define Y_MIN_ENDSTOP_INVERTING false
#define Z_MIN_ENDSTOP_INVERTING false
```

#### 7. Homing Direction
```cpp
#define X_HOME_DIR -1  // -1 = min, 1 = max
#define Y_HOME_DIR -1
#define Z_HOME_DIR -1
```

#### 8. Motor Direction
```cpp
// If motors move in wrong direction, invert here
#define INVERT_X_DIR false
#define INVERT_Y_DIR false
#define INVERT_Z_DIR false
#define INVERT_E0_DIR false
```

### Configuration_adv.h

#### 1. Stepper Driver Settings
```cpp
// Microstepping mode (usually 16)
#define MICROSTEP_MODES { 16, 16, 16, 16, 16 }
```

#### 2. Safety Features
```cpp
// Maximum time to wait for movement (ms)
#define DEFAULT_STEPPER_DEACTIVE_TIME 120
```

## Food-Specific Modifications

### Disable Temperature Features

For room-temperature food printing:

```cpp
// In Configuration.h
#define TEMP_SENSOR_0 0
#define TEMP_SENSOR_BED 0
#define PREVENT_COLD_EXTRUSION
#define EXTRUDE_MINTEMP 0
```

### Extrusion Tuning

For viscous materials like chocolate or dough:

```cpp
// Slower extrusion speeds
#define DEFAULT_MAX_FEEDRATE { 200, 200, 5, 15 }  // Reduced E to 15 mm/s

// Lower acceleration to prevent splattering
#define DEFAULT_ACCELERATION 300
```

## Compilation and Upload

### 1. Verify/Compile

1. Click **Verify** (✓) button in Arduino IDE
2. Check for errors in the console
3. Fix any errors (usually typos or missing definitions)

### 2. Upload to Arduino

1. Connect Arduino Mega via USB
2. Select correct COM port
3. Click **Upload** (→) button
4. Wait for "Done uploading" message

### 3. Test Connection

Open **Tools → Serial Monitor**:
- Set baud rate to **115200**
- Type `M115` and press Enter
- Should see firmware version and capabilities

## Common Compilation Errors

### Error: "TEMP_SENSOR_0 not defined"
**Fix**: Ensure `#define TEMP_SENSOR_0 0` is present

### Error: "Bed size too large"
**Fix**: Reduce `X_BED_SIZE` and `Y_BED_SIZE` values

### Error: "EEPROM size exceeded"
**Fix**: Disable unused features in Configuration.h

## Testing Commands

After uploading, test basic functionality via Serial Monitor:

```gcode
M115        // Get firmware info
M119        // Check endstop status
G28         // Home all axes (BE CAREFUL - motors will move!)
M92         // Display steps per unit
M503        // Display all settings
```

## Storing Settings to EEPROM

After calibration, save settings:

```gcode
M500        // Save to EEPROM
M501        // Load from EEPROM
M502        // Reset to defaults
M503        // Display current settings
```

## Troubleshooting

### Motors Don't Move
1. Check `MOTHERBOARD` definition
2. Verify `INVERT_X_DIR` settings
3. Test with `G1 X10 F1000`

### Endstops Not Working
1. Check `X_MIN_ENDSTOP_INVERTING`
2. Use `M119` to test endstop states
3. Verify wiring

### Compilation Takes Forever
1. Close other programs
2. Use faster computer
3. Consider using PlatformIO instead of Arduino IDE

## Alternative: PlatformIO

For advanced users, PlatformIO offers faster compilation:

1. Install VS Code
2. Install PlatformIO extension
3. Open project folder
4. Click "Build" and "Upload"

See `platformio.ini` in the project folder.

## Next Steps

After firmware configuration:
1. ➡️ Proceed to [Calibration Guide](CALIBRATION.md)
2. ➡️ Test with [First Print Guide](FIRST_PRINT.md)

## Additional Resources

- [Marlin Documentation](https://marlinfw.org/docs/configuration/configuration.html)
- [RepRap G-code Reference](https://reprap.org/wiki/G-code)
- [RAMPS 1.4 Wiring Guide](https://reprap.org/wiki/RAMPS_1.4)

# Calibration Guide

## Overview

Proper calibration is essential for accurate 3D food printing. This guide covers all necessary calibration steps.

## Prerequisites

- Firmware uploaded and working
- Pronterface or similar host software installed
- Measuring tools (ruler, calipers)
- Test material for extrusion

## Safety First

⚠️ **Before starting:**
- Ensure emergency stop is accessible
- Keep fingers away from moving parts
- Start with slow speeds
- Monitor all movements

## Step 1: Endstop Testing

### Check Endstop Status

```gcode
M119    // Check endstop status
```

**Expected output:**
```
x_min: OPEN or TRIGGERED
y_min: OPEN or TRIGGERED  
z_min: OPEN or TRIGGERED
```

**OPEN** = not pressed, **TRIGGERED** = pressed

### Test Each Endstop

1. Send `M119`
2. Manually press X endstop
3. Send `M119` again - should show TRIGGERED
4. Repeat for Y and Z

### Fix If Not Working

If endstops don't trigger:
1. Check wiring
2. Try inverting in firmware:
   ```cpp
   #define X_MIN_ENDSTOP_INVERTING true
   ```

## Step 2: Motor Direction Test

### Test Each Axis Individually

#### X-Axis
```gcode
G91           // Relative positioning
G1 X10 F1000  // Move 10mm in positive X
```
- Should move **away** from X endstop
- If moves toward endstop, invert in firmware:
  ```cpp
  #define INVERT_X_DIR true
  ```

#### Y-Axis
```gcode
G91
G1 Y10 F1000
```

#### Z-Axis
```gcode
G91
G1 Z10 F1000
```
- Should move **UP** (away from bed)

### Test Extruder
```gcode
G91
G1 E10 F100  // Extrude 10mm
```
- Plunger should push **down** (extrude)
- If retracts, invert:
  ```cpp
  #define INVERT_E0_DIR true
  ```

## Step 3: Steps Per Unit Calibration

This is the most important calibration!

### What Are Steps Per Unit?

Number of motor steps needed to move 1mm.

Current values (from `M503`):
```
M92 X80.00 Y80.00 Z400.00 E93.00
```

### Calibrate X and Y Axes

1. **Home the printer**
   ```gcode
   G28 X Y
   ```

2. **Mark starting position** on the frame

3. **Command 100mm movement**
   ```gcode
   G91
   G1 X100 F1000
   ```

4. **Measure actual movement**
   - Use ruler or calipers
   - Example: Moved 95mm instead of 100mm

5. **Calculate new steps/mm**
   ```
   New Steps = (Current Steps × Requested Distance) / Actual Distance
   New Steps = (80 × 100) / 95
   New Steps = 84.21
   ```

6. **Update firmware or EEPROM**
   ```gcode
   M92 X84.21      // Set new value
   M500            // Save to EEPROM
   ```

7. **Test again** - should now move exactly 100mm

8. **Repeat for Y-axis**

### Calibrate Z-Axis

Same process as X/Y, but:
- Use smaller distances (10-20mm)
- Movement is slower
- Accuracy is critical!

```gcode
G28 Z           // Home Z
G91
G1 Z10 F100     // Move 10mm
```

### Calibrate Extruder (E-axis)

This is trickier with food materials!

#### Method 1: Direct Measurement

1. **Mark plunger position**
2. **Command extrusion**
   ```gcode
   G91
   G1 E10 F50    // Extrude 10mm
   ```
3. **Measure actual plunger movement**
4. **Calculate new E steps** (same formula as X/Y)
5. **Update**
   ```gcode
   M92 E95.00
   M500
   ```

#### Method 2: Extrusion Test

1. **Extrude a line of material**
   ```gcode
   G1 E50 F30    // Extrude 50mm worth
   ```
2. **Weigh or measure the output**
3. **Adjust E steps until consistent**

## Step 4: Speed and Acceleration Tuning

### Maximum Speed Test

Test each axis to find maximum reliable speed:

```gcode
G28                    // Home all
G90                    // Absolute positioning
G1 X100 F3000         // Try 3000 mm/min (50 mm/s)
```

Gradually increase speed until:
- Motor starts skipping
- Movement becomes jerky
- Quality degrades

Set max speed to **80% of failure point**.

### Update Max Speeds

```gcode
M203 X200 Y200 Z5 E25    // Set max feedrates (mm/s)
M500                      // Save
```

### Acceleration Tuning

Lower acceleration = smoother movement, less ringing

```gcode
M204 P300 T1000    // P=printing, T=travel
M500
```

For food printing, start with:
- **Print acceleration**: 300 mm/s²
- **Travel acceleration**: 1000 mm/s²
- **Retract acceleration**: 500 mm/s²

## Step 5: Home Position and Bed Limits

### Set Home Offsets

```gcode
G28              // Home all axes
G1 X0 Y0 Z0      // Move to 0,0,0
```

Check if nozzle is at desired origin point. Adjust if needed:

```gcode
M206 X-5 Y-5     // Offset home position
M500
```

### Verify Bed Limits

```gcode
G28                          // Home
G1 X200 Y200 Z100 F3000     // Move to max positions
```

Ensure:
- X and Y don't hit frame
- Z doesn't crash into bed
- Adjust `X_BED_SIZE`, etc. in firmware if needed

## Step 6: Extrusion Tuning for Food

### Chocolate Extrusion

**Temperature**: Room temp or slightly warmed
**Speed**: 10-30 mm/s
**Retraction**: 1-2mm at slow speed

Test settings:
```gcode
M302 S0          // Allow cold extrusion
G1 E10 F600      // Extrude at 10mm/s
```

### Dough Extrusion

**Speed**: 5-15 mm/s (very slow!)
**Pressure**: Higher - may need more force

### Finding Optimal Flow Rate

Print test patterns and adjust:
```gcode
M221 S100    // 100% flow (default)
M221 S110    // 110% flow (more material)
M221 S90     // 90% flow (less material)
```

## Step 7: First Movement Test

### Homing Test

```gcode
G28 X     // Home X only
G28 Y     // Home Y only
G28 Z     // Home Z only (be careful!)
G28       // Home all axes
```

Watch for:
- Smooth movement
- Proper endstop triggering
- No crashing

### Square Test Pattern

Test accuracy with a square:

```gcode
G28              // Home
G90              // Absolute mode
G1 Z10 F500      // Lift Z
G1 X0 Y0 F3000   // Go to corner
G1 Z5            // Lower
G1 X50 Y0        // Line 1
G1 X50 Y50       // Line 2
G1 X0 Y50        // Line 3
G1 X0 Y0         // Line 4 (complete square)
G1 Z20           // Lift
```

Measure the square:
- Should be 50mm × 50mm
- Corners should be 90°
- Adjust steps/mm if not accurate

## Step 8: Document Your Settings

After calibration, save all values:

```gcode
M503    // Display all settings
```

Copy output to a text file for backup!

**Key values to record:**
- Steps per mm: M92
- Max feedrate: M203
- Max acceleration: M201
- Default acceleration: M204
- Home offsets: M206

## Calibration Checklist

- [ ] Endstops tested and working
- [ ] All motors move in correct direction
- [ ] X-axis steps/mm calibrated
- [ ] Y-axis steps/mm calibrated
- [ ] Z-axis steps/mm calibrated
- [ ] E-axis steps/mm calibrated
- [ ] Max speeds tested and set
- [ ] Acceleration tuned
- [ ] Home position verified
- [ ] Bed limits tested
- [ ] Extrusion flow tested with food material
- [ ] Settings saved to EEPROM
- [ ] Backup of settings created

## Common Issues

### Motors Skip Steps
- Vref too low → adjust stepper drivers
- Speed too high → reduce feedrate
- Acceleration too high → reduce

### Inconsistent Extrusion
- E steps not calibrated
- Material inconsistent
- Temperature affecting viscosity

### Axes Not Square
- Frame not square mechanically
- Belt tension uneven
- Steps/mm different on paired motors

## Next Steps

Congratulations! Your printer is calibrated.

1. ➡️ Proceed to [First Print Guide](FIRST_PRINT.md)
2. ➡️ Try sample G-code files in project
3. ➡️ Learn [slicing for food printing](SLICING.md)

## Maintenance Calibration

Re-calibrate:
- After any mechanical changes
- If print quality degrades
- Every 3-6 months
- After changing materials

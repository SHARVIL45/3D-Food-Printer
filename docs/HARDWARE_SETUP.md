# Hardware Setup Guide

## Table of Contents
1. [Bill of Materials](#bill-of-materials)
2. [Assembly Instructions](#assembly-instructions)
3. [Wiring Diagram](#wiring-diagram)
4. [Safety Precautions](#safety-precautions)

## Bill of Materials

### Electronics

| Item | Quantity | Specifications | Notes |
|------|----------|----------------|-------|
| Arduino Mega 2560 | 1 | ATmega2560 microcontroller | Original or compatible |
| RAMPS 1.4 | 1 | Shield for Arduino Mega | Check version compatibility |
| A4988/DRV8825 Drivers | 4 | Stepper motor drivers | DRV8825 recommended for smoother operation |
| NEMA 17 Motors | 4 | 1.8° step angle, 1.5-2A | 3 for axes, 1 for extruder |
| Power Supply | 1 | 12V/24V, 15A+ | 24V recommended for better performance |
| Endstops | 3 | Mechanical or optical | For X, Y, Z axes |
| Cables & Connectors | As needed | AWG 18-22 for motors | Quality connectors prevent issues |

### Mechanical Components

| Item | Quantity | Specifications | Notes |
|------|----------|----------------|-------|
| Aluminum Extrusions | As needed | 20x20mm or 20x40mm | For frame construction |
| Linear Rails | 6+ | MGN12 or similar | X, Y, Z axes (2 per axis minimum) |
| Lead Screws | 1-2 | 8mm T8 or similar | For Z-axis |
| Belts | 2 | GT2, 6mm width | For X and Y axes |
| Pulleys | 4+ | GT2, 20 teeth | 2 per axis (X, Y) |
| Bearings | As needed | 608ZZ or LM8UU | For smooth motion |

### Extrusion System

| Item | Quantity | Specifications | Notes |
|------|----------|----------------|-------|
| Syringe or Cartridge | 1+ | Food-grade plastic | For holding material |
| Extrusion Nozzle | 1+ | Various sizes | Start with 2-3mm diameter |
| Plunger Drive | 1 | Stepper-driven | Connected to extruder motor |

## Assembly Instructions

### Step 1: Frame Construction

1. Cut aluminum extrusions to required lengths
2. Assemble base frame using corner brackets
3. Build vertical supports for Z-axis
4. Ensure frame is square and level

### Step 2: Linear Motion System

#### X-Axis
1. Mount linear rails on X-axis beam
2. Install belt and pulleys
3. Attach motor to one end
4. Mount idler pulley on opposite end
5. Install X-carriage with bearings

#### Y-Axis
1. Mount Y-axis rails on base
2. Install belt system similar to X-axis
3. Attach print bed platform

#### Z-Axis
1. Install lead screws with couplers
2. Mount linear rails for Z-carriage
3. Connect Z-motor(s)
4. Attach X-axis assembly to Z-carriage

### Step 3: Electronics Installation

#### RAMPS 1.4 Setup
1. **Install Stepper Drivers**
   - Insert drivers with correct orientation (check RAMPS diagram)
   - Adjust Vref for proper current:
     - A4988: Vref = Max Current × 0.4
     - DRV8825: Vref = Max Current × 0.5
   - Example: For 1.5A motor with A4988: Vref = 1.5 × 0.4 = 0.6V

2. **Mount RAMPS on Arduino Mega**
   - Align pins carefully
   - Press down firmly but gently
   - Ensure no bent pins

3. **Connect Motors**
   ```
   X-Axis Motor → X Motor Port (RAMPS)
   Y-Axis Motor → Y Motor Port
   Z-Axis Motor → Z Motor Port
   Extruder Motor → E0 Motor Port
   ```

4. **Connect Endstops**
   ```
   X Endstop → X Min (or X Max)
   Y Endstop → Y Min (or Y Max)
   Z Endstop → Z Min
   ```
   - Normally Closed (NC) recommended for safety

5. **Power Connection**
   - Connect 12V/24V to RAMPS power input
   - ⚠️ **CHECK POLARITY!**
   - Use proper gauge wire (18-20 AWG minimum)
   - Add fuse for safety

### Step 4: Extrusion System

1. Mount syringe holder to X-carriage
2. Connect plunger drive to extruder motor
3. Ensure smooth plunger movement
4. Install extrusion nozzle

## Wiring Diagram

```
┌─────────────────────────────────────┐
│         POWER SUPPLY (12V/24V)      │
│              + (Red)                 │
│              - (Black)               │
└──────┬──────────────┬────────────────┘
       │              │
       │              │
       ▼              ▼
┌─────────────────────────────┐
│       RAMPS 1.4 BOARD       │
│                              │
│  ┌────┬────┬────┬────┐      │
│  │ X  │ Y  │ Z  │ E0 │      │ ← Stepper Drivers
│  └────┴────┴────┴────┘      │
│                              │
│  Motors:                     │
│    X → NEMA 17 (X-Axis)     │
│    Y → NEMA 17 (Y-Axis)     │
│    Z → NEMA 17 (Z-Axis)     │
│    E0 → NEMA 17 (Extruder)  │
│                              │
│  Endstops:                   │
│    X Min ← Microswitch       │
│    Y Min ← Microswitch       │
│    Z Min ← Microswitch       │
│                              │
└──────────┬──────────────────┘
           │
           ▼
    ┌──────────────┐
    │ Arduino Mega │
    │     2560     │
    └──────┬───────┘
           │
           ▼
       USB to PC
```

## Pin Configuration (RAMPS 1.4)

| Function | Pin | Notes |
|----------|-----|-------|
| X Step | 54 (A0) | |
| X Dir | 55 (A1) | |
| X Enable | 38 | |
| X Min | 3 | Endstop |
| Y Step | 60 (A6) | |
| Y Dir | 61 (A7) | |
| Y Enable | 56 (A2) | |
| Y Min | 14 | Endstop |
| Z Step | 46 | |
| Z Dir | 48 | |
| Z Enable | 62 (A8) | |
| Z Min | 18 | Endstop |
| E0 Step | 26 | Extruder |
| E0 Dir | 28 | |
| E0 Enable | 24 | |

## Safety Precautions

### Electrical Safety
- ⚠️ Always disconnect power before making connections
- Use proper wire gauge for current requirements
- Double-check polarity on all connections
- Install a fuse on power supply line
- Ensure proper grounding

### Mechanical Safety
- Keep fingers away from moving parts
- Install emergency stop button
- Secure all cables away from moving components
- Ensure stable mounting of all components
- Test each axis individually before full operation

### Food Safety
- Use only food-grade materials for all parts touching food
- Clean thoroughly between uses
- Follow local health regulations
- Don't use printer for anything else after food use

## Troubleshooting

### Motors Not Moving
1. Check driver orientation
2. Verify Vref voltage
3. Check motor connections
4. Ensure enable pin is working

### Endstops Not Working
1. Check wiring
2. Test with multimeter
3. Verify pin configuration in firmware
4. Check NC vs NO configuration

### Inconsistent Movement
1. Check belt tension
2. Verify motor current (Vref)
3. Ensure mechanical parts move smoothly
4. Check for loose pulleys or couplers

## Next Steps

After hardware assembly:
1. ➡️ Proceed to [Firmware Configuration](FIRMWARE_SETUP.md)
2. ➡️ Follow [Calibration Guide](CALIBRATION.md)
3. ➡️ Review [First Print Guide](FIRST_PRINT.md)

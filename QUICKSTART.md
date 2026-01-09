# Quick Start Guide

## 🚀 Get Started in 5 Steps

### Step 1: Assemble Hardware
Follow the [Hardware Setup Guide](docs/HARDWARE_SETUP.md) to build your printer.

**Estimated Time**: 4-8 hours

### Step 2: Configure Firmware
Upload and configure Marlin firmware following the [Firmware Setup Guide](docs/FIRMWARE_SETUP.md).

**Estimated Time**: 1-2 hours

### Step 3: Calibrate
Calibrate all axes and extrusion using the [Calibration Guide](docs/CALIBRATION.md).

**Estimated Time**: 2-3 hours

### Step 4: Test Print
Run your first test print - start with simple shapes!

**Estimated Time**: 30 minutes

### Step 5: Experiment
Try different materials and designs. Share your results!

## ⚡ Essential Commands

### Connection
```gcode
// Test connection
M115        // Get firmware info
M119        // Check endstops
```

### Homing
```gcode
G28         // Home all axes
G28 X       // Home X only
G28 Y Z     // Home Y and Z
```

### Movement
```gcode
G90         // Absolute positioning
G91         // Relative positioning
G1 X50 Y50 F3000    // Move to X50, Y50 at 3000mm/min
```

### Extrusion
```gcode
M302 S0     // Allow cold extrusion
G1 E10 F100 // Extrude 10mm at 100mm/min
G1 E-5 F500 // Retract 5mm
```

### Settings
```gcode
M503        // Display current settings
M500        // Save settings to EEPROM
M501        // Load settings from EEPROM
M502        // Reset to defaults
```

## 📱 Software You'll Need

| Software | Purpose | Download |
|----------|---------|----------|
| Arduino IDE | Firmware upload | [arduino.cc](https://www.arduino.cc/) |
| Pronterface | Printer control | [pronterface.com](https://www.pronterface.com/) |
| Cura | Slicing (G-code generation) | [ultimaker.com/software/ultimaker-cura](https://ultimaker.com/software/ultimaker-cura) |

## 🎯 First Print Checklist

- [ ] Hardware assembled and wired
- [ ] Firmware uploaded successfully
- [ ] All axes move correctly
- [ ] Endstops tested
- [ ] Steps/mm calibrated
- [ ] Speeds and acceleration tuned
- [ ] Extrusion mechanism working
- [ ] Food material prepared
- [ ] G-code file ready
- [ ] Safety checked

## 🆘 Quick Troubleshooting

### Printer Won't Connect
1. Check USB cable
2. Verify COM port in device manager
3. Set baud rate to 115200
4. Try different USB port

### Motors Don't Move
1. Check power supply
2. Verify stepper drivers installed correctly
3. Adjust Vref on drivers
4. Check enable pins

### Endstops Not Working
1. Use M119 to check status
2. Verify wiring
3. Try inverting in firmware
4. Test with multimeter

### Poor Extrusion
1. Check E-steps calibration
2. Adjust material temperature
3. Verify material consistency
4. Clean nozzle

## 📚 Documentation Structure

```
docs/
├── HARDWARE_SETUP.md    - Assembly and wiring
├── FIRMWARE_SETUP.md    - Marlin configuration
├── CALIBRATION.md       - Complete calibration guide
└── (More guides coming soon!)
```

## 💡 Pro Tips

1. **Start Slow**: Use conservative speeds initially
2. **Test First**: Always test movements without material first
3. **Document**: Keep notes of your settings
4. **Backup**: Save firmware configurations
5. **Safety**: Keep emergency stop accessible
6. **Clean**: Maintain hygiene for food printing

## 🔗 Helpful Resources

- [Marlin Documentation](https://marlinfw.org/docs/)
- [RepRap Wiki](https://reprap.org/wiki/)
- [G-code Reference](https://marlinfw.org/meta/gcode/)
- [RAMPS 1.4 Guide](https://reprap.org/wiki/RAMPS_1.4)

## 🤝 Need Help?

- Check the documentation
- Search existing issues
- Create a new issue with details
- Join the community discussions

## ⭐ Next Steps

After your first successful print:
1. Experiment with different materials
2. Try more complex designs
3. Tune settings for quality
4. Share your results
5. Contribute improvements

---

**Ready to start?** Head to [Hardware Setup](docs/HARDWARE_SETUP.md)!

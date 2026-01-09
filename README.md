# 🍫 3D Food Printer Prototype

A functional 3D food printer capable of printing semi-solid edible materials such as chocolate and dough. This project demonstrates the application of additive manufacturing principles to food materials, with a focus on precise motion control, extrusion, and firmware-based automation.

![Project Status](https://img.shields.io/badge/status-prototype-yellow)
![License](https://img.shields.io/badge/license-Educational-blue)

## 📋 Table of Contents

- [Overview](#overview)
- [Project Objectives](#project-objectives)
- [Hardware Components](#hardware-components)
- [Software & Tools](#software--tools)
- [Working Principle](#working-principle)
- [Firmware Configuration](#firmware-configuration)
- [Setup Instructions](#setup-instructions)
- [Key Learnings](#key-learnings)
- [Future Enhancements](#future-enhancements)
- [Project Media](#project-media)
- [Contributing](#contributing)
- [License](#license)
- [Contact](#contact)

## 🎯 Overview

This project presents a prototype 3D food printer built using an Arduino Mega with a RAMPS 1.4 control board, driving NEMA 17 stepper motors for accurate multi-axis movement and material extrusion. The system bridges the gap between mechanical, electronic, and software systems to create a functional food printing solution.

## 🎯 Project Objectives

- ✅ Develop a functional 3D food printing prototype
- ✅ Implement G-code–based motion control
- ✅ Configure and customize Marlin firmware
- ✅ Gain hands-on experience in motion control and system integration
- ✅ Bridge the gap between mechanical, electronic, and software systems

## 🛠️ Hardware Components

| Component | Description |
|-----------|-------------|
| **Microcontroller** | Arduino Mega 2560 |
| **Control Board** | RAMPS 1.4 |
| **Motors** | NEMA 17 Stepper Motors (X, Y, Z, Extruder) |
| **Drivers** | A4988 / DRV8825 Stepper Motor Drivers |
| **Power Supply** | 12V / 24V DC Power Supply |
| **Frame** | Custom mechanical frame with linear motion components |
| **Extrusion System** | Food-grade extrusion mechanism for semi-solid materials |
| **Additional** | Endstops, wiring, connectors, and safety components |

### Circuit Diagram

```
Arduino Mega 2560
       |
       ↓
RAMPS 1.4 Board
       |
       ├─→ Stepper Driver (X-axis)
       ├─→ Stepper Driver (Y-axis)
       ├─→ Stepper Driver (Z-axis)
       ├─→ Stepper Driver (Extruder)
       ├─→ Endstops (X, Y, Z)
       └─→ Power Supply
```

## 💻 Software & Tools

- **Firmware**: [Marlin Firmware](https://marlinfw.org/) (custom configured)
- **IDE**: Arduino IDE
- **Host Software**: Pronterface (open-source printer control)
- **Slicing Software**: Cura / Slic3r for G-code generation
- **Configuration**: PlatformIO (optional, for advanced builds)

## ⚙️ Working Principle

```mermaid
graph LR
    A[3D Model] --> B[Slicing Software]
    B --> C[G-code File]
    C --> D[Pronterface]
    D --> E[Arduino Mega + Marlin]
    E --> F[RAMPS 1.4]
    F --> G[Stepper Motors]
    G --> H[Coordinated Movement]
    H --> I[Layer-by-Layer Printing]
```

1. **Model Preparation**: 3D models are sliced to generate G-code
2. **Command Transfer**: G-code commands are sent to the printer using Pronterface
3. **Interpretation**: Marlin firmware interprets the G-code instructions
4. **Motor Control**: Arduino Mega controls stepper motors via RAMPS 1.4
5. **Printing**: Coordinated X, Y, Z movement and extrusion deposit food material layer by layer

## 🔧 Firmware Configuration

The Marlin firmware has been customized for food printing with the following key configurations:

### Key Settings

- **Motor Steps per Unit**: Calibrated for precise movement
- **Axis Direction and Limits**: Configured for print bed dimensions
- **Extruder Control**: Optimized for semi-solid materials (chocolate, dough)
- **Movement Speed**: Tuned for food material viscosity
- **Acceleration**: Adjusted to prevent material dripping
- **Pin Mapping**: RAMPS 1.4 pin configuration for Arduino Mega

### Configuration Files

- `Configuration.h` - Main firmware settings
- `Configuration_adv.h` - Advanced features and tuning
- Custom modifications documented in `/docs`

## 📦 Setup Instructions

### Hardware Assembly

1. **Mount Components**
   - Assemble the mechanical frame
   - Install linear rails and bearings
   - Mount stepper motors on each axis

2. **Electronics Connection**
   - Connect RAMPS 1.4 to Arduino Mega
   - Install stepper drivers (check correct orientation!)
   - Wire stepper motors to drivers
   - Connect endstops
   - Connect power supply (⚠️ check polarity!)

3. **Extrusion System**
   - Install food-grade extrusion mechanism
   - Ensure food-safe materials throughout

### Software Setup

1. **Install Arduino IDE**
   ```bash
   Download from: https://www.arduino.cc/en/software
   ```

2. **Configure Marlin Firmware**
   ```bash
   cd 3D-PRINTER/Marlin-1.1.9.1/Marlin
   # Edit Configuration.h and Configuration_adv.h
   # Upload to Arduino Mega using Arduino IDE
   ```

3. **Install Pronterface**
   ```bash
   # Download from: https://www.pronterface.com/
   # Or install via: pip install printrun
   ```

4. **Test Connection**
   - Connect Arduino to PC via USB
   - Open Pronterface
   - Select correct COM port
   - Set baud rate (typically 115200)
   - Click "Connect"

### Calibration

1. **Home All Axes**: Use `G28` command
2. **Calibrate Steps/mm**: Use test prints and adjust in firmware
3. **Set Movement Speed**: Test and tune acceleration/speed
4. **Calibrate Extrusion**: Test food material flow rate

## 📚 Key Learnings

- ✅ **Stepper Motor Control**: Understanding step generation and synchronization
- ✅ **G-code Interpretation**: How CNC commands translate to movement
- ✅ **Firmware Configuration**: Deep dive into Marlin architecture
- ✅ **Mechanical Calibration**: Precision alignment and tuning
- ✅ **Embedded Systems Integration**: Bridging hardware and software
- ✅ **Material Science**: Working with non-standard printing materials

## 🚀 Future Enhancements

- [ ] **Closed-loop Control**: Implement encoders for position feedback
- [ ] **Precision Extrusion**: Improve flow rate control
- [ ] **Temperature Control**: Add heating elements for chocolate
- [ ] **Multi-Material Support**: Print with multiple food types
- [ ] **User Interface**: Add LCD screen or touchscreen interface
- [ ] **Safety Features**: Enhanced hygiene and safety mechanisms
- [ ] **Recipe Library**: Pre-configured settings for different materials
- [ ] **Web Interface**: Remote control and monitoring

## 📷 Project Media

### Hardware Assembly
![Hardware Setup](picture/WhatsApp%20Image%202026-01-09%20at%2023.24.11.jpeg)
*3D Food Printer Hardware Components*

![Printer Details](picture/WhatsApp%20Image%202026-01-09%20at%2023.40.18.jpeg)
*Mechanical Assembly and Electronics*

### Control Interface
![Pronterface Interface](picture/Screenshot%202026-01-10%20013941.png)
*Pronterface control software interface*

### Demonstration Video
[Watch the printer in action](picture/WhatsApp%20Video%202026-01-09%20at%2023.26.14.mp4)

> 📹 *Video: 3D Food Printer demonstration*

## 🤝 Contributing

Contributions, suggestions, and improvements are welcome! Here's how you can contribute:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add some AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Areas for Contribution

- Firmware optimizations
- Hardware design improvements
- Documentation enhancements
- New material profiles
- Bug fixes and testing

## 📄 License

This project is intended for **educational and experimental purposes only**. 

⚠️ **Important Notes**:
- Ensure all materials used are food-safe
- Follow local health and safety regulations
- This is a prototype - not certified for commercial food production
- Use at your own risk

## 📬 Contact

**Sharvil** - [@sharvil45](https://github.com/sharvil45)

Project Link: [https://github.com/sharvil45/3D-Food-Printer](https://github.com/sharvil45/3D-Food-Printer)

---

## 🙏 Acknowledgments

- [Marlin Firmware](https://marlinfw.org/) - Open-source 3D printer firmware
- [RepRap Project](https://reprap.org/) - Inspiration and knowledge base
- Open-source 3D printing community

---

**⭐ If you find this project interesting, please consider giving it a star!**

# Contributing to 3D Food Printer

Thank you for your interest in contributing to this project! 🎉

## How to Contribute

### Reporting Issues

Found a bug or have a suggestion? Please:

1. Check if the issue already exists
2. Create a new issue with:
   - Clear title and description
   - Steps to reproduce (for bugs)
   - Expected vs actual behavior
   - Your hardware/firmware configuration
   - Photos or videos if relevant

### Submitting Changes

1. **Fork the repository**
2. **Create a feature branch**
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. **Make your changes**
   - Write clear, commented code
   - Follow existing code style
   - Test your changes thoroughly
4. **Commit with clear messages**
   ```bash
   git commit -m "Add: Brief description of changes"
   ```
5. **Push to your fork**
   ```bash
   git push origin feature/your-feature-name
   ```
6. **Create a Pull Request**
   - Describe what changes you made
   - Reference any related issues
   - Include test results if applicable

## Code Style Guidelines

### Marlin Firmware Changes

- Follow Marlin's coding conventions
- Add comments for non-obvious changes
- Test on actual hardware when possible
- Document any new configuration options

### Documentation

- Use clear, concise language
- Include code examples where helpful
- Add images/diagrams for complex concepts
- Maintain consistent formatting

## Areas We Need Help With

### Priority Areas

1. **Firmware Optimization**
   - Improved extrusion algorithms
   - Better material handling
   - Temperature control integration

2. **Hardware Improvements**
   - Better extrusion mechanism designs
   - Food-safe component recommendations
   - Easier assembly methods

3. **Documentation**
   - More detailed calibration guides
   - Video tutorials
   - Troubleshooting tips
   - Translations to other languages

4. **Material Profiles**
   - Settings for different foods
   - Recipes and techniques
   - Material compatibility testing

5. **Software Tools**
   - Custom slicing profiles
   - G-code post-processors
   - Calibration utilities

### Medium Priority

- LCD/Display integration
- Web interface for control
- Safety features
- Auto-calibration routines

## Testing Your Contributions

Before submitting:

1. **Code Compiles**: Verify firmware compiles without errors
2. **Hardware Test**: Test on actual hardware if possible
3. **Documentation**: Update relevant docs
4. **Safety Check**: Ensure changes don't introduce hazards

## Community Guidelines

- Be respectful and constructive
- Help others learn and grow
- Share your results and learnings
- Credit others' contributions
- Focus on educational and experimental purposes

## Development Setup

### Prerequisites

- Arduino IDE or PlatformIO
- Git
- Text editor (VS Code recommended)
- Access to hardware (for testing)

### Setting Up

```bash
# Clone your fork
git clone https://github.com/YOUR-USERNAME/3D-Food-Printer.git
cd 3D-Food-Printer

# Add upstream remote
git remote add upstream https://github.com/sharvil45/3D-Food-Printer.git

# Create branch for changes
git checkout -b feature/my-feature
```

### Keeping Your Fork Updated

```bash
git fetch upstream
git checkout main
git merge upstream/main
git push origin main
```

## Recognition

Contributors will be acknowledged in:
- README.md
- Release notes
- Project documentation

## Questions?

- Open an issue for questions
- Start a discussion for broader topics
- Contact maintainer via GitHub

## License

By contributing, you agree that your contributions will be licensed under the same terms as the project (Educational/Experimental use).

---

Thank you for helping make this project better! 🙏

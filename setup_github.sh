#!/bin/bash
# Quick GitHub Setup Script for 3D Food Printer

echo "=== 3D Food Printer - GitHub Setup ==="
echo ""

# Initialize git if not already done
if [ ! -d .git ]; then
    echo "Initializing Git repository..."
    git init
else
    echo "Git repository already initialized."
fi

# Add all files
echo "Adding files to Git..."
git add .

# Create initial commit
echo "Creating initial commit..."
git commit -m "Initial commit: 3D Food Printer project with complete documentation"

# Add remote (replace YOUR_USERNAME with actual username)
echo ""
echo "IMPORTANT: Edit this script and replace 'YOUR_USERNAME' with 'sharvil45'"
echo ""
read -p "Press enter when ready to continue..."

git remote add origin https://github.com/sharvil45/3D-Food-Printer.git

# Set main branch
git branch -M main

# Push to GitHub
echo "Pushing to GitHub..."
echo "You will be prompted for your GitHub credentials:"
echo "- Username: sharvil45"
echo "- Password: Use your Personal Access Token (not your password!)"
echo ""
git push -u origin main

echo ""
echo "=== Setup Complete! ==="
echo "Visit: https://github.com/sharvil45/3D-Food-Printer"

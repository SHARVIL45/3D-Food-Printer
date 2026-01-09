# How to Push This Project to GitHub

This guide will help you create a repository on your GitHub account and push this project.

## Prerequisites

- Git installed on your computer
- GitHub account (sharvil45)
- Terminal/Command Prompt access

## Step-by-Step Instructions

### Step 1: Install Git (if not already installed)

**Windows:**
Download from [git-scm.com](https://git-scm.com/download/win)

**Verify installation:**
```bash
git --version
```

### Step 2: Configure Git (First Time Only)

```bash
git config --global user.name "Sharvil"
git config --global user.email "your-email@example.com"
```

### Step 3: Initialize Git Repository

Open terminal in your project directory (`d:\3D-Printer`):

```bash
cd d:\3D-Printer
git init
```

### Step 4: Add All Files

```bash
git add .
```

### Step 5: Create First Commit

```bash
git commit -m "Initial commit: 3D Food Printer project"
```

### Step 6: Create Repository on GitHub

1. Go to [github.com](https://github.com)
2. Log in to your account (sharvil45)
3. Click the **"+"** icon (top right) → **"New repository"**
4. Repository settings:
   - **Repository name**: `3D-Food-Printer` (or your preferred name)
   - **Description**: "A 3D food printer prototype using Arduino Mega and Marlin firmware"
   - **Visibility**: Public (or Private if you prefer)
   - ⚠️ **DO NOT** initialize with README, .gitignore, or license (we already have these)
5. Click **"Create repository"**

### Step 7: Link Local Repository to GitHub

GitHub will show you commands. Use these (replace `sharvil45` with your username if different):

```bash
git remote add origin https://github.com/sharvil45/3D-Food-Printer.git
git branch -M main
git push -u origin main
```

### Step 8: Enter GitHub Credentials

When prompted:
- **Username**: sharvil45
- **Password**: Use a **Personal Access Token** (not your password)

#### How to Create Personal Access Token:

1. Go to GitHub → Settings → Developer settings → Personal access tokens → Tokens (classic)
2. Click "Generate new token (classic)"
3. Set:
   - **Note**: "3D Printer Project"
   - **Expiration**: 90 days (or your preference)
   - **Scopes**: Check `repo` (all sub-options)
4. Click "Generate token"
5. **COPY THE TOKEN** (you won't see it again!)
6. Use this token as password when pushing

### Step 9: Verify Upload

Visit: `https://github.com/sharvil45/3D-Food-Printer`

You should see all your files!

## Making Future Updates

### After Making Changes:

```bash
# Check what changed
git status

# Add specific files
git add file1.txt file2.txt

# Or add all changes
git add .

# Commit with message
git commit -m "Description of changes"

# Push to GitHub
git push
```

### Common Git Commands

```bash
# Check status
git status

# View commit history
git log

# Discard changes to a file
git checkout -- filename

# Create a new branch
git checkout -b new-feature

# Switch branches
git checkout main

# Merge branch into main
git merge new-feature

# Pull latest changes
git pull
```

## Troubleshooting

### Error: "remote origin already exists"
```bash
git remote remove origin
git remote add origin https://github.com/sharvil45/3D-Food-Printer.git
```

### Error: "failed to push some refs"
```bash
git pull origin main --allow-unrelated-histories
git push -u origin main
```

### Error: "Authentication failed"
- Make sure you're using **Personal Access Token**, not password
- Token must have `repo` permissions
- Check username is correct

### Large File Warning
If you have large files (>100MB), you might need Git LFS:
```bash
git lfs install
git lfs track "*.gcode"
git add .gitattributes
git commit -m "Add Git LFS"
```

## File Size Recommendations

GitHub has limits:
- **Individual file**: max 100 MB
- **Repository**: recommended < 1 GB

If you have large files:
1. Add them to `.gitignore`
2. Host them elsewhere (Google Drive, etc.)
3. Link to them in README

## What Gets Uploaded

✅ **Included:**
- Source code (Marlin firmware)
- Documentation
- Configuration files
- README and guides
- Small images

❌ **Excluded** (via .gitignore):
- Compiled binaries (.hex, .elf)
- Build directories
- IDE temporary files
- Large test G-code files

## Repository Settings (After Upload)

### Add Topics (for discoverability):
1. Go to repository page
2. Click ⚙️ next to "About"
3. Add topics: `3d-printing`, `arduino`, `marlin-firmware`, `food-printer`, `ramps-14`, `maker`

### Enable Issues:
Settings → Features → ✅ Issues

### Add Description:
Settings → About → Add description and website

### Create Releases:
1. Go to "Releases"
2. Click "Create a new release"
3. Tag: `v1.0.0`
4. Title: "Initial Release - 3D Food Printer Prototype"
5. Description: Summarize features
6. Publish

## Sharing Your Repository

After uploading, share with:
```
https://github.com/sharvil45/3D-Food-Printer
```

## Making Repository Discoverable

1. **Add a banner image**: Create a nice header image
2. **Add demonstration videos**: Upload to YouTube, link in README
3. **Document your journey**: Blog posts, build logs
4. **Engage with community**: Respond to issues and PRs
5. **Share on social media**: Reddit, Twitter, LinkedIn

## Collaboration

To allow others to contribute:
1. They fork your repository
2. Make changes in their fork
3. Submit Pull Request
4. You review and merge

## Backup Strategy

Your code is now backed up on GitHub, but also:
1. Keep local copy
2. Consider GitHub Actions for auto-backup
3. Export releases periodically

---

## Quick Command Summary

```bash
# Initial setup (one time)
cd d:\3D-Printer
git init
git add .
git commit -m "Initial commit"
git remote add origin https://github.com/sharvil45/3D-Food-Printer.git
git push -u origin main

# Daily workflow
git add .
git commit -m "Your changes description"
git push
```

---

**Need Help?** Open an issue or check [GitHub Docs](https://docs.github.com/)

Good luck with your repository! 🚀

# 📤 GitHub Upload Guide

Step-by-step instructions to upload this project to GitHub.

---

## 🛠 Prerequisites

1. Install [Git](https://git-scm.com/downloads)
2. Create a free account at [github.com](https://github.com)

---

## 📋 Step-by-Step Instructions

### Step 1 — Create a New Repository on GitHub

1. Go to [github.com/new](https://github.com/new)
2. Fill in the form:
   - **Repository name:** `signal-noise-removal`
   - **Description:** `Signal Noise Removal System using Moving Average and Gaussian Filters in MATLAB`
   - **Visibility:** Public ✅
   - **DO NOT** check "Add a README" (we already have one)
3. Click **"Create repository"**

---

### Step 2 — Open a Terminal / Command Prompt

Navigate to the project folder:

```bash
cd path/to/signal-noise-removal
```

---

### Step 3 — Initialise Git and Upload

Run these commands one by one:

```bash
# Initialise a new Git repository
git init

# Add all files to staging
git add .

# Create your first commit
git commit -m "Initial commit: Signal Noise Removal System in MATLAB"

# Rename the default branch to 'main'
git branch -M main

# Connect to your GitHub repository (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/signal-noise-removal.git

# Push files to GitHub
git push -u origin main
```

---

### Step 4 — Add Topics/Tags on GitHub

After uploading, go to your repository page → click ⚙️ next to "About":

Add these topics:
```
matlab signal-processing noise-removal filter fft dsp
beginner portfolio university
```

---

### Step 5 — Add a Description & Website

In the "About" section, add:

> Signal Noise Removal System — removes Gaussian noise using Moving Average and Gaussian filters. Built in MATLAB with dark-themed visualisations.

---

## 🔄 How to Update Later

Whenever you make changes:

```bash
git add .
git commit -m "Update: describe what you changed"
git push
```

---

## 💡 Repository Name Ideas

| Name | Style |
|------|-------|
| `signal-noise-removal` | Clean & professional |
| `matlab-noise-filter` | Keyword-rich |
| `signal-denoising-matlab` | Descriptive |
| `dsp-noise-removal` | Engineering-style |
| `matlab-signal-processing` | Broad portfolio name |

---

## 🏷 Recommended GitHub Topics

```
matlab  signal-processing  noise-removal  low-pass-filter
gaussian-filter  fft  dsp  beginner  portfolio  university
```

---

That's it! Your project is now live on GitHub. 🎉
Share the link on your CV, LinkedIn, and university portfolio!

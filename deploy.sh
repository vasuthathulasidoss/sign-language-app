#!/bin/bash
# GitHub Deployment Script
# Quick deployment helper for Sign Language Recognition

echo "🚀 Sign Language Recognition - GitHub Deployment"
echo "=================================================="
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install Git first."
    echo "Download from: https://git-scm.com"
    exit 1
fi

echo "✅ Git is installed"
echo ""

# Get repository URL
read -p "Enter your GitHub repository URL: " REPO_URL

# Check if already a git repo
if [ -d ".git" ]; then
    echo "✅ Git already initialized"
    git remote set-url origin "$REPO_URL"
else
    echo "📦 Initializing Git..."
    git init
    git remote add origin "$REPO_URL"
fi

# Show status
echo ""
echo "📊 Current Status:"
git remote -v
echo ""

# Add all files
echo "📝 Adding files..."
git add .

# Show what will be committed
echo ""
echo "ℹ️  Files to be committed:"
git status

# Commit
read -p "Commit message (default: 'Initial commit'): " COMMIT_MSG
COMMIT_MSG="${COMMIT_MSG:=Initial commit: React & Flutter sign language recognition app}"
git commit -m "$COMMIT_MSG"

# Set main branch
echo ""
echo "🌿 Setting up main branch..."
git branch -M main

# Push
echo "🚀 Pushing to GitHub..."
git push -u origin main

echo ""
echo "✅ Deployment Complete!"
echo ""
echo "🎉 Your repository is now on GitHub!"
echo ""
echo "Repository: $REPO_URL"
echo ""
echo "📚 Next steps:"
echo "1. Visit your repository URL"
echo "2. Verify all files are there"
echo "3. Share the link with others"
echo "4. Enable branch protection (optional)"
echo ""
echo "Happy coding! 💜"

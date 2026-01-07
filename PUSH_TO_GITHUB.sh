#!/bin/bash

# Script to push TheNomadBudget.com to GitHub
# Repository: danilord416/the-nomad-budget

echo "🚀 Pushing TheNomadBudget.com to GitHub..."

# Navigate to project directory
cd /Users/danilord/Desktop/thenomadbudget.com

# Initialize git if not already done
if [ ! -d ".git" ]; then
    echo "📦 Initializing git repository..."
    git init
fi

# Add all files
echo "➕ Adding all files..."
git add .

# Create commit
echo "💾 Creating commit..."
git commit -m "Initial commit: Complete TheNomadBudget website with calculator, insurance, banking, about, and privacy pages"

# Add remote if not exists
if ! git remote | grep -q "origin"; then
    echo "🔗 Adding GitHub remote..."
    git remote add origin https://github.com/danilord416/the-nomad-budget.git
fi

# Set branch to main
git branch -M main

# Push to GitHub
echo "⬆️  Pushing to GitHub..."
git push -u origin main

echo "✅ Done! Your site is now on GitHub!"
echo "📝 Next step: Connect to Netlify (see DEPLOYMENT_GUIDE.md)"


#!/bin/bash

echo "🚀 GitHub Pages Quick Deploy"
echo "=========================="

# Initialize git if not already
if [ ! -d ".git" ]; then
    git init
    echo "📝 Git initialized"
fi

# Add all files
git add .
git commit -m "Deploy Tony+Co Catering website"

echo "📤 Next steps:"
echo "1. Create repo at github.com/new"
echo "2. Run: git remote add origin YOUR_REPO_URL"
echo "3. Run: git push -u origin main"
echo "4. Enable GitHub Pages in repo settings"
echo "5. Your site will be at: https://yourusername.github.io/repo-name"

echo ""
echo "✨ Or just use Netlify drag & drop - it's faster!"

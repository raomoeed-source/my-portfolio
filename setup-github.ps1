# Initialize Git repository
Write-Host "🚀 Setting up GitHub repository for your portfolio..." -ForegroundColor Cyan
Write-Host ""

# Navigate to portfolio directory
Set-Location "C:\Users\ADMIN\Desktop\New folder\portfolio"

# Check if Git is installed
if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Git is not installed!" -ForegroundColor Red
    Write-Host "📥 Please download and install Git from: https://git-scm.com/" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "After installing Git, run this script again." -ForegroundColor Yellow
    exit 1
}

Write-Host "✅ Git is installed" -ForegroundColor Green
Write-Host ""

# Initialize Git repository if not already initialized
if (-not (Test-Path ".git")) {
    Write-Host "📦 Initializing Git repository..." -ForegroundColor Cyan
    git init
    Write-Host "✅ Git repository initialized" -ForegroundColor Green
}
else {
    Write-Host "✅ Git repository already exists" -ForegroundColor Green
}
Write-Host ""

# Add all files
Write-Host "📁 Adding files to Git..." -ForegroundColor Cyan
git add .

# Create initial commit
Write-Host "💾 Creating commit..." -ForegroundColor Cyan
git commit -m "Initial portfolio commit with DEEPSAFE and Creator Hub galleries"

Write-Host ""
Write-Host "✅ Local Git repository is ready!" -ForegroundColor Green
Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkGray
Write-Host ""
Write-Host "📋 NEXT STEPS:" -ForegroundColor Yellow
Write-Host ""
Write-Host "1. Go to: https://github.com/new" -ForegroundColor White
Write-Host "2. Repository name: portfolio" -ForegroundColor White
Write-Host "3. Keep it PUBLIC" -ForegroundColor White
Write-Host "4. DO NOT initialize with README (we already have files)" -ForegroundColor White
Write-Host "5. Click 'Create repository'" -ForegroundColor White
Write-Host ""
Write-Host "6. After creating, run these commands:" -ForegroundColor Yellow
Write-Host ""
Write-Host "   git remote add origin https://github.com/Yraomoeed-source/portfolio.git" -ForegroundColor Cyan
Write-Host "   git branch -M main" -ForegroundColor Cyan
Write-Host "   git push -u origin main" -ForegroundColor Cyan
Write-Host ""
Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkGray
Write-Host ""
Write-Host "💡 Press ENTER when you've created the repository on GitHub..." -ForegroundColor Yellow
Read-Host

# Add remote and push
Write-Host ""
Write-Host "🔗 Connecting to GitHub..." -ForegroundColor Cyan
git remote add origin https://github.com/Yraomoeed-source/portfolio.git

Write-Host "🌿 Setting main branch..." -ForegroundColor Cyan
git branch -M main

Write-Host "📤 Pushing to GitHub..." -ForegroundColor Cyan
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "✅ Successfully pushed to GitHub! 🎉" -ForegroundColor Green
    Write-Host ""
    Write-Host "🌐 View your repository: https://github.com/Yraomoeed-source/portfolio" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor DarkGray
    Write-Host ""
    Write-Host "🚀 NEXT: Connect to Netlify for auto-deploy" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Go to: https://app.netlify.com/" -ForegroundColor White
    Write-Host "2. Click 'Add new site' → 'Import an existing project'" -ForegroundColor White
    Write-Host "3. Choose 'GitHub'" -ForegroundColor White
    Write-Host "4. Select your 'portfolio' repository" -ForegroundColor White
    Write-Host "5. Deploy settings:" -ForegroundColor White
    Write-Host "   - Build command: (leave empty)" -ForegroundColor DarkGray
    Write-Host "   - Publish directory: ." -ForegroundColor DarkGray
    Write-Host "6. Click 'Deploy site'" -ForegroundColor White
    Write-Host ""
    Write-Host "Your portfolio will be live in 30-60 seconds! ✨" -ForegroundColor Cyan
}
else {
    Write-Host ""
    Write-Host "❌ Push failed!" -ForegroundColor Red
    Write-Host "This usually means the repository doesn't exist yet on GitHub." -ForegroundColor Yellow
    Write-Host "Please create it first at: https://github.com/new" -ForegroundColor Yellow
}

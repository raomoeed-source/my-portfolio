# Portfolio Deployment Script for Netlify
# Run this script to deploy your portfolio to production

Write-Host "Deploying Abdul Moeed Khan's Portfolio to Netlify..." -ForegroundColor Cyan
Write-Host ""

# Check if Netlify CLI is installed
if (-not (Get-Command netlify -ErrorAction SilentlyContinue)) {
    Write-Host "Netlify CLI not found!" -ForegroundColor Red
    Write-Host "Installing Netlify CLI..." -ForegroundColor Yellow
    npm install -g netlify-cli

    if ($LASTEXITCODE -ne 0) {
        Write-Host "Failed to install Netlify CLI" -ForegroundColor Red
        Write-Host "Please install Node.js first: https://nodejs.org/" -ForegroundColor Yellow
        exit 1
    }
}

# Navigate to portfolio directory
$portfolioPath = "C:\Users\ADMIN\Desktop\New folder\portfolio"
Set-Location $portfolioPath

Write-Host "Current directory: $portfolioPath" -ForegroundColor Green
Write-Host ""

# Check if user is logged in
Write-Host "Checking Netlify authentication..." -ForegroundColor Cyan
netlify status

if ($LASTEXITCODE -ne 0) {
    Write-Host "Please login to Netlify..." -ForegroundColor Yellow
    netlify login
}

Write-Host ""
Write-Host "Deploying to production..." -ForegroundColor Cyan
netlify deploy --prod

if ($LASTEXITCODE -eq 0) {
    Write-Host ""
    Write-Host "Deployment successful!" -ForegroundColor Green
    Write-Host "Your portfolio is now live!" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "To view deployment details, run: netlify open" -ForegroundColor Yellow
} else {
    Write-Host ""
    Write-Host "Deployment failed!" -ForegroundColor Red
    Write-Host "Check the error messages above for details." -ForegroundColor Yellow
}

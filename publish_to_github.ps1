param(
    [string]$Owner = "nitikorn20",
    [string]$Repo = "human-machine-display-tesaiot-dev-kit-interactive-examples"
)

$ErrorActionPreference = "Stop"

$repoFullName = "$Owner/$Repo"
$remoteUrl = "https://github.com/$repoFullName.git"
$branches = @(
    "main",
    "ep01-dps368-monitor",
    "ep02-bmi270-motion-visual",
    "ep03-sht40-indicator",
    "ep04-bmm350-compass",
    "ep05-bmi270-radar-view",
    "ep06-digital-mic-probe",
    "ep07-sensorhub-final"
)

Write-Host "Checking GitHub authentication..."
gh auth status | Out-Null

$repoExists = $true
try {
    gh repo view $repoFullName | Out-Null
} catch {
    $repoExists = $false
}

if (-not $repoExists) {
    Write-Host "Creating GitHub repository $repoFullName ..."
    gh repo create $repoFullName --public --source . --remote origin --push
} else {
    Write-Host "Repository already exists: $repoFullName"
    $originExists = $true
    try {
        git remote get-url origin | Out-Null
    } catch {
        $originExists = $false
    }

    if ($originExists) {
        git remote set-url origin $remoteUrl
    } else {
        git remote add origin $remoteUrl
    }

    git push -u origin main
}

foreach ($branch in $branches) {
    Write-Host "Pushing $branch ..."
    git push -u origin $branch
}

Write-Host "Setting default branch to main ..."
gh repo edit $repoFullName --default-branch main

Write-Host "Done: https://github.com/$repoFullName"

# Script voor training

# Variabelen
$BranchName = "fb/merge-conflict"
$FileName = "Module2.md"

Write-Host "=== Training Script ===" -ForegroundColor Blue

# Stap 0: Zorg dat we op main/master branch zijn
git checkout main 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "Fout: Kan niet naar main branch gaan." -ForegroundColor Red
    exit 1
}

Write-Host "Branch wordt aangemaakt vanaf main..." -ForegroundColor Cyan

# Stap 1: Nieuwe branch aanmaken vanaf main
git checkout -b $BranchName 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "Fout bij uitvoeren script." -ForegroundColor Red
    exit 1
}

# Stap 2: Module2.md bestand aanmaken
$FileContent = @"
# Module 2 - oefeningen

1. Git commit hash: 123456789
2. Bestand kan je door git laten negeren via: Dit kan niet..
3. De branch van de simulatie heet: feature-branch
4. Merge conflicten zijn: Vervelend, maar ik weet hoe ik ze op moet lossen!
"@

$FileContent | Out-File -FilePath $FileName -Encoding UTF8

if ($LASTEXITCODE -ne 0) {
    Write-Host "Fout bij uitvoeren script." -ForegroundColor Red
    exit 1
}

# Stap 3: Bestand toevoegen aan staging
git add $FileName 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "Fout bij uitvoeren script." -ForegroundColor Red
    exit 1
}

# Stap 4: Commit maken
git commit -m "feat: voeg Module2 oefeningen toe" 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "Fout bij uitvoeren script." -ForegroundColor Red
    exit 1
}

# Stap 5: Branch pushen naar remote
git push -u origin $BranchName 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "Fout bij uitvoeren script." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "[OK] Script succesvol uitgevoerd!" -ForegroundColor Green
Write-Host ""
Write-Host "Tip: Gebruik git commandos om te ontdekken wat er is gebeurd."

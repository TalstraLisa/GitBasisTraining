# PowerShell Script voor Module 2 - Git Basis Training
# Dit script voert opdracht 2 t/m 5 uit

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "  Git Basis Training - Automatische Setup" -ForegroundColor Cyan
Write-Host "  Module 2: Opdracht 2 t/m 5" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# Controleer of Git is geïnstalleerd
try {
    $gitVersion = git --version
    Write-Host "Git gevonden: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "Git is niet geïnstalleerd. Installeer Git eerst." -ForegroundColor Red
    exit 1
}

Write-Host ""

# Vraag om GitHub username
$githubUsername = Read-Host "Voer je GitHub username in"
if ([string]::IsNullOrWhiteSpace($githubUsername)) {
    Write-Host "GitHub username is verplicht" -ForegroundColor Red
    exit 1
}

# Vraag om repository naam (optioneel, default = GitBasisTraining)
$repoName = Read-Host "Voer de repository naam in (druk Enter voor 'GitBasisTraining')"
if ([string]::IsNullOrWhiteSpace($repoName)) {
    $repoName = "GitBasisTraining"
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Yellow
Write-Host "  Configuratie:" -ForegroundColor Yellow
Write-Host "  - GitHub User: $githubUsername" -ForegroundColor Yellow
Write-Host "  - Repository: $repoName" -ForegroundColor Yellow
Write-Host "==================================================" -ForegroundColor Yellow
Write-Host ""

$confirmation = Read-Host "Doorgaan met deze instellingen? (j/n)"
if ($confirmation -ne 'j' -and $confirmation -ne 'J') {
    Write-Host "Script afgebroken door gebruiker" -ForegroundColor Yellow
    exit 0
}

Write-Host ""

# OPDRACHT 2: MAAK EEN REPO
Write-Host "OPDRACHT 2: Repository aanmaken" -ForegroundColor Cyan
Write-Host "--------------------------------------------" -ForegroundColor Gray

# Vraag waar de folder moet komen
$projectFolder = Read-Host "Voer het volledige pad in waar de '$repoName' folder moet komen (bijv. C:\Projects)"

# Controleer of de parent folder bestaat
if (-not (Test-Path $projectFolder)) {
    Write-Host "Folder '$projectFolder' bestaat niet" -ForegroundColor Red
    exit 1
}

$repoPath = Join-Path $projectFolder $repoName
# Controleer of de folder al bestaat
if (Test-Path $repoPath) {
    Write-Host "Folder '$repoPath' bestaat al!" -ForegroundColor Yellow
    $overwrite = Read-Host "Wil je de bestaande folder verwijderen en opnieuw beginnen? (j/n)"
    if ($overwrite -eq 'j' -or $overwrite -eq 'J') {
        Remove-Item -Path $repoPath -Recurse -Force
        Write-Host "Bestaande folder verwijderd" -ForegroundColor Green
    } else {
        Write-Host "Script afgebroken" -ForegroundColor Yellow
        exit 0
    }
}

# Maak de folder aan
New-Item -Path $repoPath -ItemType Directory | Out-Null
Write-Host "Folder '$repoName' aangemaakt" -ForegroundColor Green

# Navigeer naar de folder
Set-Location $repoPath

# Maak README.md aan
$readmeContent = "# $repoName`n`nDit is mijn Git basis training repository."
Set-Content -Path "README.md" -Value $readmeContent
Write-Host "README.md aangemaakt" -ForegroundColor Green

# Initialiseer Git
git init | Out-Null
Write-Host "Git repository geïnitialiseerd" -ForegroundColor Green

# Stage en commit README
git add README.md
git commit -m "Initial commit" | Out-Null
Write-Host "Initial commit gemaakt" -ForegroundColor Green

# Hernoem branch naar main (voor het geval het master is)
git branch -M main | Out-Null

# Voeg remote origin toe
$remoteUrl = "https://github.com/$githubUsername/$repoName.git"
git remote add origin $remoteUrl
Write-Host "Remote origin toegevoegd: $remoteUrl" -ForegroundColor Green

Write-Host ""
Write-Host "BELANGRIJK: Maak nu eerst een repository aan op GitHub met de naam '$repoName'" -ForegroundColor Yellow
Write-Host "  Ga naar: https://github.com/new" -ForegroundColor Yellow
Write-Host "  - Repository naam: $repoName" -ForegroundColor Yellow
Write-Host "  - Maak de repository LEEG aan (geen README, .gitignore of license)" -ForegroundColor Yellow
Write-Host ""
$continue = Read-Host "Druk op Enter wanneer je de repository op GitHub hebt aangemaakt"

# Push naar remote
try {
    git push -u origin main
    Write-Host "Repository gepushed naar GitHub" -ForegroundColor Green
} catch {
    Write-Host "Push gefaald. Controleer of de repository bestaat op GitHub en je ingelogd bent." -ForegroundColor Red
    Write-Host "  Je kunt later handmatig pushen met: git push -u origin main" -ForegroundColor Yellow
}

Write-Host ""

# OPDRACHT 3: MAAK LOKAAL EEN BRANCH
Write-Host "OPDRACHT 3: Branch aanmaken" -ForegroundColor Cyan
Write-Host "--------------------------------------------" -ForegroundColor Gray

# Maak en wissel naar nieuwe branch
git checkout -b fb/mijn-eerste-branch | Out-Null
Write-Host "Branch 'fb/mijn-eerste-branch' aangemaakt en uitgecheckt" -ForegroundColor Green

# Push branch naar remote
try {
    git push --set-upstream origin fb/mijn-eerste-branch | Out-Null
    Write-Host "Branch gepushed naar remote" -ForegroundColor Green
} catch {
    Write-Host "Push gefaald, maar branch is lokaal aangemaakt" -ForegroundColor Yellow
}

Write-Host ""

# OPDRACHT 4: WIJZIGINGEN MAKEN
Write-Host "OPDRACHT 4: Wijzigingen maken" -ForegroundColor Cyan
Write-Host "--------------------------------------------" -ForegroundColor Gray

# Maak Module2.md aan met template
$module2Content = @"
# Module 2 - oefeningen

1. Git commit hash: ####
2. Bestand kan je door git laten negeren via: ###
3. De branch van de simulatie heet: ###
4. Merge conflicten zijn: ###
"@

Set-Content -Path "Module2.md" -Value $module2Content
Write-Host "Module2.md aangemaakt met template" -ForegroundColor Green

# Stage en commit Module2.md
git add Module2.md
git commit -m "Voeg Module2.md toe met oefenvragen" | Out-Null
Write-Host "Module2.md gecommit" -ForegroundColor Green

# Haal de commit hash op
$commitHash = git rev-parse HEAD
Write-Host "Commit hash: $commitHash" -ForegroundColor Green

# Update Module2.md met commit hash
$module2UpdatedContent = @"
# Module 2 - oefeningen

1. Git commit hash: $commitHash
2. Bestand kan je door git laten negeren via: ###
3. De branch van de simulatie heet: ###
4. Merge conflicten zijn: ###
"@

Set-Content -Path "Module2.md" -Value $module2UpdatedContent
Write-Host "Module2.md bijgewerkt met commit hash" -ForegroundColor Green

# Stage en commit de update
git add Module2.md
git commit -m "Update Module2.md met commit hash" | Out-Null
Write-Host "Commit hash toegevoegd aan Module2.md" -ForegroundColor Green

# Push wijzigingen
try {
    git push | Out-Null
    Write-Host "Wijzigingen gepushed naar remote" -ForegroundColor Green
} catch {
    Write-Host "Push gefaald, wijzigingen zijn lokaal opgeslagen" -ForegroundColor Yellow
}

Write-Host ""

# OPDRACHT 5: BESTANDEN NEGEREN
Write-Host "OPDRACHT 5: .gitignore aanmaken" -ForegroundColor Cyan
Write-Host "--------------------------------------------" -ForegroundColor Gray

# Maak Geheimen.md aan
$geheimenContent = "# Geheime informatie`n`nDit bestand hoort niet in versiebeheer!"
Set-Content -Path "Geheimen.md" -Value $geheimenContent
Write-Host "Geheimen.md aangemaakt" -ForegroundColor Green

# Maak .gitignore aan
$gitignoreContent = @"
# Gevoelige bestanden
Geheimen.md

# OS specifieke bestanden
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
*.swp
*.swo
"@

Set-Content -Path ".gitignore" -Value $gitignoreContent
Write-Host ".gitignore aangemaakt met Geheimen.md" -ForegroundColor Green

# Controleer git status
$status = git status --short
$geheimenInStatus = $status | Select-String "Geheimen.md"
if ($null -eq $geheimenInStatus) {
    Write-Host "Geheimen.md wordt genegeerd door git" -ForegroundColor Green
} else {
    Write-Host "Geheimen.md is nog zichtbaar in git status" -ForegroundColor Yellow
}

# Update Module2.md met .gitignore antwoord
$module2FinalContent = @"
# Module 2 - oefeningen

1. Git commit hash: $commitHash
2. Bestand kan je door git laten negeren via: .gitignore bestand
3. De branch van de simulatie heet: ###
4. Merge conflicten zijn: ###
"@

Set-Content -Path "Module2.md" -Value $module2FinalContent

# Stage en commit .gitignore
git add .gitignore Module2.md
git commit -m "Voeg .gitignore toe en update Module2.md" | Out-Null
Write-Host ".gitignore gecommit" -ForegroundColor Green

# Push wijzigingen
try {
    git push | Out-Null
    Write-Host ".gitignore gepushed naar remote" -ForegroundColor Green
} catch {
    Write-Host "Push gefaald, wijzigingen zijn lokaal opgeslagen" -ForegroundColor Yellow
}

Write-Host ""

# MERGE NAAR MAIN
Write-Host "Feature branch mergen naar main" -ForegroundColor Cyan
Write-Host "--------------------------------------------" -ForegroundColor Gray

# Wissel naar main branch
git checkout main | Out-Null
Write-Host "Gewisseld naar main branch" -ForegroundColor Green

# Merge feature branch naar main
$mergeOutput = git merge fb/mijn-eerste-branch --no-ff -m "Merge fb/mijn-eerste-branch: Voltooi opdracht 2 t/m 5" 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Feature branch succesvol gemerged naar main" -ForegroundColor Green
} else {
    Write-Host "Merge warning/info: $mergeOutput" -ForegroundColor Yellow
}

# Push main naar remote
$pushMainOutput = git push 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host "Main branch gepushed naar remote" -ForegroundColor Green
} else {
    Write-Host "Push naar main gefaald, wijzigingen zijn lokaal gemerged" -ForegroundColor Yellow
}

# Vraag of feature branch verwijderd moet worden
Write-Host ""
$deleteBranch = Read-Host "Wil je de feature branch 'fb/mijn-eerste-branch' verwijderen? (j/n)"
if ($deleteBranch -eq 'j' -or $deleteBranch -eq 'J') {
    # Verwijder lokale branch
    git branch -d fb/mijn-eerste-branch | Out-Null
    Write-Host "Lokale branch verwijderd" -ForegroundColor Green
    
    # Verwijder remote branch
    $deleteRemoteOutput = git push origin --delete fb/mijn-eerste-branch 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "Remote branch verwijderd" -ForegroundColor Green
    } else {
        Write-Host "Remote branch kon niet worden verwijderd (misschien niet gepushed)" -ForegroundColor Yellow
    }
} else {
    Write-Host "Feature branch behouden" -ForegroundColor Cyan
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Green
Write-Host "  Setup voltooid!" -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Green
Write-Host ""
Write-Host "Samenvatting:" -ForegroundColor White
Write-Host "- Repository aangemaakt in: $repoPath" -ForegroundColor White
Write-Host "- Huidige branch: main" -ForegroundColor White
Write-Host "- Feature branch: fb/mijn-eerste-branch (gemerged)" -ForegroundColor White
Write-Host "- Bestanden aangemaakt: README.md, Module2.md, .gitignore, Geheimen.md" -ForegroundColor White
Write-Host "- Commits: 4 commits (Initial + Module2 + Hash update + .gitignore)" -ForegroundColor White
Write-Host "- Remote: $remoteUrl" -ForegroundColor White
Write-Host ""
Write-Host "Wat je hebt geleerd:" -ForegroundColor Cyan
Write-Host "Repository initialiseren en koppelen aan GitHub" -ForegroundColor Gray
Write-Host "Feature branch maken en gebruiken" -ForegroundColor Gray
Write-Host "Commits maken met betekenisvolle berichten" -ForegroundColor Gray
Write-Host ".gitignore gebruiken om bestanden uit te sluiten" -ForegroundColor Gray
Write-Host "Feature branch mergen naar main" -ForegroundColor Gray
Write-Host "Wijzigingen pushen naar remote repository" -ForegroundColor Gray
Write-Host ""
Write-Host "Volgende stappen:" -ForegroundColor Yellow
Write-Host "1. Open de folder in VS Code: code '$repoPath'" -ForegroundColor Yellow
Write-Host "2. Begin met module 3!" -ForegroundColor Yellow
Write-Host ""


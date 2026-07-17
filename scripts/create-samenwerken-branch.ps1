# Script voor training

# Variabelen
$BranchName = "fb/samenwerken"
$FileName = "Samenwerken.md"

Write-Host "=== Training Script ===" -ForegroundColor Blue

# Stap 0: Zorg dat we op main/master branch zijn
git checkout main 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "Fout: Kan niet naar main gaan." -ForegroundColor Red
    exit 1
}

Write-Host "Branch wordt aangemaakt vanaf main..." -ForegroundColor Cyan

# Stap 1: Nieuwe branch aanmaken vanaf main
git checkout -b $BranchName 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "Fout bij uitvoeren script." -ForegroundColor Red
    exit 1
}

# Stap 2: Samenwerken.md bestand aanmaken
$FileContent = @"
# Samenwerken met Git

## Introductie
Dit document beschrijft hoe je effectief kunt samenwerken met Git.

## Belangrijke concepten

### Branches
- Branches stellen je in staat om parallel aan verschillende features te werken
- Elke branch is een onafhankelijke ontwikkellijn

### Pull Requests
- Pull requests worden gebruikt om code reviews te faciliteren
- Ze maken het mogelijk om wijzigingen te bespreken voordat ze worden gemerged

### Merge Conflicts
- Ontstaan wanneer twee branches dezelfde regels hebben gewijzigd
- Moeten handmatig worden opgelost

## Best Practices
1. Maak regelmatig commits met duidelijke commit messages
2. Houd branches klein en gefocust
3. Pull regelmatig de laatste wijzigingen van main/master
4. Test je code voordat je pusht
5. Gebruik beschrijvende branch namen

## Workflow
1. Maak een nieuwe branch aan: `git checkout -b feature/naam`
2. Maak wijzigingen en commit: `git add .` en `git commit -m "beschrijving"`
3. Push naar remote: `git push -u origin feature/naam`
4. Maak een pull request aan
5. Na review en goedkeuring: merge naar main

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
git commit -m "feature: voeg Samenwerken.md toe met Git samenwerking uitleg" 2>&1 | Out-Null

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

# Stap 6: Terugkeren naar main branch
git checkout main 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    git checkout master 2>&1 | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Fout bij uitvoeren script." -ForegroundColor Red
        exit 1
    }
}

# Stap 7: Lokale branch verwijderen
git branch -D $BranchName 2>&1 | Out-Null

if ($LASTEXITCODE -ne 0) {
    Write-Host "Fout bij uitvoeren script." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "[OK] Script succesvol uitgevoerd!" -ForegroundColor Green
Write-Host ""
Write-Host "Tip: Gebruik git commandos om te ontdekken wat er is gebeurd."

param(
  [string]$Org = "veyll-lang",
  [string]$RulesetPath = (Join-Path $PSScriptRoot "..\rulesets\default-branch-protection.json")
)

$ErrorActionPreference = "Stop"

$rulesetJson = Get-Content -Path $RulesetPath -Raw
$rulesetObj = $rulesetJson | ConvertFrom-Json
$rulesetName = $rulesetObj.name

$repos = gh repo list $Org --no-archived --limit 100 --json name,visibility,defaultBranchRef | ConvertFrom-Json

foreach ($repo in $repos) {
  $repoName = $repo.name
  $defaultBranch = $repo.defaultBranchRef.name

  if ([string]::IsNullOrWhiteSpace($defaultBranch)) {
    Write-Host "SKIP $Org/$repoName (no default branch yet)"
    continue
  }

  try {
    $existing = gh api "repos/$Org/$repoName/rulesets" | ConvertFrom-Json
    $match = $existing | Where-Object { $_.name -eq $rulesetName } | Select-Object -First 1

    if ($match) {
      $rulesetJson | gh api -X PUT "repos/$Org/$repoName/rulesets/$($match.id)" --input - | Out-Null
      Write-Host "UPDATED $Org/$repoName (ruleset id $($match.id), branch $defaultBranch)"
    } else {
      $created = $rulesetJson | gh api -X POST "repos/$Org/$repoName/rulesets" --input - | ConvertFrom-Json
      Write-Host "CREATED $Org/$repoName (ruleset id $($created.id), branch $defaultBranch)"
    }
  } catch {
    Write-Warning "FAILED $Org/$repoName ($($repo.visibility)): $($_.Exception.Message)"
  }
}

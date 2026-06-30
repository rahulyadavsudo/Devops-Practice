param(
  [Parameter(Mandatory = $true)]
  [string]$RepoUrl
)

$gitCmd = Get-Command git -ErrorAction SilentlyContinue
if (-not $gitCmd) {
  $possiblePaths = @(
    "$env:ProgramFiles\Git\cmd\git.exe",
    "$env:ProgramFiles(x86)\Git\cmd\git.exe",
    "$env:LOCALAPPDATA\Programs\Git\cmd\git.exe"
  )

  foreach ($path in $possiblePaths) {
    if (Test-Path $path) {
      $gitCmd = $path
      break
    }
  }
}

if (-not $gitCmd) {
  Write-Error "Git is not installed or not available in PATH. Install Git first and try again."
  exit 1
}

$git = if ($gitCmd -is [System.Management.Automation.ApplicationInfo]) { $gitCmd.Source } else { $gitCmd }

if (-not (Test-Path .git)) {
  & $git init -b main
}

& $git add .
& $git commit -m "Initial commit"
& $git branch -M main

try {
  & $git remote get-url origin | Out-Null
  & $git remote set-url origin $RepoUrl
} catch {
  & $git remote add origin $RepoUrl
}

& $git push -u origin main

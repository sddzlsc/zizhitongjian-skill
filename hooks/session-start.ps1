$ErrorActionPreference = "Stop"
$root = Split-Path -Parent (Split-Path -Parent $MyInvocation.MyCommand.Path)
$skillFile = Join-Path $root "skills/arming-chronicle/SKILL.md"

if (Test-Path $skillFile) {
  Write-Output "[zztj-skill] Session armed with arming-chronicle"
} else {
  Write-Error "[zztj-skill] arming-chronicle skill not found"
  exit 1
}

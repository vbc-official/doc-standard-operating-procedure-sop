<#
.SYNOPSIS
PowerShell runner for standalone skill repository doc-standard-operating-procedure-sop.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/doc-standard-operating-procedure-sop'
)

$ErrorActionPreference = 'Stop'
$SkillId = '406'
$SkillSlug = 'doc-standard-operating-procedure-sop'
$RepoUrl = 'https://github.com/vbc-official/doc-standard-operating-procedure-sop.git'

$RequiredInputs = @(
    @{ Field = 'Process Name & Owner'; Detail = 'Official procedure title, owning role/team, review cadence, and effective date.' },
    @{ Field = 'Trigger & Scope'; Detail = 'What event initiates this SOP, what systems it covers, and what is explicitly out of scope.' },
    @{ Field = 'Roles & Permissions'; Detail = 'Required access levels, approvals, and RACI/owner mapping.' },
    @{ Field = 'Step Sequence & Edge Cases'; Detail = 'Exact sequence of actions, commands/UI paths, expected outputs, and failure recovery steps.' }
)
$Checklist = @(
    'Complete SOP document with Control Header, Scope, Prerequisites, Numbered Steps + Pass Criteria, Rollback, and Revision History.',
    'Every step uses imperative mood and names explicit tools/roles.',
    'Stop conditions and escalation contacts clearly defined.',
    'Dry-run walkthrough verified by someone other than the primary author.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Writing Unambiguous, Auditable Standard Operating Procedures (SOPs)'
            Category = 'Technical & Business Writing'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}

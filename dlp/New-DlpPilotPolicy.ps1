<#
.SYNOPSIS
  Creates a payment card DLP policy in simulation mode without notifications.
.EXAMPLE
  ./New-DlpPilotPolicy.ps1
.EXAMPLE
  ./New-DlpPilotPolicy.ps1 -Apply
.NOTES
  Module: ExchangeOnlineManagement (Connect-IPPSSession). Role: Compliance Data Administrator or equivalent.
  Remove later with Remove-DlpCompliancePolicy.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [string]$PolicyName = 'DLP-Pilot-PaymentCards',
    [ValidateRange(2, 500)][int]$BulkThreshold = 10,
    [switch]$Apply
)
$ErrorActionPreference = 'Stop'

# TestWithoutNotifications: matches are recorded, users see nothing and nothing is blocked.
$policy = @{
    Name = $PolicyName; Mode = 'TestWithoutNotifications'
    ExchangeLocation = 'All'; SharePointLocation = 'All'; OneDriveLocation = 'All'; TeamsLocation = 'All'
    Comment = 'Pilot in simulation mode. Review before enforcement.'
}
# Two rules, so one card number does not get the same severity as a list of customers.
$rules = @(
    @{ Name = "$PolicyName-Low"; Type = @{ Name = 'Credit Card Number'; minCount = '1'; maxCount = [string]($BulkThreshold - 1) }; Severity = 'Low' }
    @{ Name = "$PolicyName-Bulk"; Type = @{ Name = 'Credit Card Number'; minCount = [string]$BulkThreshold }; Severity = 'High' }
)
[pscustomobject]$policy | Format-List
$rules | ForEach-Object { "$($_.Name): count $($_.Type.minCount)+, shared outside the organization, severity $($_.Severity)" }
if (-not $Apply) { Write-Host 'Plan only. Use -Apply to create the simulation policy.'; return }

Connect-IPPSSession
if (Get-DlpCompliancePolicy | Where-Object Name -EQ $PolicyName) { throw "Policy already exists: $PolicyName" }
if ($PSCmdlet.ShouldProcess($PolicyName, 'Create DLP policy in simulation mode')) {
    $null = New-DlpCompliancePolicy @policy
    foreach ($rule in $rules) {
        $null = New-DlpComplianceRule -Name $rule.Name -Policy $PolicyName -AccessScope NotInOrganization `
            -ContentContainsSensitiveInformation $rule.Type -ReportSeverityLevel $rule.Severity
    }
    Get-DlpCompliancePolicy -Identity $PolicyName | Select-Object Name, Mode, Enabled
}

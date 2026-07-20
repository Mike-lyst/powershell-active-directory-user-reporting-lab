Import-Module ActiveDirectory


$ReportFolder = "C:\PowerShell-Automation\02-AD-User-Reporting\Reports"

if (!(Test-Path $ReportFolder))
{
    New-Item `
        -ItemType Directory `
        -Path $ReportFolder | Out-Null
}

Write-Host ""
Write-Host "==========================================="
Write-Host " Active Directory Reporting Started"
Write-Host "==========================================="
Write-Host ""

#---------------------------------------------------------
# Report 1 - All Users
#---------------------------------------------------------

Write-Host "Generating All Users Report..."

Get-ADUser `
    -Filter * `
    -Properties Department,Enabled,LastLogonDate |
Select-Object `
    Name,
    SamAccountName,
    Department,
    Enabled,
    LastLogonDate |
Export-Csv `
"$ReportFolder\AllUsers.csv" `
-NoTypeInformation

#---------------------------------------------------------
# Report 2 - Disabled Users
#---------------------------------------------------------

Write-Host "Generating Disabled Users Report..."

Get-ADUser `
    -Filter "Enabled -eq 'False'" `
    -Properties Department |
Select-Object `
    Name,
    SamAccountName,
    Department |
Export-Csv `
"$ReportFolder\DisabledUsers.csv" `
-NoTypeInformation

#---------------------------------------------------------
# Report 3 - Inactive Users
#---------------------------------------------------------

Write-Host "Generating Inactive Users Report..."

$Days = 30

Get-ADUser `
    -Filter * `
    -Properties LastLogonDate |
Where-Object {
    $_.LastLogonDate -lt (Get-Date).AddDays(-$Days)
} |
Select-Object `
    Name,
    SamAccountName,
    LastLogonDate |
Export-Csv `
"$ReportFolder\InactiveUsers.csv" `
-NoTypeInformation

#---------------------------------------------------------
# Report 4 - Password Never Expires
#---------------------------------------------------------

Write-Host "Generating Password Never Expires Report..."

Get-ADUser `
    -Filter * `
    -Properties PasswordNeverExpires |
Where-Object {
    $_.PasswordNeverExpires -eq $true
} |
Select-Object `
    Name,
    SamAccountName |
Export-Csv `
"$ReportFolder\PasswordNeverExpires.csv" `
-NoTypeInformation

#---------------------------------------------------------
# Report 5 - Locked Accounts
#---------------------------------------------------------

Write-Host "Generating Locked Accounts Report..."

Search-ADAccount `
    -LockedOut |
Select-Object `
    Name,
    SamAccountName |
Export-Csv `
"$ReportFolder\LockedOutUsers.csv" `
-NoTypeInformation

#---------------------------------------------------------
# Report 6 - Domain Admins
#---------------------------------------------------------

Write-Host "Generating Domain Admins Report..."

Get-ADGroupMember `
    "Domain Admins" |
Select-Object `
    Name,
    SamAccountName |
Export-Csv `
"$ReportFolder\AdminUsers.csv" `
-NoTypeInformation

#---------------------------------------------------------
# Dashboard Summary
#---------------------------------------------------------

Write-Host ""
Write-Host "Generating Dashboard..."
Write-Host ""

$TotalUsers = (Get-ADUser -Filter *).Count

$EnabledUsers = (
    Get-ADUser `
    -Filter "Enabled -eq 'True'"
).Count

$DisabledUsers = (
    Get-ADUser `
    -Filter "Enabled -eq 'False'"
).Count

$LockedAccounts = (
    Search-ADAccount `
    -LockedOut
).Count

$InactiveUsers = (
    Get-ADUser `
    -Filter * `
    -Properties LastLogonDate |
    Where-Object {
        $_.LastLogonDate -lt (Get-Date).AddDays(-30)
    }
).Count

$PasswordNeverExpires = (
    Get-ADUser `
    -Filter * `
    -Properties PasswordNeverExpires |
    Where-Object {
        $_.PasswordNeverExpires -eq $true
    }
).Count

$DomainAdmins = (
    Get-ADGroupMember `
    "Domain Admins"
).Count

Write-Host "==========================================="
Write-Host "      ACTIVE DIRECTORY DASHBOARD"
Write-Host "==========================================="
Write-Host ""
Write-Host "Total Users               : $TotalUsers"
Write-Host "Enabled Users             : $EnabledUsers"
Write-Host "Disabled Users            : $DisabledUsers"
Write-Host "Inactive Users (>30 Days) : $InactiveUsers"
Write-Host "Locked Accounts           : $LockedAccounts"
Write-Host "Password Never Expires    : $PasswordNeverExpires"
Write-Host "Domain Admins             : $DomainAdmins"
Write-Host ""
Write-Host "==========================================="

#---------------------------------------------------------
# Export Dashboard
#---------------------------------------------------------

$Dashboard = [PSCustomObject]@{

    ReportDate = Get-Date

    TotalUsers = $TotalUsers

    EnabledUsers = $EnabledUsers

    DisabledUsers = $DisabledUsers

    InactiveUsers = $InactiveUsers

    LockedAccounts = $LockedAccounts

    PasswordNeverExpires = $PasswordNeverExpires

    DomainAdmins = $DomainAdmins
}

$Dashboard |
Export-Csv `
"$ReportFolder\ActiveDirectoryDashboard.csv" `
-NoTypeInformation

Write-Host ""
Write-Host "Dashboard exported successfully."

Write-Host ""
Write-Host "==========================================="
Write-Host " Reports Generated Successfully"
Write-Host "==========================================="

Write-Host ""

Get-ChildItem $ReportFolder

Write-Host ""

Write-Host "Project Completed Successfully."

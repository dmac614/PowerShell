<#
    Create separate admin accounts in Entra ID #
    naming convention: first name initial + surname + _admin
#>


# Create the required string fields
function createUserProperties {
    param(
        [string]$first,
        [string]$surname,
        [string]$admin = "admin",
        [string]$upn = "@firefishsoftware.com"
    )

    # first name initial+surname+_admin
    $createUPN = [string]::Concat($first.Chars(0),$surname,$admin.Insert(0,'_'),$upn).ToLower()

    #first name + surname + admin
    $createDisplayName = [string]::Concat("$first ", "$surname ", $admin)

    # first name initial+surname+_admin
    $createMailNickname = [string]::Concat($first.Chars(0),$surname,$admin.Insert(0,'_')).ToLower()

    $createDisplayName
    $createUPN
    $createMailNickname

}

#### Creating a single user ####
# Capture the user Id for group assignment
$newUsers = @()

# import the CSV
$usersCSV = import-csv -Path "C:\PowerShell Dev\Testing\entraAdminAccounts.csv"


$PasswordProfile = @{
    Password                       = $usersCSV.'passwordProfile'
    ForceChangePasswordNextLogin   = $false
}

$userParams = @{
    DisplayName = $usersCSV.'displayName'
    UserPrincipalName = $usersCSV.'userPrincipalName'
    GivenName = $usersCSV.'givenName'
    Surname = $usersCSV.'surname'
    MailNickName = $usersCSV.'mailNickname'
    AccountEnabled = $true
    PasswordProfile = $PasswordProfile
}

# $createNewEntraUser = New-EntraUser @userParams -Verbose
#$newUsers += $createNewEntraUser




## For multiple users ##

# import the CSV
$usersCSV = import-csv -Path "C:\PowerShell Dev\Testing\entraAdminAccounts.csv"

$PasswordProfile = @{
    Password                       = $usersCSV.'passwordProfile'
    ForceChangePasswordNextLogin   = $false
}

$createNewEntraUsers = foreach ($user in $usersCSV) {

$userParams = @{
    DisplayName         = $user.'displayName'
    UserPrincipalName   = $user.'userPrincipalName'
    GivenName           = $user.'givenName'
    Surname             = $user.'surname'
    MailNickName        = $user.'mailNickname'
    AccountEnabled      = $true
    PasswordProfile     = $PasswordProfile
}

    New-EntraUser @userParams -Verbose
}

$createNewEntraUsers | Select-Object id,DisplayName,UserPrincipalName



## Device Local Administrator role groupId
$grId   = "8aefe403-0c98-4d9e-a017-13fa6a9de6d8"


foreach ($user in $createNewEntraUsers){
    Add-EntraGroupMember -GroupId $grId -MemberId $user.Id -Verbose
}
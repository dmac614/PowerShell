$defenderVersion = { & 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe' 'https://www.microsoft.com/en-us/wdsi/defenderupdates' }

$safariVersion = "mdls -name kMDItemVersion /Applications/Safari.app" | Set-Clipboard

$365version = { & 'C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe' 'https://learn.microsoft.com/en-us/officeupdates/update-history-microsoft365-apps-by-date' }



$copyPaste = @{
    keeperCreds = "cyber essentials client credentials"
    ticketTitle = "Cyber Essentials assessment - certificate expires on {0}" 
    ticketNotes = "The Cyber Essentials assessment for {0} is ready to be assessed"
    workRequired = "Review the assessment questionnaire in the IASME portal and provide any feedback if more information about the customer's technical estate is required"
    updateCustomer = "I have emailed you a few customer-specific questions to answer for the Cyber Essentials assessment which contains a link to the IASME portal. You'll be prompted to create an account then you can sign-in with your email address. The email may have been delivered to your junk inbox and you'll need to drag and drop it in your inbox. Please read the attached guide to assist you.`n`nPlease can you answer them at your earliest convenience. Thanks"
    certificate = "Please see attached the issued Cyber Essentials certificate.`n`nThanks for your patience throughout."
    validation = "I have sent the validation email to you. The email contains a link which has a button for you to confirm, you can review all the answers of the assessment (it can take a while for them to download). Following this, please click the 'confirm' button to validate the assessment answers so we can assess it on our side.`n`nThanks"
    underway = “The cyber essentials assessment is underway and I will reach out to you about any necessary remediation work or updates regarding the assessment. There will be some customer-specific questions you’ll need to answer which I will provide guidance on soon.`n`nAlthough there is an expiry date for the CE certificate, if remediations are discovered and there is a remediation plan in place we can include it in the assessment which marks the relevant answers as compliant allowing the renewal of the CE certification; allowing us to take the necessary time to implement the remediations after the expiry date if needs be.`n`nThanks"
}



function Get-Note {
    param( 
        [string]$questionNo,
        [switch]$showQs,
        [Object[]]$Arguments
    )

    if ($showQs) {
        $copyPaste 
        return
    }

    if (-not $copyPaste.ContainsKey($questionNo)) {
    throw "Question $copyPaste not found."
}

    $answer = $copyPaste[$questionNo]

    if ($Arguments) {
        $answer = $answer -f $Arguments
    }

    $answer | Set-Clipboard
    return $answer
}
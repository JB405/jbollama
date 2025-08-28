function Get-OllamaToken {
    <#
    .SYNOPSIS
        Add token, Rest_Host to global variable loabl:OllamaToken
    .DESCRIPTION
        Setup enviroment for token, rest_host and creation time in global variable OllamaToken
    .Parameter Rest_Host
        the Ollama server be default we are using localhost
    .Parameter Credental
        Cred to store token 
    .Parameter Body
        Body used to posting data rest api
    .Example
        PS>  Get-OllamaToken -Rest_Host 'http://127.0.0.1' -Credential test
        *Will prompt for password of Credential this will be the Access Token from the mastodon profile in the develoopment section 
    .NOTES
        
    #>
    [CmdletBinding()]
    param (
        [parameter(Mandatory=$false,HelpMessage="Enter the Credintials for the Ollama",Position=1)]
        [ValidateNotNull()]
        [System.Management.Automation.PSCredential]
        [System.Management.Automation.Credential()]
        $Credential,
        [parameter(Mandatory=$false,HelpMessage="Enter the Model to use",Position=1)]
        $Model='phi3:mini',
        [string]$Rest_Host = 'http://192.168.10.7:11434'
    )
    
    begin {
        Write-Verbose "Storing $($Credential.username) Authorization token for Rest Host $($rest_host)."
    }
    
    process {
        Remove-Variable gloabl:OllamaToken -ErrorAction SilentlyContinue
        $Global:OllamaToken = [PSCustomObject]@{
            'Cred' = $Credential
            'DT' = get-date
            'Rest_Host' = $Rest_Host
            'Model' = $Model
        }
    }
    
    end {
        Write-Verbose "Token was created at $($OllamaToken.DT) for Rest Host $($OllamaToken.Rest_Host)"
    }
}
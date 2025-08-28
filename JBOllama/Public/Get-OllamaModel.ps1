function Get-OllamaModel {
    [CmdletBinding()]
    param (
        $rest_path = 'api/tags',
        [switch]$Raw
    )
    
   $response =  Invoke-OllamaAPI -rest_path $rest_path -Method Get

   if($Raw.IsPresent){
       $response
   } else {
       $response.models
   }
}

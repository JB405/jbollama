# Define the API endpoint
$apiUrl = "https://192.168.10.7:11434/v1/ollama/chat"

# Optional: Add headers if required by the API
$headers = @{
    "Accept" = "application/json"
}
$uri = "$($OllamaToken.Rest_Host)/api/generate"
curl http://localhost:11434/api/generate -d 
$body = "{
  'model': '$($OllamaToken.Model)',
  'prompt': 'Why is the sky blue?',
  'stream': false,
  'format': 'json'
}"


curl http://192.168.10.7:11434/api/generate -d '{
  "model": "llama3.2",
  "prompt": "Why is the sky blue?"
}'

# Use Invoke-RestMethod to fetch the data
try {
    $response = Invoke-RestMethod -Uri $uri -Headers $headers -Method post -Body $body

    # Process the streaming data
    foreach ($item in $response) {
        Write-Output "Data Item: $($item.propertyName)"
    }
} catch {
    Write-Error "Failed to retrieve data: $_"
}

Invoke-RestMethod http://192.168.10.7:11434/api/generate -Method Post -Body $body -Headers $headers -Verbose


curl http://192.168.10.7:11434/api/generate -d '{
  "model": "phi3:mini",
  "prompt": "Why is the sky blue? Give the shortest answer possible in under 20 words",
  "stream": false
}' 
| jq .


$uri = "http://192.168.10.7:11434/api/generate"
$body = @{
    model  = "phi3:mini"
    prompt = "Why is the sky blue? Give the shortest answer possible in under 20 words"
    stream = $true
} | ConvertTo-Json

$response =Invoke-RestMethod -Uri $uri -Method Post -Body $body -ContentType "application/json"
foreach ($item in $response.Items) {
    Write-Output $item
}


$response = Invoke-RestMethod -Uri "https://example.com/api"
foreach ($item in $response.Items) {
    Write-Output $item
}

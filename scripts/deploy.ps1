param(
    [Parameter(Mandatory)][string]$Location,
    [Parameter(Mandatory)][ValidatePattern('^[a-z0-9]{5,10}$')][string]$Suffix,
    [string]$ResourceGroup = 'rg-cloudsec-lab',
    [switch]$Apply
)
$ErrorActionPreference = 'Stop'
$template = Join-Path $PSScriptRoot '../infra/main.bicep'
az group show --name $ResourceGroup --output none
if ($LASTEXITCODE -ne 0) { throw 'Verify or create the dedicated lab resource group first.' }
az bicep build --file $template --stdout | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'Bicep build failed.' }
az deployment group what-if --resource-group $ResourceGroup --template-file $template --parameters "suffix=$Suffix" "location=$Location"
if ($LASTEXITCODE -ne 0) { throw 'Preview failed.' }
if ($Apply) {
    if ((Read-Host 'Review preview and costs. Type DEPLOY to continue') -ne 'DEPLOY') { return }
    az deployment group create --name cloudsec-lab-day1 --resource-group $ResourceGroup --template-file $template --parameters "suffix=$Suffix" "location=$Location"
    if ($LASTEXITCODE -ne 0) { throw 'Deployment failed.' }
}

# Run PowerShell as Administrator

$AdapterName = "Ethernet"
$IPAddress = "192.168.1.100"
$PrefixLength = 24
$Gateway = "192.168.1.1"
$DnsServer = "8.8.8.8"

Write-Host "Configuring network adapter..." -ForegroundColor Green

Get-NetIPAddress `
    -InterfaceAlias $AdapterName `
    -AddressFamily IPv4 `
    -ErrorAction SilentlyContinue |
    Remove-NetIPAddress -Confirm:$false

New-NetIPAddress `
    -InterfaceAlias $AdapterName `
    -IPAddress $IPAddress `
    -PrefixLength $PrefixLength `
    -DefaultGateway $Gateway

Set-DnsClientServerAddress `
    -InterfaceAlias $AdapterName `
    -ServerAddresses $DnsServer

Write-Host "Network settings updated successfully." -ForegroundColor Green
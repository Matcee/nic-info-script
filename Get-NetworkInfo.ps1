
[Console]::OutputEncoding = [System.Text.Encoding]::UTF8

Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "         KOMPIUTERIO TINKLO PARAMETRAI            " -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

# 1. Pagrindinė kompiuterio informacija
$HostName = [System.Net.Dns]::GetHostName()
Write-Host "[+] Kompiuterio pavadinimas (Host Name): " -NoNewline
Write-Host $HostName -ForegroundColor Yellow

# 2. Aktyvios tinklo plokštės (Network Adapters)
$Adapters = Get-NetAdapter | Where-Object { $_.Status -eq "Up" }

foreach ($Adapter in $Adapters) {
    Write-Host ""
    Write-Host "--------------------------------------------------" -ForegroundColor DarkGray
    Write-Host "Tinklo adapteris: $($Adapter.InterfaceDescription)" -ForegroundColor Green
    Write-Host "Sąsajos pavadinimas: $($Adapter.Name)" -ForegroundColor Gray
    Write-Host "MAC adresas: $($Adapter.MacAddress)" -ForegroundColor Gray
    Write-Host "Būsena: $($Adapter.Status)" -ForegroundColor Gray
    Write-Host "Greitis: $($Adapter.LinkSpeed)" -ForegroundColor Gray
    Write-Host "--------------------------------------------------" -ForegroundColor DarkGray

    # IP adresų ir tinklo parametrų gavimas konkrečiai plokštei
    $IPConfig = Get-NetIPConfiguration -InterfaceIndex $Adapter.InterfaceIndex

    # IPv4 Adresas ir Subnet Prefix Length
    $IPv4Info = Get-NetIPAddress -InterfaceIndex $Adapter.InterfaceIndex -AddressFamily IPv4 -ErrorAction SilentlyContinue
    if ($IPv4Info) {
        foreach ($ip in $IPv4Info) {
            Write-Host "  • IPv4 Adresas:     $($ip.IPAddress) / $($ip.PrefixLength)" -ForegroundColor White
        }
    }

    # IPv6 Adresas
    $IPv6Info = Get-NetIPAddress -InterfaceIndex $Adapter.InterfaceIndex -AddressFamily IPv6 -ErrorAction SilentlyContinue
    if ($IPv6Info) {
        foreach ($ip6 in $IPv6Info) {
            Write-Host "  • IPv6 Adresas:     $($ip6.IPAddress)" -ForegroundColor DarkGray
        }
    }

    # Numatytasis vartas (Default Gateway)
    if ($IPConfig.IPv4DefaultGateway) {
        Write-Host "  • Numatytasis vartas (Gateway): $($IPConfig.IPv4DefaultGateway.NextHop)" -ForegroundColor Cyan
    } else {
        Write-Host "  • Numatytasis vartas (Gateway): Nenustatytas" -ForegroundColor DarkGray
    }

    # DNS Serveriai
    if ($IPConfig.DNSServer) {
        $DnsAddresses = ($IPConfig.DNSServer.ServerAddresses) -join ", "
        Write-Host "  • DNS Serveriai:    $DnsAddresses" -ForegroundColor Magenta
    } else {
        Write-Host "  • DNS Serveriai:    Nenustatyti" -ForegroundColor DarkGray
    }
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
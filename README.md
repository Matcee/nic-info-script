# NIC Info Script

Šis PowerShell skriptas skirtas surinkti ir aiškiai išvesti aktyvius kompiuterio tinklo parametrus.

## Skripto išvedami duomenys
- Kompiuterio pavadinimas (Host Name)
- Aktyvios tinklo plokštės (Adapteriai), jų būsena, MAC adresai ir tinklo greitis
- IPv4 ir IPv6 adresai su tinklo kaukės prefiksais
- Numatytasis vartas (Default Gateway)
- Konfigūruoti DNS serveriai

## Naudojimas

1. Atidarykite projekto aplanką **PowerShell** arba **VS Code Terminal** aplinkoje.
2. Paleiskite skriptą komanda:
   ```powershell
   .\Get-NetworkInfo.ps1
# Šiame projekte sukurtas PowerShell skriptas, skirtas Windows tinklo adapterio nustatymų keitimui

# Skriptas leidžia nustatyti IPv4 adresą, potinklio kaukę, default gateway ir DNS adresą

# Atlikau šį scriptą naudojant Windows 11, PowerShell 5.1, Admin teises.

# Projekto failai
change_network_settings.ps1 - PowerShell skriptas tinklo nustatymams keisti.

# Kaip naudoti
Atidaryti PowerShell su admin teisėmis.
Pereiti į projekto katalogą ir paleisti scriptą: .\change_network_settings.ps1

# Kaip turėtų atrodyti:
# $AdapterName = "Ethernet"
# $IPAddress = "192.168.1.100"
# $PrefixLength = 24
# $Gateway = "192.168.1.1"
# $DnsServer = "8.8.8.8"
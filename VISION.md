# VISION.md

## Målbild
BatBelt ska bli ett lätthanterligt CLI-verktyg som samlar de vanligaste
pentest-/recon-kommandona (t.ex. nmap, curl) i ett menybaserat gränssnitt,
med robust felhantering och kontrollerad indata.

## Problemområde
Många pentest-verktyg kräver att man minns flera separata kommandon och
flaggor. BatBelt samlar de vanligaste under en gemensam meny, så att
grundläggande recon går snabbare och blir mer konsekvent.

## Framtida utveckling
- Spara scanningsresultat som strukturerade "casefiler" i `BatVault`,
  istället för lösa textfiler
- Möjlighet att lista och öppna tidigare sparade resultat direkt i menyn
- Fler gadgets (t.ex. subdomain-enumeration, enkel CVE-koll mot
  identifierade tjänster)
- Striktare indatavalidering genomgående (inte bara citattecken, även
  formatkontroll av IP/URL)

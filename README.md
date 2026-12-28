# BatBelt

Ett Bash-baserat pentest-verktyg (CLI) med flera inbyggda "gadgets" för
nätverksspaning, portscanning och enkel webb-rekognosering.

## Syfte och mål

BatBelt är ett skolprojekt i kursen Applied Script (YH IT- och
cybersäkerhetsspecialist) och syftar till att:

- Visa hur man bygger ett menybaserat CLI-verktyg i Bash
- Samla vanliga pentest-/recon-kommandon (ping-sweep, portscanning,
  HTTP-header-inspektion) under ett enda gränssnitt
- Hantera indata och miljöförutsättningar på ett kontrollerat sätt
  (ingen okontrollerad krasch vid saknade verktyg eller felaktig indata)
- Fungera som en grund att bygga vidare på (sparade scan-resultat,
  fler verktyg, bättre felhantering)

## Flödesschema

```mermaid
flowchart TD
    A[Start: ./batbelt.sh] --> B{Argument angivet?}
    B -- "--help" --> C[Visa hjälptext] --> Z[Avsluta]
    B -- "--version" --> D[Visa version] --> Z
    B -- "okänt argument" --> E[Visa fel] --> Z
    B -- "inget argument" --> F[check_environment]
    F --> G[check_tools]
    G --> H[Visa huvudmeny: BatShell]
    H --> I{Val}
    I -- EchoLocation --> J[Ping-sweep över nätverk]
    I -- NightVision --> K[nmap-scan av mål]
    I -- BatFang --> L[curl mot URL, visar server-header]
    I -- BatVault --> M[Undermeny: visa sparade resultat]
    I -- Exit --> Z
    J --> H
    K --> H
    L --> H
    M --> H
```

## Systemkrav, installation och användning

**Krav:**
- Linux (testat på Kali Linux)
- Bash
- `nmap` och `curl` installerade (`sudo apt install nmap curl`)
- Skrivbehörighet i katalogen skriptet körs från (resultatfiler sparas där)

**Installation:**
```bash
git clone https://github.com/ErikTheFenrir/BatLab.git
cd BatLab
chmod +x batbelt.sh
```

**Användning:**
```bash
./batbelt.sh
```

Skriptet verifierar automatiskt att det körs på Linux, att nödvändiga
verktyg finns installerade, och att aktuell katalog är skrivbar innan
huvudmenyn visas.

## Flaggor

| Flagga | Beskrivning |
|---|---|
| `--help` | Visar en kort hjälptext med tillgängliga alternativ |
| `--version` | Visar skriptets versionsnummer |

Exempel:
```bash
./batbelt.sh --help
./batbelt.sh --version
```

## Skärmdump

![BatBelt körs](dump.png)

*(Skärmdump av huvudmenyn/en körning av BatBelt i terminalen.)*

## Verktyg i BatBelt

- **EchoLocation** – ping-sweep över ett helt /24-nätverk, visar vilka
  värdar som svarar
- **NightVision** – portscanning med `nmap` mot en specifik värd,
  visar öppna portar och tjänster
- **BatFang** – hämtar HTTP-header från en URL och visar vilken
  server den kör
- **BatVault** – menyn för att se tidigare sparade sökningar (under
  utveckling, se öppna issues)

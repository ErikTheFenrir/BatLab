# AGENTS.md

## Projekt
BatLab – BatBelt, ett Bash-baserat pentest-verktyg.

## Regler för AI-agenten
- Agenten får föreslå ändringar via `edit`, be alltid om godkännande (permission: ask).
- Agenten får ALDRIG köra `git push` eller `gh pr merge` – det måste ägaren göra manuellt.
- Skapa GitHub-issues en i taget, vänta på godkännande innan `gh issue create` körs.
- Följ befintlig kodstil i `batbelt.sh` (funktionsnamn, kommentarer på svenska/engelska enligt befintligt mönster).
- Kör `shellcheck batbelt.sh` innan förslag på fixar lämnas.

## Kända Issues
- Inmatning i vissa fält valideras inte (se issue #1)
- `BatVault`-funktioner för att spara/lista filer saknas delvis (se issue #3)

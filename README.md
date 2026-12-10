# Renholdsapp

App som holder oversikt over renhold på skolen.

## Kom i gang

1. Klon prosjektet
2. Installer avhengigheter: `npm install`
3. Kopier `.env.example` til `.env` og fyll inn verdiene
4. Start serveren: `npm run dev`

## API-kart

| Metode | URL | Hva det gjør | Hvem får bruke det |
| --- | --- | --- | --- |
| GET | `/api/test` | Tester at serveren svarer | Alle |
| GET | `/api/rooms` | Viser alle rom | Alle |
| POST | `/api/rooms` | Legger til et rom | Alle |
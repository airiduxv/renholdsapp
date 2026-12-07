# Funksjonelle krav

## Må ha
- Brukere kan logge inn og ut, som renholder eller administrator, så det blir kontroll
- Alle kan se rom med navn, plassering og vaskefrekvens viktig
- Administrator kan legge til rom og brukere 
- Administrator kan tildele et rom til en renholder på en dato
- Renholder kan se sine egne rom for i dag, på mobil og nettbrett
- Renholder kan markere et rom som vasket, og systemet lagrer hvem og når
- Administrator kan se om rom er vasket, gjenstår eller er forsinket

## Bør ha
- Administrator kan deaktivere brukere uten at historikken slettes
- Renholder kan registrere avvik på et rom
- Administrator kan filtrere statusoversikten på dato, renholder og status

## Kan ha
- Administrator kan se arbeidsmengden per renholder (statistikk med SQL)

## Regler
- Et rom er forsinket når tildelingsdatoen er passert og rommet ikke er vasket

## Personvern
- Om brukere lagres bare navn, brukernavn, passordhash, rolle og om kontoen er aktiv.
  E-post, telefon og adresse trengs ikke for å fordele og registrere renhold.
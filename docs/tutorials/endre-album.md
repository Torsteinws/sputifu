# Endre et album

Dette er en liten veiledning for hvordan endre et album som allerede er lastet opp til sputifu.

## En vanlig feil

Sputifu blir vrang hvis du gjør disse to tingene samtidig:

1. Endrer på et filnavn.
2. Endrer på tags i filen.

Dersom du gjør begge deler **samtidig**, så blir det «gamle» albumet gjort om til et spøkelsesalbum:

![Eksempel på et spøkelsesalbum](./bilder/endre-album/ghost-album.png)

Dette ødelegger andre brukere sine spillelister, likes, stjernevurderinger, osv.
Denne informasjonen er nemlig fastlåst til det gamle spøkelsesalbumet.

## Veiledning

Dersom du skal endre både tags **og** filnavn, gjør først stegene i [endre tags](#endre-tags), vent i 10 minutter, deretter gjør stegene i [endre filnavn](#endre-filnavn).

Jeg anbefaler å jobbe på en kopi av originalfilene. Da kan du enkelt gå tilbake hvis du gjør noe feil.

### Endre tags

1. Åpne picard og se til at _«rename files»_ er skrud av:  
   **Options** -> **Quick settings** -> Skru av **Rename files**

![Skru av «Rename files» i picard](./bilder/endre-album/picard-option-rename-file.png)

2. Last inn albumet i picard. Gjør endringer. Lagre.

3. **[Valgfritt]** Test at filene ikke har endret navn.

    - Lag en testmappe.

    - Kopier inn de originale filene.

    - I filutforsker, se på tidspunktet filene ble skrevet.

    - Kopier inn de nye filene.

    - Se at alle filene nå har et nyere tidspunkt.

4. Last opp de nye filene til sputifu med FileZilla. Velg at du ønsker å overskrive filene.

5. Vent i ca 5 minutter, og sjekk at sputifu har registrert endringene.

6. Dersom du også skal endre filnavn, vent i 5 minutter ekstra før du går videre til neste seksjon.

### Endre filnavn

1. Åpne picard og se til at _«rename files»_ er skrud på:  
   **Options** -> **Quick settings** -> Skru på **Rename files**

2. Last inn filene. Dobbeltsjekk at ingen tags blir endret. Lagre.

3. Bruk FileZilla til å slette albumet som er på sputifu.  
   **OBS:** Ikke forhast deg! Trippelsjekk at du sletter riktig mappe.

4. Last opp de nye filene.

## Hjelp, jeg har laget et spøkelse!

Eneste måten å løse det på er å kontakte en admin og spørre pent om hen kan rydde opp etter deg.

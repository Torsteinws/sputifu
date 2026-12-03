# Regler for sputifu

## Foretrukne filer

Vi har ikke noe filpoliti, men vi setter pris på om du laster opp filer av bra kvalitet:

- Helst last opp .flac filer

    - Helst 16 bit.

    - 24 bit går fint, men er ikke foretrukket.

        **Begrunnelse:** Mennesker kan oftest ikke høre forskjell på 16 bit og 24 bit.  
         24 bit tar ca 50% mer diskplass, som videre fører til at det går tregere å streame.  
         Men det fins noen grunner til å velge 24 bit. Velg 24 bit dersom:

        - Du ser for deg at noen ønsker å bruke sangen/albumet i en produksjon.
        - Sangen/albumet betyr veldig mye for deg, og du ønsker å arkivere det med høyest mulig kvalitet.

## Navnekonvensjon

Filer som lastes opp til sputifu skal følge denne navnekonvensjonen.

### Generel

Navnekonvensjon vår er: `artist/år - album/disk-spor sangtittel`

**Eksempel:** `Pink Floyd/1979 - The Wall/2-06 Comfortably Numb.flac`

### Film, Spill, TV-serier

Dersom albumet kommer fra film, spill eller en TV-serie, så bytter man ut `artist` med `franchise`.

**Eksempel:** `Star Wars/2005 - Star Wars: Episode III – Revenge of the Sith (Original Motion Picture Soundtrack)/05 General Grievous`

For å være konsekvent, gjelder dette også for film/spill/tv som ikke er del av en franchise.

**Eksempel:** `Interstellar/2014 - Interstellar/`

### Album med flere artister

Følgende gjelder for album med flere artister, og som ikke er del av en film, spill eller TV-serie:

Hvis albumet er **åpenbart uten tvil** en del av en albumserie, så bytter man ut **artist** med **serie-navn**.

**Eksempel:** `Eurovision Song Contest/2026 - Eurovision Song Contest 2026/`

**Eksempel:** `Hits For Kids/2000 - Hits For Kids 4/`

**Eksempel:** `Hver gang vi møtes/2026 - Hver gang vi møtes 2026/`

Hvis albumet har flere artister, og er **ikke åpenbart** i en albumserie, så bytter man ut **artist** med **Various Artists**.

**Eksempel:** `Various Artists/2021 - Disney Summer Songs/`

**Eksempel:** `Various Artists/2018 - The Best Hits of the 80s/`

Dersom man er i tvil, er det best å putte albumet i `Various Artists`.

### Andre detaljer

- `disk` skal droppes dersom det bare er 1 disk.
- Hvordan `spor` nummereres er avhengig av hvor mange spor det er på albumet.
    - Mindre enn 10 låter på albumet: første spor --> 1
    - Mindre enn 100, mer en 10: første spor --> 01
    - Mindre enn 1000, mer en 100: første spor --> 001
- `disk` følger den samme nummereringstrategien som `spor`

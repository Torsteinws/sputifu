# Picard

Picard er et program som standardiserere navn og tags for musikkfilene dine.

- Installer: [ https://picard.musicbrainz.org/downloads/ ](https://picard.musicbrainz.org/downloads/)
- Wiki: [https://picard-docs.musicbrainz.org/en/latest/about_picard/introduction.html](https://picard-docs.musicbrainz.org/en/latest/about_picard/introduction.html)

## Wizzard (Oppstartshjelper)

Første gang du starter picard får du opp en wizzard som hjelper deg å sette opp programmet. Her kommer en beskrivelse av hva du bør endre.

**Tips:** Hvis du lukker vinduet med et uhell, kan du åpne det igjen ved å trykke: **Help** --> **Show setup wizzard...**

### Organisering av filer

1. Huk av på **Rename files based on tags (e.g. "Artists -Title.mp3")**

2. Huk av på **Move files to a folder structure based on tags**

3. Velg hvilken mappe som du vil at picard skal lagre resultatet i.

    - Hvis du følger [anbefalt mappestruktur](./opplaste-album.md#mappestruktur), så velger du mappen `picard/resultat`

    ![Picard wizzard - steg 01](./bilder/picard/wizzard-01.png)

### Albumbilder

1. Huk av på **Save cover art as separate image files**

    ![Picard wizzard - steg 02](./bilder/picard/wizzard-02.png)

### Ekstra metadata

1. Huk av på **Fetch detailed track relationships (performers, composers, and more)**

    ![Picard wizzard - steg 03](./bilder/picard/wizzard-03.png)

### Oppdateringer

1. Windows og Mac:
    - Huk av på **Check for program updates** [^oppdateringer-1]
2. Alle:
    - Huk av på **Check for plugin updates** [^oppdateringer-2]
    - Huk av på **Check for documentation updates** [^oppdateringer-2]

    ![Picard wizzard - steg 04](./bilder/picard/wizzard-04.png)

[^oppdateringer-1]: Linux-brukere oppdaterer med sin package manager.

[^oppdateringer-2]: Egentlig ikke nødvendig for vårt bruksområde akkurat nå, men det skader ikke å ha det påskrudd.

## Videre konfigurering

Åpne innstillinger, og gjør følgende:

### Metadata

1. Velg **Standardize artist name variations and name changes**
2. Huk av på **Always standardize multi-valued artist tags**

Under **Translations**: [^metadata-oversettelse]

1. Huk av på **Artist names**
2. Huk av på **Album titles**
3. Huk av på **Track titles**
4. Sett **English** på **Preferred locales**
5. Huk av på **Ignore name translation for these language script**
    - Sett feltet til **Latin (100%)**
6. Huk av på **Use artist sort name for translation**

    ![Picard options: metadata](./bilder/picard/option-metadata.png)

[^metadata-oversettelse]: Disse innstillinger gjør at andre alfabeter oversettes til engelsk. Eksempel: Den kjente komponisten 植松 伸夫 vil bli oversatt til Nobuo Uematsu.

### Genres

1. Huk av på **Use genres from MusicBrainz**
2. Sett **Maximum number of genres** til 20 [^sjanger]

    ![Picard options: genres](./bilder/picard/option-genres.png)

[^sjanger]: Overkill, men skader ikke...

### Tags

1. Huk av på **Fix missing seekpoints for FLAC files**

    ![Picard options: tags](./bilder/picard/option-tags.png)

### Cover Art

1. Huk av på **Overwrite the file if it already exists**

    ![Picard options: cover art](./bilder/picard/option-cover-art.png)

### Processing

1. Huk av på **Resize images saved to tags** [^cover-art-processing-1]
    - Sett **Maximum width**: 1000
    - Sett **Maximum height**: 1000
2. Huk av på **Convert images saved to tags**
3. Huk av på **Convert images saved to files**
4. Huk av på **Resize images saved to files** [^cover-art-processing-2]
    - Sett **Maximum width**: 1200
    - Sett **Maximum height**: 1200

    ![Picard options: processing](./bilder/picard/option-processing.png)

[^cover-art-processing-1]: Viktig at cover art ikke tar for mye plass. Store filer gjør det tregere å strømme.

[^cover-art-processing-2]: Bildefiler som er større en 20Mb blir automatisk avvist av sputifu (navidrome).

### Cover Art Archive

1. Velg **Full size** på **Only use images of at most the following size**

    ![Picard options: processing](./bilder/picard/option-cover-art-archive.png)

### Scripting

1. Huk av på **Enable Tagger Script(s)**

2. Lim inn:

    ```taggerscript
    # Multiple artists
    # Recommended by navidrome: https://www.navidrome.org/docs/usage/library/tagging/#picard-specific-tips
    $setmulti(albumartists,%_albumartists%)
    $setmulti(albumartistssort,%_albumartists_sort%)
    $setmulti(artistssort,%_artists_sort%)

    # Album Version
    # Recommended by navidrome: https://www.navidrome.org/docs/usage/library/tagging/#picard-specific-tips
    $set(musicbrainz_albumcomment,%_releasecomment%)
    $if(%_recordingcomment%, $set(subtitle,%_recordingcomment%))

    # Release and Original dates
    # Recommended by navidrome: https://www.navidrome.org/docs/usage/library/tagging/#picard-specific-tips
    $set(releasedate,%date%)
    $set(date,%_recording_firstreleasedate%)
    $set(originaldate,%originaldate%)
    $delete(originalyear)
    ```

    ![Picard options: scripting](./bilder/picard/option-scripting.png)

### Lagre

Lagre endringene du har gjort så langt ved å trykke på **Make It So!**

### Standardisering av filnavn

1. Gå til **Options** --> **File naming scripts** --> **Edit scripts...**

    ![Picard options: file naming scripts - steg 1](./bilder/picard/option-filenaming-01.png)

2. Gå til **Script** --> **Add a new script** --> **Empty / blank script**

    ![Picard options: file naming scripts - steg 2](./bilder/picard/option-filenaming-02.png)

3. Lim inn følgende:

    ```taggerscript
    $noop(--- Artist folder ---)
    $set(_artist_folder,$if2(%albumartist%,%artist%))

    $noop(--- Album folder ---)
    $noop( Prefix year in front of album )
    $noop( Use original release year if known, otherwise release year )
    $set(_year,$if2($left(%originaldate%,4),$left(%date%,4)))
    $set(_year_prefix,$if(%_year%,%_year% - ,))
    $set(_album_folder,%_year_prefix%%album%)

    $noop(--- File name ---)
    $noop( 1. Make all disk numbers have the same amount of digits)
    $set(_disc_number, $num(%discnumber%, 1))
    $if($gt(%totaldiscs%,9),$set(_disk_number,$num(%discnumber%,2)))

    $noop( 2. Make all track numbers have the same amount of digits)
    $set(_track_number,$num(%tracknumber%,1))
    $if($gt(%totaltracks%,9),$set(_track_number,$num(%tracknumber%,2)))
    $if($gt(%totaltracks%,99),$set(_track_number,$num(%tracknumber%,3)))

    $noop( 3. Build track file name)
    $set(_disc_prefix,$if($gt(%totaldiscs%,1),%_disc_number%-,))
    $set(_track_prefix,$if(%_album_folder%,%_track_number% ))
    $set(_track_filename,%_disc_prefix%%_track_prefix%%title%)

    $noop(--- Final path ---)
    $if(_artist_folder,%_artist_folder%/)
    $if(_album_folder,%_album_folder%/,)
    %_track_filename%
    ```

4. Lagre scriptet som **Sputifu navnekonvensjon**

    ![Picard options: file naming scripts - steg 3](./bilder/picard/option-filenaming-03.png)

5. Trykk på **Ja** til å aktivere scriptet nå.

    ![Picard options: file naming scripts - steg 4](./bilder/picard/option-filenaming-04.png)

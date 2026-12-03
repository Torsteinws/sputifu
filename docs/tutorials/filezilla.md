# FileZilla

FileZilla er et program som lar deg overføre filer mellom pc-en din og sputifu.

> [!WARNING]  
> **OBS: VÆR FORSIKTIG!!!**  
> Her har du makten til å slette og føkke med hele samlingen vår. Vær varsom!

- Installer: [https://filezilla-project.org/download.php](https://filezilla-project.org/download.php)

## Oppsett

1. Klikk: **File** --> **Site Manager** --> **New Site**

2. Klikk: **Rename** --> Skriv inn: Sputifu

3. I skjemaet, legg inn:
    - Protocol: SFTP - SSH File Transfer Protocol
    - Host: files.sputifu.no
    - Port: 23
    - Username: Sendes på signal
    - Password: Sendes på signal

4. **[Valgfritt]**: Klikk: **Advanced** --> Ved siden av **Default local directory**, klikk på **Browse...**  
   Hvis du følger [anbefalt mappestruktur](./opplaste-album.md#mappestruktur), så velger du mappen `sputifu/filezilla/`

5. Lagre ved å klikke på OK.

## Oppkobling

Etter å ha gjort stegene ovenfor kan du enkelt koble deg til sputifu ved å klikke på denne knappen:

![Knapp for å koble seg til sputifu](./bilder/filezilla/connect-button.png)

## Anbefalte innstillinger

**Bedre sortering**: ignorer små/store bokstaver når man sorterer filer og mapper.

- **Edit** --> **Settings...** --> **Interface** --> **File lists** --> Endre **Name sorting mode** til **Case insensitive**

## Tips & Triks

- Trykk på F5 for å friske opp filsystemet til FileZilla.
    - Nyttig hvis FileZilla ikke viser oppdatert informasjon.

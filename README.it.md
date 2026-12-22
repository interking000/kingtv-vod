<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="docs/brand/kingtv-wordmark-dark.svg">
  <img src="docs/brand/kingtv-wordmark-light.svg" alt="KING•TV" width="360">
</picture>

**La tua TV in diretta, i tuoi film e le tue serie in un unico media center da ospitare in casa.**

Canali con la guida completa, pausa e registrazioni come un decoder, film e
serie dalle tue playlist e dalle tue cartelle: sulla TV, sul telefono e nel
browser.

[![CI](https://github.com/interking000/kingtv/actions/workflows/ci.yml/badge.svg)](https://github.com/interking000/kingtv/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/interking000/kingtv?include_prereleases&sort=semver)](https://github.com/interking000/kingtv/releases)
[![Licenza: AGPL-3.0](https://img.shields.io/badge/licenza-AGPL--3.0-blue)](LICENSE)

[Funzioni](#funzioni) · [Schermate](#schermate) · [Installazione](#installazione) · [Primi passi](#primi-passi) · [English](README.md)

<img src="docs/screenshots/home.jpg" alt="Home di KING•TV: continua a guardare, film e serie" width="100%">

</div>

## Perché KING•TV

Jellyfin e Plex sono ottimi per i file su disco, ma lenti e scomodi con la
TV in diretta e con playlist da centinaia di migliaia di titoli. I player di
playlist sono veloci, ma restano su un solo dispositivo. KING•TV fa entrambe
le cose: un **server per la casa** che tiene catalogo, guida, registrazioni e
avanzamenti di tutti, e **app** che si usano come un decoder, con il
telecomando.

- **Fatto per cataloghi enormi**: centinaia di migliaia di titoli in un
  database SQLite, ricerca immediata, una scheda per titolo invece di decine
  di copie.
- **La diretta prima di tutto**: numeri dei canali, P+/P−, preferiti, banner
  con "ora" e "a seguire", pausa e riavvolgimento, programmi già andati in
  onda e registrazioni.
- **Tutto in un posto**: playlist (M3U, Xtream Codes: le playlist TV che
  hai diritto di usare) e cartelle di film e serie nella stessa Home, ricerca
  e "Continua a guardare".
- **Riservato**: il traffico verso le playlist può passare solo da una VPN
  (quella WireGuard interna o una sul router), da scegliere alla prima
  playlist; credenziali cifrate; nessuna telemetria.

## Funzioni

| | |
|---|---|
| 📺 **Diretta** | Zapping da telecomando (numeri, P+/P−, solo preferiti), elenco dei canali, ora e a seguire, numerazione ufficiale, sezioni sport e radio, **multivisione** (2 o 4 canali insieme) |
| 🗓️ **Guida TV** | Griglia dei programmi da XMLTV (della playlist e fonti esterne); registra o riguarda dalla guida |
| ⏸️ **Pausa e archivio** | Pausa e riavvolgimento della diretta, programma dall'inizio, archivio della playlist |
| ⏺️ **Registrazioni** | Il programma in onda, dalla guida o per regola ("ogni partita", "il telegiornale", solo dirette), con controllo di disco e connessioni; "salta la pubblicità" con Comskip (facoltativo, da installare a parte: non è nell'immagine Docker) |
| 🎬 **Film e serie** | Locandine, trama e cast, continua a guardare, episodio successivo, la mia lista, salta la sigla, lingua dell'audio e sottotitoli, MKV/AVI/HEVC convertiti al volo (anche con la scheda grafica: VAAPI, Quick Sync, NVENC) |
| ⬇️ **Download** | Film, episodi, stagioni o serie intere copiati sul disco del server, da guardare senza la playlist; uno alla volta e solo con una connessione libera (chi guarda ha la precedenza), anche solo di notte. Da lì l'app Android li copia, con le registrazioni finite, sul telefono, su una scheda SD o su una chiavetta USB, da guardare senza rete |
| 📁 **Raccolte locali** | Cartelle di film o serie con i nomi di Jellyfin/Kodi/Plex, file `.nfo` e immagini accanto ai video |
| 📡 **Sorgenti** | Xtream Codes, playlist M3U (un indirizzo, un file o un link di condivisione di Google Drive o Dropbox) e portali Stalker (MAC) |
| 🧹 **Selezione del catalogo** | Scegli il tuo paese e tieni solo i paesi, gli anni e le categorie che vuoi, riconosciuti in ogni grafia («UK \| Sport», «\|DE\| Filme», «Live Francia»), con anteprima |
| 👪 **Profili** | Avanzamenti e preferiti per persona, profili bambini, dispositivi abbinati con un codice o con l'account di casa (OpenID Connect: Authelia, Authentik, Keycloak…) |
| ✨ **Assistente** | Facoltativo: integrato (KING•TV scarica e fa girare il modello in casa), Claude e altri servizi online con una chiave API, oppure un tuo server. Scrivi una regola di registrazione con una frase, registra "solo questa volta" ("il film di stasera su Rai 1", "Feyenoord Inter"), chiedi cosa guardare stasera |
| 🔌 **Altre app** | Plex, Jellyfin ed Emby vedono KING•TV come sintonizzatore HDHomeRun; playlist M3U e guida XMLTV per TiviMate, Kodi, VLC |
| 🔒 **VPN interna** | WireGuard dentro server e app: con *solo tramite VPN* acceso (il predefinito, scelto alla prima playlist), senza VPN le playlist non vengono mai contattate |
| 💾 **Backup** | Backup cifrati e copie automatiche; avvisi su VPN, playlist, guida e disco |
| 🖼️ **Schede** | Dalla playlist, dai file `.nfo` o da TMDB con una tua chiave |

### App

| Piattaforma | |
|---|---|
| **Browser** | L'interfaccia completa, per telecomando e mouse |
| **Android, Android TV, Fire TV** | Player nativo (Media3) per ogni formato, picture in picture su telefoni e tablet; funziona anche **da sola, senza server** |
| **LG webOS** | App per TV (consigliato webOS 22 o successivo) |
| **Server Linux** | x86-64, ARM64 (Raspberry Pi 4/5), ARMv7; un solo programma, SQLite |

## Stato

KING•TV è giovane: il primo commit è del 29 ottobre 2026 e ci lavora una
persona. Gira ogni giorno a casa dell'autore (un server Linux con una
playlist Xtream Codes dietro una VPN, guardato dal browser, da un telefono
Android e da una TV LG webOS) e ogni versione passa i test automatici.

Non ancora provati su dispositivi veri: box Android TV e Fire TV, Raspberry
Pi e altri server ARM, il template Unraid. Sono compilati e dovrebbero
funzionare; le segnalazioni sono benvenute (apri una issue con dispositivo e
versione).

## Schermate

| | |
|---|---|
| <img src="docs/screenshots/tv.jpg" alt="Diretta con ora e a seguire"> | <img src="docs/screenshots/guide.jpg" alt="Guida TV"> |
| Diretta: gli altri canali senza cambiare | Guida TV |
| <img src="docs/screenshots/tv-list.jpg" alt="Elenco dei canali"> | <img src="docs/screenshots/movies.jpg" alt="Film"> |
| Elenco dei canali con i preferiti | Film |
| <img src="docs/screenshots/detail.jpg" alt="Scheda di un film"> | <img src="docs/screenshots/series.jpg" alt="Serie con stagioni ed episodi"> |
| Scheda di un film | Serie, stagioni e avanzamento |
| <img src="docs/screenshots/settings.jpg" alt="Raccolte locali"> | <img src="docs/screenshots/phone-home.jpg" alt="Home sul telefono" width="30%"> <img src="docs/screenshots/phone-tv.jpg" alt="Canali sul telefono" width="30%"> <img src="docs/screenshots/phone-assistant.jpg" alt="Telefono: cosa guardo stasera" width="30%"> |
| Raccolte, con la scelta della cartella | Sul telefono |
| <img src="docs/screenshots/assistant-tonight.jpg" alt="Assistente: cosa guardo stasera"> | <img src="docs/screenshots/assistant-once.jpg" alt="Assistente: registra solo questa volta"> |
| Assistente: cosa guardare stasera, tra TV e libreria, con il perché | Assistente: "registra il film di stasera", solo questa volta o ogni volta |
| <img src="docs/screenshots/assistant-rule.jpg" alt="Assistente: una regola da una frase"> | <img src="docs/screenshots/assistant-settings.jpg" alt="Impostazioni dell'assistente"> |
| Assistente: una regola di registrazione da una frase, da controllare prima di salvare | Impostazioni dell'assistente: integrato, servizio online o un tuo server |

<sub>Dati di esempio: canali e guida inventati, i film open source del Blender
Studio (CC BY) e qualche titolo inventato illustrato con foto di pubblico dominio.
I loghi dei titoli sono scritte disegnate per la demo, non i loghi dei film.
Crediti delle immagini: [docs/screenshots/CREDITS.md](docs/screenshots/CREDITS.md).</sub>

## Installazione

Scarica i pacchetti dall'[ultima release](https://github.com/interking000/kingtv/releases).
**Guida passo passo** per server, Android, Android TV, Fire TV e TV LG:
[docs/installazione.md](docs/installazione.md).

**Server (Linux)**

```sh
tar xzf kingtv-server_*_linux_amd64.tar.gz && cd kingtv-server_*/
sudo useradd --system --home /var/lib/kingtv --shell /usr/sbin/nologin kingtv
sudo install -m 755 kingtv-server kingtv-update /usr/local/bin/
sudo install -d -o kingtv -g kingtv -m 700 /var/lib/kingtv
sudo cp kingtv.service /etc/systemd/system/ && sudo systemctl enable --now kingtv
```

Installa `ffmpeg` della tua distribuzione per pausa della diretta,
registrazioni e MKV/AVI nel browser. Per aggiornare poi: `sudo kingtv-update`
(le app Android propongono da sole il loro aggiornamento).

**Docker**: `ghcr.io/interking000/kingtv` (x86-64, ARM64, ARMv7, con ffmpeg):

```sh
docker run -d --name kingtv --restart unless-stopped -p 8095:8095 -v kingtv-data:/var/lib/kingtv ghcr.io/interking000/kingtv
```

(i dati restano nel volume `kingtv-data`; c'è un
[file Compose](packaging/docker-compose.yml) pronto). Il token di
amministrazione per il primo accesso:
`docker exec kingtv cat /var/lib/kingtv/admin.token`.

**Android / Android TV / Fire TV**: installa `KING•TV.apk`, poi
indica l'indirizzo del server oppure scegli *Usa questo dispositivo da solo*.
Dalla 0.6.17 <https://github.com/interking000/kingtv/releases/latest/download/KING•TV.apk>
scarica sempre l'ultima versione (beta escluse): comodo su una Fire TV,
nell'app Downloader.

**LG webOS**: installa `app.kingtv.client_<versione>_all.ipk` con la
[CLI webOS](https://webostv.developer.lge.com/develop/tools/cli-introduction)
su una TV in Modalità sviluppatore (vedi la [guida](docs/installazione.md#tv-lg-webos)).
**Samsung (beta)** — `KING•TV.wgt`, non firmato: si installa con Apps2Samsung o
Tizen Studio (vedi la [guida](docs/installazione.md#samsung-e-altre-tv)). Altre TV: usa il browser della TV.

Dai sorgenti: [docs/sviluppo.md](docs/sviluppo.md) e `scripts/release.sh`.

## Primi passi

1. Apri `http://<server>:8095` e incolla il token di amministrazione che
   trovi in `/var/lib/kingtv/admin.token` (con Docker:
   `docker exec kingtv cat /var/lib/kingtv/admin.token`). La lingua
   segue il dispositivo e si cambia in **Impostazioni → Lingua**. KING•TV
   chiede poi da dove guardi, con le bandiere: tiene canali, film e serie
   del tuo paese e lascia fuori gli altri.
2. **Impostazioni → Abbonamenti**: la prima volta chiede come KING•TV
   raggiunge il provider: con una VPN WireGuard (incolli il `.conf`), con
   una VPN che usi già sul router o sul dispositivo, oppure senza VPN. Poi
   aggiungi una playlist M3U o Xtream Codes: il catalogo si scarica subito
   e il suo riquadro mostra la fase e il tempo.
3. **Impostazioni → Raccolte**: aggiungi una cartella di film o di serie.
4. **Impostazioni → Dispositivi**: abbina TV e telefoni con il codice che
   mostrano.

## Come è fatto KING•TV

KING•TV è scritto con un assistente di programmazione basato su AI, Claude
Code di Anthropic. Ogni commit lo dice (`Co-Authored-By: Claude`) e
[AGENTS.md](AGENTS.md) contiene le regole con cui lavora. Una persona decide
cosa fa KING•TV e come si comporta (ogni scelta è una
[scheda di decisione](docs/decisioni/README.md) scritta e approvata
dall'autore), lo prova a casa e decide cosa pubblicare.

Cosa tiene il codice sotto controllo:

- circa 7.500 righe di test Go, eseguiti con il controllo delle race a ogni
  modifica, con `gofmt`, `go vet` e una ricerca di segreti (gitleaks) nella CI;
- le modifiche all'interfaccia provate in un browser vero a misura di TV e di
  telefono, con i tasti del telecomando;
- il traffico verso i provider passa da un solo client (e dalla VPN quando
  richiesta), credenziali cifrate, nessun dato reale nel repository;
- vulnerabilità segnalate in privato ([SECURITY.md](SECURITY.md)).

## Documentazione

- [Decisioni di progetto](docs/decisioni/README.md): una scheda per ogni
  scelta, con opzioni e motivi.
- [Direzione: principi, scenari e roadmap](docs/direzione.md).
- [Sviluppo, struttura del codice e API HTTP](docs/sviluppo.md), e
  [AGENTS.md](AGENTS.md): regole, verifiche e rilasci per chi contribuisce.

## Contenuti

KING•TV **non fornisce contenuti**: è un player e un media center. Playlist,
guide e cartelle le aggiunge chi lo usa, che ne è responsabile: usa solo
sorgenti per cui hai i diritti. Le issue e le discussioni che chiedono
playlist, canali o provider vengono chiuse senza risposta.

Questo prodotto usa le API di TMDB ma non è approvato né certificato da
[TMDB](https://www.themoviedb.org).

## Contribuire

Segnalazioni e pull request sono benvenute: leggi
[CONTRIBUTING.md](CONTRIBUTING.md) (i contributi si accettano con un accordo
di contribuzione) e [SECURITY.md](SECURITY.md) per le vulnerabilità.

## Licenza

KING•TV è software libero con licenza
**[GNU Affero General Public License v3.0](LICENSE)**: puoi usarlo, studiarlo,
modificarlo e condividerlo; chi distribuisce una versione modificata, o la
offre come servizio in rete, deve renderne disponibile il codice con la
stessa licenza.

**Licenza commerciale.** Per includere KING•TV in un prodotto o servizio
senza pubblicarne il codice è disponibile una licenza commerciale: contatta
l'autore ([interking000 su GitHub](https://github.com/interking000)).

**Nome e logo.** La licenza riguarda il codice, non il marchio. Il nome
"KING•TV" e i loghi in [`docs/brand`](docs/brand) identificano questo
progetto: fork e versioni modificate sono benvenuti, ma devono usare un nome
e un logo diversi e non presentarsi come il KING•TV ufficiale o come
approvati dall'autore. Dire che un progetto è "basato su KING•TV" o "un fork
di KING•TV" va bene. Le build non modificate delle release ufficiali possono
mantenere il nome.

Le librerie incluse mantengono le loro licenze (Apache-2.0, MIT, ISC, BSD),
indicate accanto ai file.

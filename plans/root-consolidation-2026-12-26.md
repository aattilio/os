# Milestone — Radice 2026-12-26

Direttiva: nessun codice JavaScript, Python o Lua dentro gli script Bash; ogni problema va risolto alla radice; pulizia e valutazione tracciabile dei punti riportati.

## Estratti i programmi non-Bash

Tutto il codice Python, Lua e JavaScript che era incorporato in heredoc o in `python3 -c` dentro script Bash è ora in file propri. Gli script Bash chiamano il file con i suoi argomenti e non contengono più blocchi di altri linguaggi.

- CI e policy locale: `.github/scripts/local-policy-removals.py`, `.github/scripts/local-policy-scrolling.py`, `.github/scripts/sync-local-removed-packages.py`, `.github/scripts/local-iso-patch-pkgs.py`, `.github/scripts/local-iso-patch-isotest.py`, `.github/scripts/local-iso-patch-builder.py`. `enforce-local-policy.sh` e `sync-local.sh` chiamano i file accanto a sé.
- Comandi in `bin/`: `default/helpers/camera-privacy.py`, `camera-tuning-socket.py`, `menu-keybindings-scan.lua`, `remove-ai-hermes.py`, `qualcomm-match-dtb.py`, `provision-owner-finished-icon.py`, `boot-switch-cmdline-equivalent.py`, `tailscale-receive-preview.py`, `luks-recovery-key.py`, `agent-look-page.js`, `python-has-module.py`.
- Installazione: `install/provisioning/luks-rekey-calibration.py`, `install/provisioning/progress-icon-cell.py`, `install/hardware/microsoft/surface-pro-12th-edition-edid.py`.
- Migrazioni una tantum: `migrations/helpers/copy-url-repair.py`, `1794938310-herdr-update-state.py`, `1795477164-caps-lock.py`, `1795799308-drive-keys.py`, `1796457399-folio-bookmarks.py`, `transparency-example.lua`.
- `bin/omarchy-upgrade-to-quattro` è uno script autonomo per installazioni pre-quattro: le sue tre patch sono state riscritte in Bash puro invece di dipendere da file nuovi, così resta eseguibile anche dove `default/helpers/` non esiste ancora.

Le nuove posizioni sono coperte dal packaging: `default/**` va in `/usr/share/omarchy/default/`, `install/**` in `/usr/share/omarchy/install/`, `migrations/**` in `/usr/share/omarchy/migrations/`. Non serve aggiungere nomi ai PKGBUILD.

`test/shell.d/config-test.sh` ha una guardia che fallisce se uno script Bash in `bin/`, `install/`, `migrations/` o `.github/scripts/` reintroduce un heredoc Python/Lua/JS o una chiamata `python -c`, `node -e` o `lua -e`.

## Valutazione dei punti riportati

I punti riportati sono in gran parte confini dichiarati del progetto, non difetti aperti. Dove serve un'azione, è inclusa.

| Punto | Valutazione | Azione |
|---|---|---|
| Nessuna transazione unica tra pacchetti, `/omarchy` e migrazioni | Limite di pacman, dichiarato in `docs/local-runtime.md`; il record di completamento indica solo l'esito dell'ultimo tentativo | Resta un limite documentato; lo stato incerto si traduce in un nuovo update completo, non in una riparazione parziale |
| Rifiuto di `/omarchy` sporco, avanti o divergente | Invariante voluto: evita che un aggiornamento distrugga commit locali | Nessun cambio |
| Migrazioni rimandate in modalità automatica | Scelta di sicurezza: le migrazioni con comandi privilegiati ambigui non girano da sole | Nessun cambio |
| Pinnaggio sul commit durante l'aggiornamento | Guardia voluta contro il cambio del ramo a metà update; si rilancia sul nuovo risultato testato | Nessun cambio |
| Nessun fallback a `sudo` senza password | Voluto: l'elevazione passa da pkexec/polkit e serve una sessione con agente di autorizzazione | Nessun cambio |
| `pacman -Syu` libero fuori da `omarchy update` | Già documentato come causa di disallineamento menu/comandi | Nessun cambio |
| Niente sottomoduli o `.gitattributes` nelle istantanee | Scelta di sicurezza delle istantanee di build | Nessun cambio |
| Conflitti di fusione bloccanti | Risolto in questo ciclo: il sync risolve solo i percorsi della policy locale e si ferma sugli altri | Fatto in `sync-local.sh` e test `local-enforce-test.sh` |
| Permessi GitHub Actions durante la modifica dei workflow | Limite esterno di GitHub, già gestito con il nuovo tentativo sull'ultima `local` | Nessun cambio nel repository |
| Configurazione Brave | È una configurazione di stabilità testata, non una garanzia contro bug futuri di browser o driver | Resta dichiarata in `docs/local-runtime.md` |
| Dock, vetro, anteprime tema, terminale flottante rimossi | Invarianti già applicati dalla policy locale | Nessun cambio |
| Nessuna verifica dell'integrità di ogni singolo file né avvio automatico di update dai controlli di integrità | Scelta: l'integrità non è un pulsante di aggiornamento | Nessun cambio |
| L'ISO non viene scritta su USB e non sovrascrive un file esistente | Comportamento voluto degli script di assemblaggio | Nessun cambio |
| Nessuna cattura del desktop attivo senza autorizzazione | Regola operativa del progetto | Nessun cambio |

## Verifiche eseguite

Passano i test delle aree toccate: `config-test.sh`, `local-enforce-test.sh`, `local-update-runner-test.sh`, `camera-tuning-test.sh`, `keybindings-menu-test.sh`, `qualcomm-device-trees-test.sh`, `upgrade-to-quattro-test.sh`, `tailscale-receive-test.sh`, `luks-tpm2-test.sh`, `luks-rekey-journal-test.sh`, `provision-owner-keyboard-test.sh`, `provision-owner-regdom-test.sh`, `platform-packages-test.sh`, `google-services-test.sh`, `launcher-remove-test.sh`, `agent-look-page-test.sh`, `boot-switch-revert-test.sh`, `migrate-scope-test.sh`, `migrate-notify-test.sh`, `privileged-heredoc-test.sh`, `i18n-test.sh`.

# Milestone — Radice 2026-12-26

Direttiva: nessun codice JavaScript, Python o Lua dentro gli script Bash; ogni problema va risolto alla radice; pulizia e valutazione tracciabile dei punti riportati.

## Estratti i programmi non-Bash

Tutto il codice Python, Lua e JavaScript che era incorporato in heredoc o in `python3 -c` dentro script Bash è ora in file propri. Gli script Bash chiamano il file con i suoi argomenti e non contengono più blocchi di altri linguaggi.

- CI e policy locale: `.github/scripts/py/local-policy-removals.py`, `.github/scripts/py/local-policy-scrolling.py`, `.github/scripts/py/sync-local-removed-packages.py`, `.github/scripts/py/local-iso-patch-pkgs.py`, `.github/scripts/py/local-iso-patch-isotest.py`, `.github/scripts/py/local-iso-patch-builder.py`. `enforce-local-policy.sh` e `sync-local.sh` chiamano i file accanto a sé.
- Comandi in `bin/`: `default/py/camera-privacy.py`, `camera-tuning-socket.py`, `menu-keybindings-scan.lua`, `remove-ai-hermes.py`, `qualcomm-match-dtb.py`, `provision-owner-finished-icon.py`, `boot-switch-cmdline-equivalent.py`, `tailscale-receive-preview.py`, `luks-recovery-key.py`, `agent-look-page.js`, `python-has-module.py`.
- Installazione: `install/provisioning/py/luks-rekey-calibration.py`, `install/provisioning/py/progress-icon-cell.py`, `install/hardware/microsoft/py/surface-pro-12th-edition-edid.py`.
- Migrazioni una tantum: `migrations/py/copy-url-repair.py`, `1794938310-herdr-update-state.py`, `1795477164-caps-lock.py`, `1795799308-drive-keys.py`, `1796457399-folio-bookmarks.py`, `transparency-example.lua`.
- `bin/omarchy-upgrade-to-quattro` è uno script autonomo per installazioni pre-quattro: le sue tre patch sono state riscritte in Bash puro invece di dipendere da file nuovi, così resta eseguibile anche dove `default/` non esiste ancora.

Le nuove posizioni sono coperte dal packaging: `default/**` va in `/usr/share/omarchy/default/`, `install/**` in `/usr/share/omarchy/install/`, `migrations/**` in `/usr/share/omarchy/migrations/`. Non serve aggiungere nomi ai PKGBUILD.

`test/shell.d/config-test.sh` ha una guardia che fallisce se uno script Bash in `bin/`, `install/`, `migrations/` o `.github/scripts/` reintroduce un heredoc Python/Lua/JS o una chiamata `python -c`, `node -e` o `lua -e`.

## Valutazione dei punti riportati

I punti riportati sono in gran parte confini dichiarati del progetto, non difetti aperti. Dove serve un'azione, è inclusa.

| Punto | Valutazione | Azione |
|---|---|---|
| Nessuna transazione unica tra pacchetti, `/omarchy` e migrazioni | Limite di pacman, dichiarato in `docs/local-runtime.md`; il record di completamento indica solo l'esito dell'ultimo tentativo | Resta un limite documentato; lo stato incerto si traduce in un nuovo update completo, non in una riparazione parziale |
| `/omarchy` sporco, avanti o divergente | Un checkout divergente bloccava ogni aggiornamento successivo anche quando il lavoro locale era solo un residuo | Ora i commit non pubblicati sono salvati su `backup/local-unpublished-*` e il checkout torna al ref pubblicato; l'albero sporco resta rifiutato |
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

Passano i test delle aree toccate: `config-test.sh`, `local-enforce-test.sh`, `local-update-runner-test.sh`, `update-dev-recovery-test.sh`, `camera-tuning-test.sh`, `keybindings-menu-test.sh`, `qualcomm-device-trees-test.sh`, `upgrade-to-quattro-test.sh`, `tailscale-receive-test.sh`, `luks-tpm2-test.sh`, `luks-rekey-journal-test.sh`, `provision-owner-keyboard-test.sh`, `provision-owner-regdom-test.sh`, `platform-packages-test.sh`, `google-services-test.sh`, `launcher-remove-test.sh`, `agent-look-page-test.sh`, `boot-switch-revert-test.sh`, `migrate-scope-test.sh`, `migrate-notify-test.sh`, `privileged-heredoc-test.sh`, `i18n-test.sh`, `pkg-drop-test.sh`, `region-pacman-test.sh`, `show-logo-test.sh`, `theme-set-splash-test.sh`, `apply-lock-test.sh`, `launch-browser-test.sh`, `security-fingerprint-remove-test.sh`, `fingerprint-package-test.sh`, `desktop-entry-launch-test.sh`.

## Secondo ciclo — 2026-12-26 (layout, logo, upstream dinamico)

- **Directory del codice:** i file Bash condivisi sono in `install/scripts/`, `default/scripts/`, `.github/scripts/` e `scripts/`; Python, Lua, JavaScript e PowerShell isolati sono in `default/py/`, `default/lua/`, `default/js/`, `migrations/py/`, `migrations/lua/`, `install/provisioning/py/`, `install/hardware/microsoft/py/`, `.github/scripts/py/`, `.github/scripts/ps1/` e `scripts/py/`. Tutti i chiamanti, test e riferimenti di packaging sono stati aggiornati.
- **Logo:** il logo esteso è stato tolto da `logo.txt`, `logo.svg`, `default/plymouth/logo.png`, `default/splash/ui/Logo.qml`, `bin/omarchy-show-logo`, splash, startup cover, provisioning e branding. Ovunque si usa il glifo 15×15: blocco 30×15 in terminale, SVG 300×300, PNG RGBA 300×300 a cinque bande, cinque bande in QML, tier Braille responsivi e fallback al solo glifo.
- **Upstream dinamico:** `default/scripts/upstream.sh` risolve il branch di default con `git ls-remote --symref`; lo usano `sync-local.sh`, `omarchy-update-dev` e i workflow, mentre `local-release-iso.yml` lascia il checkout sul default di `omacom/omarchy-iso`. Nessun nome di branch upstream è più hardcoded nel codice operativo.
- **Divergenza `/omarchy`:** `omarchy-update-dev` salva i commit non pubblicati su un branch di backup con timestamp e riporta il checkout al ref pubblicato; il test `update-dev-recovery-test.sh` copre il caso. Il checkout live `/omarchy` va riconciliato con questo meccanismo.
- **Sprint:** completata la sostituzione di `$USER` con l'account effettivo (`id -un` o `SUDO_USER`/`PKEXEC_UID`) in migrazioni, helper browser/processi, Tailscale, lock, TPM, fingerprint e SSH; aggiunta la nota di audit dello Sprint 8.
- **Documentazione:** README, `docs/local-runtime.md`, `docs/file-layout.md`, `docs/boot-splash.md`, `docs/i18n.md`, `docs/testing.md`, `AGENTS.md` e `plans/quality-sprints.md` aggiornati in prosa.

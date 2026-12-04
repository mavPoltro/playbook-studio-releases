# Playbook Studio – download

Editor di schemi di football americano (playbook) per Windows e Mac. Gratuito.

Scarica l'ultima versione dalla pagina **[Releases](../../releases/latest)**:

| File | Per |
|---|---|
| `PbkDesignProX64.exe` | Windows 10/11 con processore Intel o AMD (la maggior parte dei PC) |
| `PbkDesignProARM64.exe` | Windows 11 con processore ARM (es. Snapdragon) |
| `PlaybookStudio-AppleSilicon.dmg` | Mac con chip Apple (M1, M2, M3, M4…) |
| `PlaybookStudio-Intel.dmg` | Mac con processore Intel |

Quale Mac ho? Menu  → *Informazioni su questo Mac*: alla voce *Chip* c'è "Apple M…", alla voce *Processore* c'è "Intel".

Il programma controlla da solo, all'avvio, se c'è una versione nuova e si aggiorna.

---

## Mac: il modo più semplice (un comando)

Apri il **Terminale** (Launchpad → Altro → Terminale, oppure ⌘ + Spazio e scrivi "Terminale"),
incolla questa riga e premi Invio:

```
curl -fsSL https://raw.githubusercontent.com/mavPoltro/playbook-studio-releases/main/installa.sh | sh
```

Il comando sceglie da solo la versione giusta per il tuo Mac (Apple Silicon o Intel), la installa in
*Applicazioni* e la apre. **Nessun avviso di sicurezza**, nessun passaggio in più.
Lo stesso comando serve anche per reinstallare o aggiornare a mano.

## Mac: installazione dal file .dmg

Playbook Studio è gratuito e non è registrato presso Apple (la registrazione costa 99 € l'anno),
quindi la prima volta macOS mostra un avviso del tipo *"Impossibile aprire PlaybookStudio perché
Apple non può verificarlo"*. Si risolve una volta sola:

1. Apri il `.dmg` e trascina **PlaybookStudio** nella cartella **Applicazioni**.
2. Apri PlaybookStudio da Applicazioni: compare l'avviso. Premi **Fine** (o **OK**), *non* "Sposta nel cestino".
3. Apri **Impostazioni di Sistema → Privacy e sicurezza**, scorri fino in fondo alla sezione **Sicurezza**:
   c'è la riga *"PlaybookStudio è stato bloccato…"*. Premi **Apri comunque** e conferma con la password
   (o Touch ID).
4. Riapri PlaybookStudio e scegli **Apri**.

Dalla volta successiva si apre normalmente, e anche gli aggiornamenti automatici non chiedono più nulla.

> Sui Mac con macOS 14 Sonoma o precedenti basta anche: clic destro sull'app → **Apri** → **Apri**.

**Alternativa per esperti**: dopo averla copiata in Applicazioni, nel Terminale:
`xattr -dr com.apple.quarantine /Applications/PlaybookStudio.app`

---

## Windows

Al primo avvio può comparire **"Windows ha protetto il PC"** (il programma non ha una firma a pagamento):
clicca **Ulteriori informazioni → Esegui comunque**. Succede solo la prima volta.

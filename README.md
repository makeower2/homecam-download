# ARSTL Dohled – stažení

**Stránka ke stažení (bez přihlášení):** https://makeower2.github.io/homecam-download/


**ARSTL Dohled** – otevřený domácí kamerový systém: **telefon** vysílá obraz a zvuk po domácí síti, **počítač** zobrazí živý náhled, hladinu zvuku a umí nahrávat do souborů.

> **Používejte jen otevřeně a se souhlasem všech dospělých v domácnosti.** Telefon v roli kamery viditelně hlásí, že vysílá. Aplikace nemá skrytý režim a nemá sloužit ke skrytému nahrávání jiných osob.

## Stažení (kliknutím)

| Zařízení | Soubor | Odkaz |
|---|---|---|
| **Android 9+ (kamera)** | `arstl-dohled-telefon.apk` | [**Stáhnout APK**](https://github.com/makeower2/homecam-download/raw/main/download/arstl-dohled-telefon.apk) |
| **Ubuntu / Debian (počítač)** | `arstl-dohled_amd64.deb` | [**Stáhnout DEB**](https://github.com/makeower2/homecam-download/raw/main/download/arstl-dohled_amd64.deb) |
| Windows (počítač) | `arstl-dohled.exe` | zatím není (vyžaduje automatické sestavení) |

Kontrolní součty SHA-256: [SHA256SUMS.txt](download/SHA256SUMS.txt)

## Instalace bez terminálu

**Telefon (kamera)**
1. Otevřete tento odkaz v prohlížeči **v telefonu** a stáhněte `arstl-dohled-telefon.apk`.
2. Ťukněte na stažený soubor. Android nabídne povolení „instalovat z neznámých zdrojů" pro prohlížeč – povolte ho jen pro tuto instalaci.
3. Spusťte aplikaci, povolte kameru a mikrofon a stiskněte **Spustit vysílání**. Na obrazovce uvidíte adresu, např. `http://192.168.0.5:8080/video`.

**Počítač s Windows**
1. Stáhněte `arstl-dohled.exe` a dvakrát na něj klikněte.
2. Windows SmartScreen může upozornit na „neznámého vydavatele", protože soubor není podepsaný. Zvolte *Další informace → Přesto spustit*.

**Počítač s Ubuntu / Debianem**
1. Stáhněte `arstl-dohled_amd64.deb` a otevřete ho dvojklikem (Ubuntu Software / Instalátor balíčků), poté *Nainstalovat*. Potřebné knihovny včetně `ffmpeg` se doinstalují samy (je potřeba internet).
2. Spusťte **ARSTL Dohled** z nabídky aplikací.

## Použití

1. Doma stačí stejná Wi-Fi. Na dálku použijte Tailscale (viz „Na dálku“ níže).
2. V okně ARSTL Dohled stiskněte **Hledat telefony** (adresa se vyplní sama) nebo zadejte IP telefonu ručně (např. `192.168.0.5`). Přidejte **heslo, které ukazuje telefon**, a stiskněte **Připojit**.
3. Obraz můžete otočit (bez otočení / doprava / doleva / 180°; telefon už obraz narovnává sám). Tlačítko **Nahrávat** ukládá video se zvukem do souborů `.mkv` po 5 minutách.

Zaškrtnutím **Poslouchat** uslyšíte zvuk z telefonu. Hladina zvuku se ukazuje vždy a zvuk je i ve záznamu.

## Poznámky

- Programy nejsou podepsané a vznikly automatickým sestavením; instalujte je jen z tohoto repozitáře.
- Telefon vysílá bez šifrování a bez hesla po vaší domácí síti. Nepoužívejte ho ve veřejné Wi-Fi.

## Na dálku (mobilní data, víkend pryč)

1. Nainstalujte zdarma **Tailscale** na kameru, na domácí počítač i na telefon, kterým se díváte; přihlaste je ke stejnému účtu.
2. Kamera zobrazí kromě Wi-Fi adresy i adresu **VPN (Tailscale)** začínající `100.`. Tu zadejte v počítači, nebo ji otevřete v prohlížeči telefonu (`http://100.x.x.x:8080` – živý obraz + přehrávač zvuku).
3. Na mobilních datech zapněte v kameře **Úsporný režim** (~2 snímky/s).
4. **Nepřesměrovávejte port 8080 do internetu** – spojení bez VPN není šifrované.

## Sledování z internetu přes domácí počítač (bez cizího účtu)

1. V aplikaci na PC zaškrtněte **Sledování z internetu** (port 8443). Zobrazí se heslo pro sledování, **heslo kamery** a **kód spárování**.
2. Na routeru přesměrujte **jen TCP port 8443** na počítač. Ověřte tlačítkem **Zjistit veřejnou IP**, že připojení není sdílené u operátora.
3. **Sledování:** `https://veřejná-IP:8443`, uživatel `dohled`.
4. **Kamera na mobilních datech:** v telefonu zaškrtněte **Vysílat na domácí počítač**, vložte adresu, heslo kamery a kód spárování. Telefon se k PC připojí sám (odchozí spojení) a PC obraz zobrazí a může nahrávat.

Šifrování TLS; telefon vysílá jen počítači s odpovídajícím kódem spárování; po 5 špatných pokusech blokace adresy na 15 minut; diváci mají jen čtení.

**Více kamer a přiblížení.** Tlačítkem **＋ Další kamera** přidáte další kameru do téhož okna (až 4 vedle sebe, tlačítko ✕ Odebrat ji zase odstraní); druhému telefonu nastavte *Číslo kamery* 2 (u vysílání přes hub). Přiblížení ovládají tlačítka − / 1× / + v okně PC, na stránce hubu i na stránce telefonu.


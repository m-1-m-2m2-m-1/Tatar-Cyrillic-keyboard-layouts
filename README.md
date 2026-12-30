# Tatar keyboard layouts

*Татар клавиатурасы раскладкалары: GNU/Linux (X.org) һәм Android өчен.*

## Layouts / Раскладкалар

| X.org | Android | Description | Аңлатма |
|---|---|---|---|
| `mn_tt` | `mn_tt.xml` | Mongolian Cyrillic with Tatar letters | Татар хәрефләре өстәлгән монгол раскладкасы |
| `tt_phonetic` | `tatar_phonetic.xml` | Tatar phonetic (QWERTY positions) | Фонетик раскладка (QWERTY урыннары) |
| `tt_frequency` | `tt_frequency.xml` | Based on letter-pair frequency | Хәреф парлары ешлыгына нигезләнгән |
| `zamanalif2` | `zamanalif2.xml` | Tatar Latin, Zamanälif-2 | Татар латиницасы, Заманәлиф-2 |

## GNU/Linux (X.org)

*Урнаштыру һәм кабызу.*

```sh
sudo sh install.sh
setxkbmap -layout "us,tt_frequency" -option grp:alt_shift_toggle
```

- Replace `tt_frequency` with any name from the table. *Таблицадагы теләсә кайсы исемне языгыз.*
- Switch languages with Alt+Shift. *Телне Alt+Shift белән алыштырыгыз.*
- AltGr (right Alt) types the extra letters. *Өстәмә хәрефләр уң Alt белән языла.*
- `setxkbmap` lasts until logout; add the line to `~/.xprofile`. *Сеанс беткәнче генә эшли, юлны `~/.xprofile` файлына өстәгез.*
- GNOME, KDE and Wayland sessions may ignore it. *GNOME, KDE һәм Wayland бу көйләүне исәпкә алмаска мөмкин.*

To remove / *Бетерү*:

```sh
sudo sh install.sh uninstall
```

## Android

*Unexpected Keyboard кушымтасы кирәк.*

1. Install **Unexpected Keyboard**. *Кушымтаны урнаштырыгыз.*
2. Open its settings, add a layout and choose **Custom layout**. *Көйләүләрдә раскладка өстәгез һәм Custom layout сайлагыз.*
3. Paste the whole contents of a file from `android/`. *`android/` папкасындагы файлның бөтен эчтәлеген куегыз.*

Swipe on a key to get digits, extra letters and symbols; the small labels show the direction. *Саннар, өстәмә хәрефләр һәм билгеләр өчен төймә өстендә бармагыгызны шудырыгыз; кечкенә язулар юнәлешне күрсәтә.*

`install.sh` is for Linux only. *`install.sh` Android өчен түгел.*

## Status / Халәте

The X.org files were compile-checked, but not typed on a live X server. The Android files were checked as XML, not on a phone.

*X.org файллары компиляциядә тикшерелде, ләкин чын X серверда сыналмады. Android файллары XML буларак тикшерелде, телефонда сыналмады.*

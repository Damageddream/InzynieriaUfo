#!/usr/bin/env python3
"""Szacowanie rozmiaru bazy danych systemu UFO/UAP (oferta, pkt 2.1).

Właściciel: Osoba 1. Uruchomienie: python3 docs/szacowanie_rozmiaru.py
Wynik (tabele Markdown) wklejamy do docs/2.1_szacowanie_rozmiaru_bazy.md i na slajdy 17-18.

Model: PostgreSQL (RDBMS z oferty), tabele i kolumny wg baza/baza_struktura.sql (Osoba 4).
Jednostki dziesiętne: 1 kB = 10^3 B, 1 MB = 10^6 B, 1 GB = 10^9 B, 1 TB = 10^12 B.
Wszystkie liczby oznaczone jako ZAŁOŻENIE są nasze (instrukcja: "własne założenia
odnośnie wielkości pojedynczego zapisu obserwacji"). Zmiana założenia = zmiana tutaj i ponowne uruchomienie.
"""
import math

KB, MB, GB, TB = 1e3, 1e6, 1e9, 1e12

# ---------------------------------------------------------------- stałe PostgreSQL
NAGLOWEK_KROTKI = 24      # nagłówek krotki HeapTupleHeader (23 B) wyrównany do 8 B
WSKAZNIK = 4              # ItemId (wskaźnik linii) na stronie
NARZUT_STRONY = 1.10      # nagłówki stron 8 kB + wolne miejsce po UPDATE/VACUUM (~10%)
INDEKS_KROTKA = 8         # nagłówek IndexTuple
INDEKS_WYPELNIENIE = 0.70 # typowe wypełnienie liści B-drzewa przy losowych wstawieniach
INDEKS_WYPELNIENIE_PK = 0.90  # klucz rosnący (sekwencja) -> strony prawie pełne
NARZUT_TOAST = 1.035      # BYTEA dzielone na kawałki ~2 kB: nagłówki kawałków + indeks TOAST

def wyrownaj(n, do=8):
    return int(math.ceil(n / do) * do)

def wiersz(dane):
    """Średni rozmiar wiersza na dysku (bez TOAST) w bajtach."""
    return (NAGLOWEK_KROTKI + wyrownaj(dane) + WSKAZNIK) * NARZUT_STRONY

def indeks_btree(klucz, pk=False):
    """Średni rozmiar wpisu indeksu B-drzewa w bajtach (z wypełnieniem stron)."""
    wypelnienie = INDEKS_WYPELNIENIE_PK if pk else INDEKS_WYPELNIENIE
    return (INDEKS_KROTKA + wyrownaj(klucz) + WSKAZNIK) / wypelnienie

# ---------------------------------------------------------------- ZAŁOŻENIA ilościowe
N_OBS = 1_000_000          # SWZ 1.3.4 pkt 1: co najmniej 1 mln obserwacji

# opis obserwacji: relacja świadka / ankietera; ~1 strona maszynopisu
OPIS_ZNAKOW = 1500
UTF8 = 1.05                # polskie znaki diakrytyczne zajmują 2 B, reszta 1 B
TSVECTOR_UDZIAL = 0.50     # kolumna tsvector (wyszukiwanie pełnotekstowe) ~ 50% opisu
GIN_UDZIAL = 0.40          # indeks GIN na tsvector ~ 40% opisu

OBSERWATOROW_NA_OBS = 1.3  # wywiad: "dość częsty" przypadek wielu świadków
N_OBSERWATOROW = 900_000   # część świadków zgłasza więcej niż 1 obserwację
OBSERWATOR_FOTO_UDZIAL = 0.30
OBSERWATOR_FOTO = 300 * KB # zdjęcie legitymacyjne / portretowe, JPEG
SZYFROWANIE_PGCRYPTO = 150 # narzut pgp_sym_encrypt na dane osobowe w wierszu (B)

ANALIZ_NA_OBS = 1.2        # część obserwacji jest analizowana ponownie
KOMENTARZ_ANALIZY = 500    # B

N_UZYTKOWNIKOW = 500       # >= 100 jednocześnie pracujących (SWZ), konta z zapasem
N_WNIOSKOW = 2_000

# log aktywności: 100 aktywnych użytkowników x 400 zdarzeń dziennie x 250 dni roboczych
LOG_NA_ROK = 100 * 400 * 250
LOG_RETENCJA_LAT = 5

# multimedia: (typ, % obserwacji z tym typem, plików na taką obserwację, średni rozmiar, uzasadnienie)
MULTIMEDIA = [
    ("zdjęcie",  0.45, 2, 3 * KB * KB, "JPEG ze smartfona 12 Mpx ~ 3 MB; zwykle 1-3 ujęcia"),
    ("rysunek",  0.10, 1, 1 * MB,      "skan rysunku świadka 300 dpi, JPEG/PNG"),
    ("audio",    0.05, 1, 5 * MB,      "relacja ustna ~5 min, MP3 128 kb/s ~ 4,8 MB"),
    ("wideo",    0.10, 1, 100 * MB,    "nagranie ~60 s Full HD, H.264 ~12 Mb/s ~ 90 MB"),
]

# ---------------------------------------------------------------- ZAŁOŻENIA infrastrukturalne
WAL_I_TEMP = 300 * GB      # WAL (max_wal_size + bufor archiwizacji) + pliki tymczasowe raportów
REZERWA_PRZYROSTU = 1.30   # +30%: zapas ponad wymagany 1 mln obserwacji
WOLNE_MIEJSCE = 0.80       # wolumen zapełniony maks. w 80% (VACUUM, reindeksacja, bezpieczeństwo)
RAID10 = 2                 # każdy blok zapisany na 2 dyskach
WEZLY_BAZY = 3             # główny + synchroniczny standby + replika do odczytu: 3 pełne kopie
DYSK_NVME = 7.68 * TB      # typowa pojemność dysku NVMe klasy enterprise
TASMA_LTO9 = 18 * TB       # LTO-9, pojemność natywna (multimedia już skompresowane)
KOPIE_PELNE_NA_DYSKU = 2   # serwer backupu: 2 ostatnie kopie pełne + przyrostowe + archiwum WAL
PRZYROSTOWE_UDZIAL = 0.10  # kopie przyrostowe + WAL z okresu między pełnymi ~ 10% bazy
TASMY_RETENCJA = 12        # 12 miesięcznych kopii pełnych na taśmach
TASMY_LOKALIZACJE = 2      # sejf + druga lokalizacja

# ---------------------------------------------------------------- tabele
lokalizacja_b = 60 * UTF8
opis_b = OPIS_ZNAKOW * UTF8

tabele = []  # (nazwa, wiersze, B/wiersz tabela, B/wiersz indeksy, bajty TOAST/BLOB, opis indeksów)

# obserwacja: id 4, data 4, godzina 8, lokalizacja ~63+1, opis ~1575+4, typ 4, zrodlo 4,
# klauzula 2, kompletna 1, operator 4, data_rejestracji 8, + tsvector
d = 4 + 4 + 8 + (lokalizacja_b + 1) + (opis_b + 4) + 4 + 4 + 2 + 1 + 4 + 8 + (opis_b * TSVECTOR_UDZIAL + 4)
ix = (indeks_btree(4, pk=True) + indeks_btree(4) + indeks_btree(lokalizacja_b + 1)
      + indeks_btree(2 + 4) + 3 * indeks_btree(4) + opis_b * GIN_UDZIAL)
tabele.append(("obserwacja", N_OBS, wiersz(d), ix, 0,
               "PK, data, lokalizacja, klauzula+data, typ, źródło, operator, GIN pełnotekstowy"))

# obserwator: id 4, imie, nazwisko, pseudonim, data_ur 4, adres, telefon, email, opis ~300, wskaźnik TOAST 18
d = 4 + 11 + 13 + 6 + 4 + 61 + 14 + 26 + 300 + 18 + SZYFROWANIE_PGCRYPTO
ix = indeks_btree(4, pk=True) + indeks_btree(24) + indeks_btree(8)
tabele.append(("obserwator", N_OBSERWATOROW, wiersz(d), ix,
               N_OBSERWATOROW * OBSERWATOR_FOTO_UDZIAL * OBSERWATOR_FOTO * NARZUT_TOAST,
               "PK, nazwisko+imię, pseudonim; fotografia w TOAST"))

n = N_OBS * OBSERWATOROW_NA_OBS
tabele.append(("obserwacja_obserwator", n, wiersz(12), indeks_btree(4, pk=True) + indeks_btree(8) + indeks_btree(4), 0,
               "PK, unikalna para, obserwator"))

n_mm = sum(N_OBS * u * k for _, u, k, _, _ in MULTIMEDIA)
mm_bajty = sum(N_OBS * u * k * r for _, u, k, r, _ in MULTIMEDIA)
# id 4, id_obs 4, typ (enum) 4, nazwa_pliku ~30, mime ~12, wskaźnik TOAST 18, rozmiar 8, data 8
tabele.append(("multimedium", n_mm, wiersz(4 + 4 + 4 + 31 + 13 + 18 + 8 + 8),
               indeks_btree(4, pk=True) + indeks_btree(4), mm_bajty * NARZUT_TOAST,
               "PK, obserwacja; dane BYTEA w TOAST (STORAGE EXTERNAL, bez kompresji)"))

n = N_OBS * ANALIZ_NA_OBS
tabele.append(("analiza_obserwacji", n, wiersz(5 * 4 + 8 + KOMENTARZ_ANALIZY + 4),
               indeks_btree(4, pk=True) + 4 * indeks_btree(4), 0,
               "PK, obserwacja, analityk, klasyfikacja, interpretacja"))

n = LOG_NA_ROK * LOG_RETENCJA_LAT
tabele.append(("log_aktywnosci", n, wiersz(8 + 4 + 2 + 8 + 26 + 4 + 121),
               indeks_btree(8, pk=True) + indeks_btree(8) + indeks_btree(12), 0,
               "PK, data, użytkownik+data"))

tabele.append(("uzytkownik, rola, wniosek_o_dostep", N_UZYTKOWNIKOW + N_WNIOSKOW + 4, wiersz(600),
               3 * indeks_btree(8), 0, "PK, login, status+data i inne"))
tabele.append(("słowniki (4 tabele)", 400, wiersz(150), 2 * indeks_btree(24), 0, "PK, unikalna nazwa"))

# ---------------------------------------------------------------- obliczenia
def fmt(b):
    for jedn, w in (("TB", TB), ("GB", GB), ("MB", MB), ("kB", KB)):
        if b >= w:
            return f"{b / w:,.2f} {jedn}".replace(",", " ").replace(".", ",")
    return f"{b:.0f} B"

def liczba(x):
    return f"{x:,.0f}".replace(",", " ")

print("## Tabela 1. Multimedia\n")
print("| Typ | % obserwacji | Plików na obs. | Średni rozmiar | Liczba plików | Razem | Uzasadnienie |")
print("|---|---|---|---|---|---|---|")
for typ, u, k, r, uz in MULTIMEDIA:
    print(f"| {typ} | {u:.0%} | {k} | {fmt(r)} | {liczba(N_OBS * u * k)} | {fmt(N_OBS * u * k * r)} | {uz} |")
print(f"| **razem** | | | | **{liczba(n_mm)}** | **{fmt(mm_bajty)}** | |\n")

print("## Tabela 2. Rozmiar tabel i indeksów (PostgreSQL)\n")
print("| Tabela | Wierszy | B/wiersz | Tabela | Indeksy | TOAST / BLOB | Razem |")
print("|---|---|---|---|---|---|---|")
s_tab = s_ix = s_toast = 0
for nazwa, w, bw, bix, toast, _ in tabele:
    t, i = w * bw, w * bix
    s_tab += t; s_ix += i; s_toast += toast
    print(f"| {nazwa} | {liczba(w)} | {liczba(bw)} | {fmt(t)} | {fmt(i)} | {fmt(toast) if toast else '—'} | {fmt(t + i + toast)} |")
baza = s_tab + s_ix + s_toast
print(f"| **razem** | | | **{fmt(s_tab)}** | **{fmt(s_ix)}** | **{fmt(s_toast)}** | **{fmt(baza)}** |\n")

struktura = s_tab + s_ix + (s_toast - mm_bajty * NARZUT_TOAST)
print("## Tabela 3. Pojedynczy zapis obserwacji (średnio)\n")
print("| Składnik | Średnio na 1 obserwację |")
print("|---|---|")
print(f"| dane tekstowe i strukturalne (wszystkie tabele + indeksy, bez multimediów) | {fmt(struktura / N_OBS)} |")
print(f"| multimedia (z narzutem TOAST) | {fmt(mm_bajty * NARZUT_TOAST / N_OBS)} |")
print(f"| **razem** | **{fmt(baza / N_OBS)}** |")
print(f"\nMultimedia stanowią {mm_bajty * NARZUT_TOAST / baza:.1%} bazy.\n".replace(".", ",", 1))

uzytkowa = (baza + WAL_I_TEMP) * REZERWA_PRZYROSTU / WOLNE_MIEJSCE
surowa = uzytkowa * RAID10
dyskow = math.ceil(surowa / DYSK_NVME)
dyskow += dyskow % 2  # RAID 10: parzysta liczba
backup_dysk = baza * (KOPIE_PELNE_NA_DYSKU + PRZYROSTOWE_UDZIAL) / WOLNE_MIEJSCE
tasm_na_kopie = math.ceil(baza / TASMA_LTO9)
tasm = tasm_na_kopie * TASMY_RETENCJA * TASMY_LOKALIZACJE

print("## Tabela 4. Od rozmiaru bazy do pojemności sprzętu\n")
print("| Krok | Wzór | Wynik |")
print("|---|---|---|")
print(f"| 1. Rozmiar bazy (1 mln obserwacji) | Σ tabel + indeksów + TOAST | {fmt(baza)} |")
print(f"| 2. + WAL i pliki tymczasowe | + {fmt(WAL_I_TEMP)} | {fmt(baza + WAL_I_TEMP)} |")
print(f"| 3. + rezerwa przyrostu | × {str(REZERWA_PRZYROSTU).replace('.', ',')} | {fmt((baza + WAL_I_TEMP) * REZERWA_PRZYROSTU)} |")
print(f"| 4. Pojemność użytkowa na 1 węzeł (zapełnienie ≤ 80%) | ÷ {str(WOLNE_MIEJSCE).replace('.', ',')} | **{fmt(uzytkowa)}** |")
print(f"| 5. Pojemność surowa na 1 węzeł (RAID 10) | × {RAID10} | {fmt(surowa)} → {dyskow} × NVMe {fmt(DYSK_NVME)} = {fmt(dyskow * DYSK_NVME)} |")
print(f"| 6. Wszystkie węzły bazy | × {WEZLY_BAZY} (główny, standby, replika) | {fmt(WEZLY_BAZY * dyskow * DYSK_NVME)} surowo, {fmt(WEZLY_BAZY * dyskow * DYSK_NVME / RAID10)} użytkowo |")
print(f"| 7. Serwer backupu (dysk) | baza × ({KOPIE_PELNE_NA_DYSKU} + 0,1) ÷ 0,8 | {fmt(backup_dysk)} |")
print(f"| 8. Taśmy LTO-9 ({fmt(TASMA_LTO9)}) | ⌈baza ÷ 18 TB⌉ × {TASMY_RETENCJA} mies. × {TASMY_LOKALIZACJE} lokalizacje | {tasm_na_kopie} na kopię, razem {tasm} taśm (+ zapas) |")

print("\n## Tabela 5. Wrażliwość na udział wideo\n")
print("| Wideo w % obserwacji | Baza | Użytkowo na węzeł |")
print("|---|---|---|")
reszta = baza - N_OBS * 0.10 * 100 * MB * NARZUT_TOAST
for u in (0.05, 0.10, 0.20):
    b = reszta + N_OBS * u * 100 * MB * NARZUT_TOAST
    print(f"| {u:.0%} | {fmt(b)} | {fmt((b + WAL_I_TEMP) * REZERWA_PRZYROSTU / WOLNE_MIEJSCE)} |")

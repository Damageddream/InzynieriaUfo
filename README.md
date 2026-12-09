# Projekt IO — System do gromadzenia, rejestracji i analizy obserwacji UFO/UAP

Projekt zespołowy z przedmiotu **Inżynieria oprogramowania** (instrukcja *IO – Instrukcja do Projektu v.6.0*, symbol zadania **`IO60_P`**).
Repozytorium to nasze miejsce pracy. Do oddania na platformę składamy z niego paczkę `.zip` (patrz [Co oddajemy](#co-oddajemy)).

> Wspólne nazwy, role, założenia i konwencje znajdują się w **[docs/ustalenia_wspolne.md](docs/ustalenia_wspolne.md)**. Przeczytaj ten plik przed rozpoczęciem swojej części.

---

## Zespół i podział pracy

| Osoba | Kto | GitHub | Punkty instrukcji | Max pkt |
|---|---|---|---|---|
| 1 | Bartłomiej Białobrzewski — kierownik, oferta, scalenie sprawozdania | @Bsheskee | 2.1 Przygotowanie oferty + strona tytułowa, scalenie `PROJEKT.PDF`, paczka | 21 |
| 2 | Jakub Matelski — analityk wymagań | @JakubMatelski | 2.2 Specyfikacja wymagań | 20 |
| 3 | Marcin Grabowski — UI i procesy | @Damageddream | 2.3 Prototyp UI, 2.4 Algorytm wniosku, 2.6 Hierarchia funkcji, 3.2 Zestawienie formatek | 17 |
| 4 | Michał Wielgus — baza danych | @mw1213111232 | 2.5 Model logiczny, 3.1 ERD (`.mwb`), 4 Skrypt struktury | 23 |
| 5 | Rafał Gołąbek — testy | @rafbar34 | 5.1 Scenariusze testów, 5.2 Dane testowe | 19 |

Punkty karne za formę wynoszą do **−10**. Instrukcja wymaga też, żeby **każdy umiał wyjaśnić każdą część** projektu.

---

## Stan prac

Legenda: ⬜ nie rozpoczęte · 🟡 w toku · 👀 w PR do przeglądu · ✅ zaakceptowane (w `main`)

| Pkt | Część | Osoba | Stan | Czeka na |
|---|---|---|---|---|
| 0 | Wspólne ustalenia (słownik, role, konwencje) | wszyscy (koord. 1) | 👀 | akceptacja zespołu |
| 2.1 | Oferta: realizacja punktów SWZ | 1 | 🟡 | — |
| 2.1 | Oferta: lista wymagań WF/WPF | 1 | 🟡 wersja robocza | ostateczna lista od Osoby 2 |
| 2.1 | Oferta: architektura + sprzęt | 1 | 🟡 decyzje podjęte, pojemność policzona | akceptacja zespołu: NVMe w każdym węźle zamiast 1 macierzy |
| 2.1 | Oferta: RDBMS + szacowanie rozmiaru | 1 | 🟡 obliczenia gotowe (`docs/2.1_szacowanie_rozmiaru_bazy.md`) | potwierdzenie średnich długości kolumn (Osoba 4) |
| 2.2 | Specyfikacja wymagań | 2 | ⬜ | — (może zaczynać od razu) |
| 2.3 | Prototyp formatki | 3 | ⬜ | — |
| 2.4 | Algorytm wniosku o dostęp | 3 | ⬜ | — |
| 2.5 | Model logiczny (encje) | 4 | ⬜ | słownik z pkt 0 |
| 2.6 | Hierarchia funkcji | 3 | ⬜ | lista wymagań (Osoba 2) |
| 3.1 | ERD + `.mwb` | 4 | ⬜ | encje (2.5) |
| 3.2 | Zestawienie formatek | 3 | ⬜ | — |
| 4 | `baza_struktura.sql` | 4 | ⬜ | ERD (3.1) |
| 5.1 | 10 scenariuszy testów | 5 | ⬜ | lista wymagań (Osoba 2) |
| 5.2 | `dane_testowe.sql` + wyniki SELECT | 5 | ⬜ | `baza_struktura.sql` (Osoba 4) |
| — | Strona tytułowa + scalenie `PROJEKT.PDF` | 1 | ⬜ | wszystkie części |

Aktualizuj swój wiersz w każdym PR, który zmienia stan Twojej części.

---

## Struktura repozytorium

```
README.md                       ← ten plik: zespół, stan prac, zasady
docs/
  ustalenia_wspolne.md          ← słownik nazw, role, założenia specyfikacji, konwencje (wszyscy)
  2.1_architektura_i_rdbms.md   ← decyzje i uzasadnienia do oferty (Osoba 1)
prezentacja/
  oferta_IO60_P.pptx            ← prezentacja oferty, wersja robocza (Osoba 1)
```

Planowane katalogi (powstaną w PR poszczególnych osób):

```
sprawozdanie/   ← części sprawozdania (.docx) i finalny PROJEKT.PDF   (wszyscy → Osoba 1)
baza/           ← plik .mwb, ERD .png, baza_struktura.sql              (Osoba 4)
testy/          ← dane_testowe.sql, wyniki SELECT .txt                  (Osoba 5)
```

Instrukcji od prowadzącego **nie wrzucamy** do repozytorium, bo jest ono publiczne. Każdy ma je z platformy.

---

## Co oddajemy

Według instrukcji (rozdział *Produkty projektu*) paczka zawiera **tylko**:

1. `PROJEKT.PDF`: sprawozdanie na szablonie, w kolejności punktów instrukcji, ze slajdami oferty wklejonymi w pkt 2.1,
2. plik `.mwb` z diagramem ERD,
3. `baza_struktura.sql`,
4. `dane_testowe.sql`.

Plik prezentacji jest opcjonalny. Nie dołączamy go, bo slajdy i tak są w PDF, a instrukcja zabrania dołączania zbędnych plików.
Pliki `docs/` i `README.md` to dokumenty robocze zespołu i **nie trafiają** do paczki.

Nazwa paczki (każdy wysyła identyczną zawartość, ale ze swoimi danymi w nazwie):

```
IO60_P_26_27_<Nazwisko>_<Imie>_<nrIndeksu>_v.01.zip
```

---

## Jak pracujemy (git)

- Jesteśmy współpracownikami jednego repozytorium, więc **nie forkujemy**. Klonujemy to repo i pracujemy na branchach.
- Branch na swoją część: `osobaN/<temat>`, np. `osoba4/erd`, `osoba2/specyfikacja`.
- Zmiany trafiają do `main` **tylko przez Pull Request** z akceptacją co najmniej jednej innej osoby.
  Poprawki po uwagach dopisujemy kolejnymi commitami do tego samego brancha. PR aktualizuje się sam.
- Opisy commitów i PR piszemy po polsku, krótko: co i dlaczego.
- Pliki binarne (`.pptx`, `.docx`, `.mwb`) nie scalają się automatycznie. Nad jednym takim plikiem pracuje naraz jedna osoba.

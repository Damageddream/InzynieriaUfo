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
| 0 | Wspólne ustalenia (słownik, role, konwencje) | wszyscy (koord. 1) | ✅ | pozostałe pytania przy odpowiednich decyzjach w ustaleniach |
| 2.1 | Oferta i wymiarowanie sprzętu | 1 | 🟡 | potwierdzenie średnich rozmiarów danych z Osobą 4, pamięci NVMe w węzłach oraz czasów reakcji i naprawy (SLA) |
| 2.2 | Specyfikacja wymagań | 2 | ✅ | 24 WF i 15 WPF na `main`. Doprecyzowania w PR nr 3 |
| 2.3 | Prototyp formatki Operatora | 3 | 👀 | przegląd PR nr 3 |
| 2.4 | Algorytm wniosku o dostęp | 3 | 👀 | przegląd PR nr 3 |
| 2.5 | Model logiczny (encje) | 4 | 🟡 | włączenie modelu z gałęzi Osoby 4 do sprawozdania |
| 2.6 | Hierarchia funkcji | 3 | 👀 | przegląd PR nr 3 |
| 3.1 | ERD i model Workbench | 4 | 🟡 | włączenie modelu i diagramu z gałęzi Osoby 4 |
| 3.2 | Zestawienie formatek | 3 | 👀 | przegląd PR nr 3 |
| 4 | Skrypt struktury bazy | 4 | 🟡 | scalenie skryptu, sprawdzenie nagłówka i opis w sprawozdaniu |
| 5.1 | 10 scenariuszy testowych | 5 | ⬜ | scenariusze według specyfikacji z pkt 2.2 |
| 5.2 | Dane testowe i wyniki SELECT | 5 | ⬜ | uruchomienie skryptów na strukturze z pkt 4 |
| — | Strona tytułowa i eksport do PDF | 1 | 🟡 | dane formalne w prywatnej kopii i wszystkie części merytoryczne |

Aktualizuj swój wiersz w każdym PR, który zmienia stan Twojej części.

---

## Wspólne sprawozdanie i materiały źródłowe

Zespół uzupełnia jeden [dokument Word na szablonie prowadzącego](sprawozdanie/PROJEKT.docx). Kolejne osoby wstawiają treść bezpośrednio pod właściwy nagłówek. Przed edycją pobierz aktualną wersję i uzgodnij z zespołem, kto pracuje nad plikiem.

| Plik | Jak z niego korzystamy |
|---|---|
| [Prezentacja oferty](prezentacja/oferta_IO60_P.pptx) | Źródło 19 slajdów w pkt 2.1. Po edycji slajdu wymień jego obraz także w Wordzie. |
| [Założenia architektury](docs/2.1_architektura_i_rdbms.md), [szacowanie bazy](docs/2.1_szacowanie_rozmiaru_bazy.md) i [skrypt obliczeń](docs/szacowanie_rozmiaru.py) | Uzasadnienie wyborów i obliczenia do oferty. Tabela pojemności w pkt 2.1 pozwala prześledzić wynik. |
| [Makieta i diagramy](docs/projekt-ui-i-procesow.drawio) | Trzy strony diagrams.net odpowiadają rysunkom w pkt 2.3, 2.4 i 2.6. Po zmianie wyeksportuj daną stronę i wymień obraz w Wordzie. Wykaz 12 ekranów edytujemy w tabeli w pkt 3.2. |
| [Ustalenia zespołu](docs/ustalenia_wspolne.md) | Nazwy ról, symbole WF/WPF oraz reguły wspólne dla specyfikacji, interfejsu i bazy. |

Osoba 4 włącza do pkt 2.5 opis encji, do pkt 3.1 diagram ERD, a do rozdziału 4 zestawienie skryptów z opisem. Model Workbench i skrypt struktury trafią do katalogu `baza/`. Osoba 5 uzupełnia pkt 5.1 i 5.2. W pkt 5.2 umieszcza treść skryptów i tekstowe wyniki `SELECT * FROM …` dla zasilonych tabel, a skrypty danych zapisuje w `testy/`.

Instrukcje prowadzącego każdy pobiera z platformy. Numery albumów i pozostałe brakujące dane do wydania zespół uzupełnia w prywatnej kopii.

---

## Co oddajemy

Według instrukcji (rozdział *Produkty projektu*) paczka zawiera **tylko**:

1. `PROJEKT.PDF`: sprawozdanie na szablonie, w kolejności punktów instrukcji, ze slajdami oferty wklejonymi w pkt 2.1,
2. plik `.mwb` z diagramem ERD,
3. `baza_struktura.sql`,
4. `dane_testowe.sql`.

Plik prezentacji jest opcjonalny. Nie dołączamy go, bo slajdy i tak są w PDF, a instrukcja zabrania dołączania zbędnych plików.
W paczce umieszczamy jeden katalog o nazwie archiwum bez rozszerzenia, zawierający produkty z powyższej listy. DOCX, pliki diagrams.net, obrazy robocze i notatki pozostają w repozytorium lub katalogu roboczym.

Każda osoba wysyła identyczną zawartość pod nazwą ze swoimi danymi. Przykład dla pierwszej wersji w roku 2026/2027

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

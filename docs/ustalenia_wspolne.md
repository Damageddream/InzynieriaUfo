# Ustalenia wspólne zespołu

Dokument roboczy, nie trafia do paczki. Wszystko, co tu jest, musi być **identycznie nazwane** w sprawozdaniu, na diagramie ERD i w skryptach SQL. Instrukcja wymaga konsekwentnej terminologii i nazw w języku polskim, także w SQL.

Zmiana czegokolwiek w tym pliku odbywa się przez PR, żeby wszyscy ją zobaczyli.

Status sekcji: **[R]** rozstrzygnięte (obowiązuje) · **[P]** propozycja do akceptacji w PR · **[?]** pytanie otwarte, wskazana osoba decyduje

---

## 1. Role w systemie [R]

Na podstawie wywiadu (pkt 1.4 instrukcji) i konsultacji z prowadzącym:

| Rola | Co może |
|---|---|
| `Administrator Systemu` | **Wyłącznie** zarządzanie użytkownikami: rozpatrywanie wniosków o dostęp, wprowadzanie użytkowników, nadawanie ról i poziomu uprawnień. Przegląd logów aktywności (moduł administracyjny SWZ). |
| `Operator` | Wprowadza i edytuje obserwacje, nadaje obserwacjom klauzulę poufności. **Automatycznie ma uprawnienia Analityka.** |
| `Analityk` | Dostęp do obserwacji z klauzulą ≤ jego poziom uprawnień. **Wykonuje analizy**: przypisuje obserwacji klasyfikację i podaje interpretację. Jedną obserwację może analizować wielu analityków. |
| `Czytelnik` | **Tylko odczyt** danych o obserwacjach oraz zapisów analiz z klauzulą ≤ jego poziom uprawnień. Nie tworzy analiz. *(Rozstrzygnięte na konsultacjach: „zapisu analiz” w wywiadzie oznacza odczyt zapisanych analiz.)* |

Liczba ról może się w przyszłości zmienić (wywiad), więc role są danymi w tabeli `rola`, a nie stałą w kodzie.

## 2. Klauzula poufności i poziom uprawnień [R]

| Wartość | Znaczenie |
|---|---|
| `0` | dane jawne |
| `1` | dane poufne |
| `2` | dane tajne |
| `3` | dane ściśle tajne |

Reguła: użytkownik widzi obserwację, gdy **klauzula obserwacji ≤ poziom uprawnień użytkownika**.
Przykład z wywiadu: poziom 2 daje dostęp do 0, 1 i 2, ale nie do 3.

## 3. Identyfikator użytkownika [R]

Według wywiadu: **2 pierwsze litery imienia + 2 pierwsze litery nazwiska + kolejny 5-cyfrowy numer**, np. `KABA00001`. Identyfikator jest jednocześnie loginem.
Dane użytkownika: imię, nazwisko, telefon, e-mail, opis (tytuły, instytucja, specjalność), data wprowadzenia do systemu.
Uwierzytelnianie dwuskładnikowe: hasło + token sprzętowy, z wymuszaną zmianą hasła co określony czas lub liczbę logowań.

## 4. Nazwy encji / tabel [P] — ostateczny kształt ustala Osoba 4 (Michał)

| Tabela | Co przechowuje |
|---|---|
| `rola` | słownik ról (pkt 1) |
| `uzytkownik` | użytkownicy systemu, identyfikator wg pkt 3, poziom uprawnień 0–3, FK do `rola` |
| `wniosek_o_dostep` | **nowa propozycja**: wnioski z formularza na ekranie logowania (dane jak użytkownika, wnioskowana rola i poziom, wiadomość do administratora, decyzja, uzasadnienie, data) |
| `obserwator` | świadkowie zjawisk; dane często niekompletne (pseudonim/nick, opis z ankiety lub z innego źródła, opcjonalnie dane osobowe, adres, kontakt, fotografia) |
| `obserwacja` | data, godzina, lokalizacja, opis (tekst wolny), typ zjawiska, źródło, klauzula poufności, znacznik kompletności |
| `obserwacja_obserwator` | rozwiązanie N:M (wielu świadków jednego zjawiska, jeden świadek wielu zjawisk) |
| `multimedium` | zdjęcia, nagrania audio i wideo, rysunki **przechowywane w bazie** (BLOB), FK do `obserwacja` |
| `klasyfikacja_slownik` | słownik klasyfikacji (np. nocne światła, kule świetlne, ciemne cygara, błyszczące dyski) |
| `interpretacja_slownik` | słownik interpretacji (np. samolot, balon, bolid, dron, piorun kulisty, UAP) |
| `analiza_obserwacji` | analiza = obserwacja + analityk + klasyfikacja + interpretacja (+ data, komentarz) |
| `log_aktywnosci` | kto, kiedy, co zrobił w systemie |

Zasady nazewnictwa: małe litery, bez polskich znaków w nazwach SQL, słowa rozdzielone `_`, liczba pojedyncza, klucz główny `id_<tabela>` (poza `uzytkownik`, gdzie kluczem może być identyfikator naturalny — decyduje Osoba 4).

## 5. Symbole wymagań [R]

- Funkcjonalne: `WF-01`, `WF-02`, …
- Pozafunkcjonalne: `WPF-01`, `WPF-02`, …
- Testy (Osoba 5): proponuję `T-01` … `T-10` (wzorzec z instrukcji używa np. `KU-001`, format jest dowolny).

---

## 6. Założenia specyfikacji [R] — właściciel: Osoba 2 (Jakub)

Symbole i nazwy wymagań są **zamrożone** i obowiązują jako baza dla oferty (pkt 2.1), specyfikacji wymagań (pkt 2.2), projektu/procesów (pkt 2.3–2.6, 3.2) oraz testów (pkt 5.1–5.2).

### 6.1 Wymagania funkcjonalne

| Symbol | Nazwa | Źródło |
|---|---|---|
| WF-01 | Logowanie do systemu (identyfikator + hasło + token) | wywiad |
| WF-02 | Złożenie wniosku o dostęp do systemu | wywiad |
| WF-03 | Rozpatrzenie wniosku o dostęp (z wysłaniem e-maila) | wywiad |
| WF-04 | Zarządzanie kontami użytkowników | SWZ 6a, wywiad |
| WF-05 | Nadawanie ról i poziomu uprawnień | SWZ 6c, wywiad |
| WF-06 | Zmiana hasła (wymuszana okresowo) | wywiad |
| WF-07 | Rejestracja obserwatora | SWZ 1a, wywiad |
| WF-08 | Przegląd historii zgłoszeń obserwatora | SWZ 1b |
| WF-09 | Rejestracja obserwacji | SWZ 2a, WF SWZ 1–2 |
| WF-10 | Edycja obserwacji | SWZ 2a |
| WF-11 | Dołączanie multimediów do obserwacji | SWZ 2a, 4c, wywiad |
| WF-12 | Powiązanie obserwacji z obserwatorami | wywiad |
| WF-13 | Walidacja danych i oznaczanie niekompletnych zgłoszeń | SWZ 2b |
| WF-14 | Nadawanie klauzuli poufności obserwacji | wywiad |
| WF-15 | Analiza obserwacji (klasyfikacja i interpretacja) | SWZ 3a, wywiad |
| WF-16 | Zarządzanie słownikami klasyfikacji i interpretacji | wywiad |
| WF-17 | Przeglądanie obserwacji i analiz zgodnie z uprawnieniami | wywiad |
| WF-18 | Filtrowanie obserwacji po dowolnym parametrze | SWZ 5b, WF SWZ 3 |
| WF-19 | Wyszukiwanie pełnotekstowe | SWZ 5c |
| WF-20 | Statystyki wystąpień | SWZ 5a |
| WF-21 | Generowanie raportów okresowych i tematycznych (PDF, CSV, XLSX) | SWZ 5d, WF SWZ 4 |
| WF-22 | Rejestrowanie aktywności użytkowników | SWZ 4d, wywiad |
| WF-23 | Przegląd logów aktywności | SWZ 6b |
| WF-24 | Interfejs integracji z systemami analitycznymi i AI | SWZ 1.3.1 pkt 4, WF SWZ 5 |

### 6.2 Wymagania pozafunkcjonalne

| Symbol | Nazwa | Źródło |
|---|---|---|
| WPF-01 | Ergonomia szybkiego wprowadzania danych | SWZ 1.3.4 1a, instr. 2.3 |
| WPF-02 | Czas odpowiedzi ≤ 2 s dla 95% zapytań | SWZ 1.3.4 1b |
| WPF-03 | Obsługa min. 100 jednoczesnych użytkowników | SWZ 1.3.4 1c |
| WPF-04 | Pojemność min. 1 mln obserwacji, multimedia w bazie | SWZ 1.3.4 1d, wywiad |
| WPF-05 | Praca w środowisku izolowanym (bez internetu) | SWZ 1.3.1, wywiad |
| WPF-06 | Uwierzytelnianie dwuskładnikowe i polityka haseł | wywiad |
| WPF-07 | Kontrola dostępu: role + klauzula poufności | SWZ 1.3.4 2c, wywiad |
| WPF-08 | Szyfrowanie danych | SWZ 1.3.4 2b |
| WPF-09 | Logowanie zdarzeń bezpieczeństwa | SWZ 1.3.4 2d |
| WPF-10 | Zgodność z RODO | SWZ 1.3.4 2a |
| WPF-11 | Ochrona przed wyciekiem, w tym przez czynnik ludzki | SWZ 1.3.4 2e, wywiad |
| WPF-12 | Rozszerzalność (role, słowniki, integracja AI) | wywiad, SWZ 1.3.3 5 |
| WPF-13 | Jakość: testy (≥ 70% pokrycia), testy akceptacyjne | SWZ 1.3.4 4 |
| WPF-14 | Dokumentacja wg SWZ 1.3.8 | SWZ 1.3.8 |
| WPF-15 | Gwarancja ≥ 24 mies., SLA, serwis | SWZ 1.3.9 |

### 6.3 Założenia interpretacyjne [R]

| Nr | Decyzja / założenie | Status |
|---|---|---|
| Z-01 | Słowniki klasyfikacji i interpretacji rozszerza **Operator** (w ramach zarządzania danymi); Administrator Systemu zajmuje się wyłącznie użytkownikami. | Rozstrzygnięte (Osoba 2) |
| Z-02 | E-maile do wnioskujących wysyła **wewnętrzny serwer poczty** (sieć bez internetu), więc wnioskujący podaje adres w domenie wewnętrznej. | Ustalenie zespołu |
| Z-03 | Analiza **dziedziczy klauzulę poufności** swojej obserwacji (nie ma osobnej klauzuli). | Do potwierdzenia z Osobą 4 |
| Z-04 | Fotografia obserwatora też jest przechowywana w bazie. | Do potwierdzenia z Osobą 4 |
| Z-05 | **Administrator Systemu** nie ma dostępu do treści obserwacji ani analiz (obsługuje wyłącznie konta, role, poziomy uprawnień i logi). | Rozstrzygnięte (Osoba 2) |

### 6.4 Rozstrzygnięcie pytań otwartych [R]

| Nr | Decyzja | Status |
|---|---|---|
| Q-01 | Rozdzielamy **typ zjawiska** od **klasyfikacji**: *typ zjawiska* (wymagany przy rejestracji obserwacji) to wstępna kategoria podawana przez Operatora na podstawie relacji/źródła (np. *światło, obiekt, dźwięk, ślad*), natomiast *klasyfikacja* (np. *nocne światła, kule świetlne, ciemne cygara, błyszczące dyski*) oraz *interpretacja* (np. *samolot, balon, bolid, dron, piorun kulisty, UAP*) to wynik analizy wykonywanej przez Analityka (lub Operatora z uprawnieniami analityka). Szczegółową strukturę słownika `typ_zjawiska_slownik` / pola w tabeli potwierdza Osoba 4. | Rozstrzygnięte (Osoba 2, uzgodnić z Osobą 4) |
| Q-02 | Operator wybiera źródło ze słownika. Kompletna obserwacja wymaga źródła (SWZ 1.3.3). Przy braku źródła można zachować zgłoszenie ze znacznikiem niekompletności (WF-09, WF-13). | Zgodne z projektem bazy Osoby 4 (`zrodlo_slownik`) |
| Q-03 | Przy rozpatrywaniu wniosku Administrator zatwierdza wnioskowaną rolę i może przyznać inny poziom dostępu z uzasadnieniem (wywiad, WF-03). Zmianę roli istniejącego konta opisuje WF-05. | Ujednolicone w specyfikacji i algorytmie |
---

## 7. Konwencje formalne [R] (z dokumentu *Opracowanie zadań – instrukcja v.6.4*)

### 7.1 Skrypty SQL — obowiązkowy nagłówek

Każdy plik `.sql`, w **pierwszych dwóch liniach**:

```sql
-- baza_struktura.sql, wersja 1.0, 2026-12-10
-- Nazwisko Imię nrIndeksu, ..., 2026/2027, Wydział ..., grupa ..., semestr zimowy
```

Linia 1: nazwa skryptu, wersja, data. Linia 2: autor, nr indeksu, rok akademicki, wydział, grupa, semestr.
Instrukcja projektu wymaga, żeby produkty były **sygnowane danymi wszystkich osób** zespołu, więc w linii 2 wpisujemy wszystkie 5 osób.
Numerów indeksu **nie wpisujemy do repo publicznego**. W repo zostawiamy znaczniki `<nrIndeksu>`, a podmienia je Osoba 1 przy składaniu paczki.

### 7.2 Sprawozdanie

- Obowiązkowo na szablonie *IO – Szablon sprawozdania v.6.0.docx*.
- Pierwsza strona: tytuł „Projekt …” i tabela z danymi wszystkich osób (Załącznik nr 2).
- Rozdziały **w kolejności punktów instrukcji**: 2.1 → 2.2 → 2.3 → 2.4 → 2.5 → 2.6 → 3.1 → 3.2 → 4 → 5.1 → 5.2.
- Bez treści „ponad program”, **bez nieprzeredagowanych tekstów z AI** (instrukcja wprost tego zakazuje). Teksty robocze z tego repo każdy przepisuje do sprawozdania własnymi słowami.
- Wyniki `SELECT` jako tekst wyeksportowany z Result Grid, **nie zrzuty ekranu**.

### 7.3 Paczka

`IO60_P_26_27_<Nazwisko>_<Imie>_<nrIndeksu>_v.01.zip`. Wewnątrz jeden katalog o tej samej nazwie (bez `.zip`), w nim tylko: `PROJEKT.PDF`, `.mwb`, `baza_struktura.sql`, `dane_testowe.sql`.

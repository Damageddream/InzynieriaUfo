# Interfejs użytkownika i procesy

[Fragment sprawozdania w Wordzie](../sprawozdanie/osoba3_interfejs_i_procesy.docx) zawiera punkty 2.3, 2.4, 2.6 i 3.2 instrukcji IO60_P. Osoba 1 może przenieść cztery sekcje pod odpowiednie nagłówki wspólnego szablonu. Symbole WF odsyłają do specyfikacji z punktu 2.2.

| Punkt | Materiał |
|---|---|
| 2.3 | [Makieta rejestracji obserwacji](rysunki/prototyp-operatora.png). Dokument opisuje pola, czynności Operatora i reguły kompletności. |
| 2.4 | [Schemat obsługi wniosku o dostęp](rysunki/wniosek-o-dostep.png) oraz opis słowny w dokumencie. |
| 2.6 | [Hierarchia funkcji](rysunki/hierarchia-funkcji.png) z przypisaniem WF-01 do WF-24. |
| 3.2 | Tabela 12 ekranów aplikacji WWW. WF-22 oznacza automatyczny zapis do dziennika, a WF-24 opisuje interfejs API w sieci lokalnej. |

Wszystkie rysunki można edytować w [jednym pliku diagrams.net](projekt-ui-i-procesow.drawio). Po zmianie rysunku należy wyeksportować odpowiednią stronę do PNG i zaktualizować obraz w Wordzie.

## Uzgodnienia dla zespołu

- **WF-09 i WF-13.** Źródło i typ zjawiska wybiera się ze słowników. Źródło jest obowiązkowe dla kompletnej obserwacji. Brak źródła pozwala zachować jedynie zgłoszenie niekompletne. Tak ujęto pole w części osoby 3 zgodnie z pkt 1.3.3 instrukcji i regułą kompletności w bazie. Specyfikacja osoby 2 nazywa źródło opcjonalnym w danych wejściowych WF-09. [Reguła w SQL](https://github.com/Damageddream/InzynieriaUfo/blob/41412fa35674a3570a2fae40178cc162ea3efc00/baza/baza_struktura.sql#L353-L363)
- **WF-03 i WF-05.** W procesie przyznania dostępu Administrator Systemu zatwierdza wnioskowaną rolę i może przyznać inny poziom, zgodnie z wywiadem. Późniejszą zmianę roli istniejącego użytkownika obsługuje ekran zarządzania kontami (WF-05). Do ujednolicenia przez zespół pozostaje szersze sformułowanie „zmiana roli/poziomu” w danych wejściowych WF-03. [Specyfikacja osoby 2](https://github.com/Damageddream/InzynieriaUfo/blob/5d35f5044a870c514b7e79e642d21918df54ee4e/sprawozdanie/sprawozdanie_specyfikacja_wymagan_osoba2.docx)
- **Role i powiadomienia.** Czytelnik odczytuje obserwacje i zapisane analizy w granicach swojego poziomu. Analizy tworzą Analityk i Operator. Słownikami klasyfikacji i interpretacji zarządza Operator, a logi przegląda Administrator Systemu. Powiadomienia o wnioskach przechodzą przez wewnętrzny serwer poczty. [Ustalenia zespołu](https://github.com/Damageddream/InzynieriaUfo/blob/5d35f5044a870c514b7e79e642d21918df54ee4e/docs/ustalenia_wspolne.md)

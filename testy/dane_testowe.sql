-- dane_testowe.sql, wersja 1.1, 2026-12-12
-- Białobrzewski Bartłomiej (nr indeksu), Matelski Jakub (nr indeksu), Grabowski Marcin (nr indeksu), Wielgus Michał (nr indeksu), Gołąbek Rafał (nr indeksu), rok akademicki 2026/2027, wydział: ..., grupa: ..., semestr zimowy

SET NAMES utf8mb4;
USE ufo_uap;

INSERT INTO rola VALUES
(1,'Administrator Systemu','Zarządzanie użytkownikami i przegląd logów'),
(2,'Operator','Rejestracja obserwacji i nadawanie klauzul'),
(3,'Analityk','Analiza obserwacji'),
(4,'Czytelnik','Odczyt obserwacji i analiz');

INSERT INTO uzytkownik VALUES
-- T-03, T-04
(1,'ADNO00001','Adam','Nowak','100000001','adam.nowak@ufo.local','inż., dział IT','2026-11-02 08:00:00',3,1,1),
-- T-01, T-05, T-06, T-07
(2,'EWKO00002','Ewa','Kowalska','100000002','ewa.kowalska@ufo.local','mgr, rejestracja zgłoszeń','2026-11-02 08:15:00',2,1,2),
(3,'PIZI00003','Piotr','Zielinski','100000003','piotr.zielinski@ufo.local','dr, meteorologia','2026-11-02 08:30:00',3,1,3),
-- T-04, T-08, T-10
(4,'ANWI00004','Anna','Wisniewska','100000004','anna.wisniewska@ufo.local','mgr, lotnictwo','2026-11-02 08:45:00',2,1,3),
-- T-09, T-10
(5,'JALE00005','Jan','Lewandowski','100000005','jan.lewandowski@ufo.local','pracownik archiwum','2026-11-03 09:00:00',0,1,4);

INSERT INTO wniosek_o_dostep VALUES
(1,'Jan','Lewandowski','100000005','jan.lewandowski@ufo.local','pracownik archiwum',4,1,'Dostęp do archiwum','2026-11-02 12:00:00','zaakceptowany','Przyznano poziom 0 zgodnie z decyzją','2026-11-03 09:00:00',1,0,5),
-- T-03
(2,'Tomasz','Mazur','100000006','tomasz.mazur@ufo.local',NULL,3,2,NULL,'2026-11-04 10:00:00','odrzucony','Brak zaakceptowanego wniosku','2026-11-04 14:00:00',1,NULL,NULL),
(3,'Maria','Wojcik','100000007','maria.wojcik@ufo.local','stażystka',4,0,'Proszę o konto','2026-11-05 11:00:00','oczekujacy',NULL,NULL,NULL,NULL,NULL),
-- T-02
(4,'Olga','Kaczmarek','100000008','olga.kaczmarek@ufo.local','analityk danych',4,1,'Proszę o dostęp do odczytu','2026-12-03 10:00:00','oczekujacy',NULL,NULL,NULL,NULL,NULL);

INSERT INTO obserwator VALUES
(1,'Karol','Maj',NULL,'1985-04-12','Łódź, ul. Przykładowa 1','200000001','karol.maj@ufo.local',NULL,NULL),
(2,NULL,NULL,'Latarnia',NULL,NULL,NULL,NULL,'Świadek przedstawił się pseudonimem',NULL),
(3,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Kobieta, lat około 28, szatynka średniego wzrostu',NULL);

INSERT INTO typ_zjawiska_slownik VALUES
(1,'światło','Punkt lub poświata'),(2,'obiekt','Widoczny kształt'),(3,'dźwięk','Zjawisko akustyczne');

INSERT INTO zrodlo_slownik VALUES
(1,'relacja ustna',NULL),(2,'fotografia',NULL),(3,'media społecznościowe',NULL);

INSERT INTO obserwacja VALUES
(1,'2026-11-10','21:15:00','Łódź, park na Zdrowiu','Trzy białe światła przesuwały się nad linią drzew.',1,1,0,1,2,'2026-11-11 08:00:00'),
-- T-07, T-08, T-10
(2,'2026-11-14','17:40:00','Zgierz, okolice dworca','Błyszczący dysk zawisł na około minutę.',2,2,1,1,2,'2026-11-15 09:00:00'),
(3,'2026-11-20','02:05:00','Parzęczew, pole za urzędem','Ciemny podłużny obiekt poruszał się bez dźwięku.',2,1,2,1,2,'2026-11-20 10:00:00'),
(4,'2026-11-25','23:30:00','Łask, teren poligonu','Jasna kula wykonała nagły zwrot.',1,1,3,1,2,'2026-11-26 07:30:00'),
-- T-06
(5,'2026-12-01',NULL,'Pabianice, osiedle','Słychać było niski, pulsujący dźwięk.',3,NULL,0,0,2,'2026-12-02 12:00:00'),
-- T-05
(6,'2026-12-05','20:30:00','Łódź, Stawy Jana','Dwa pomarańczowe światła nad wodą',1,1,1,1,2,'2026-12-06 09:00:00');

INSERT INTO obserwacja_obserwator VALUES
(1,1,1),(2,1,2),(3,2,3),(4,3,1),(5,4,2),(6,5,3),(7,6,1);

INSERT INTO multimedium VALUES
(1,1,'zdjecie','park_zdjecie.jpg','image/jpeg',X'FFD8FFE000104A464946',DEFAULT,'2026-11-11 08:05:00'),
(2,3,'audio','relacja_swiadka.mp3','audio/mpeg',X'49443304000000000000',DEFAULT,'2026-11-20 10:05:00'),
-- T-07
(3,2,'zdjecie','dysk.jpg','image/jpeg',X'FFD8FFE000104A46494600010100000100010000',DEFAULT,'2026-11-15 09:10:00');

INSERT INTO klasyfikacja_slownik VALUES
(1,'nocne światła',NULL),(2,'kule świetlne',NULL),(3,'ciemne cygara',NULL),(4,'błyszczące dyski',NULL);

INSERT INTO interpretacja_slownik VALUES
(1,'samolot',NULL),(2,'balon',NULL),(3,'bolid',NULL),(4,'dron',NULL),(5,'piorun kulisty',NULL),(6,'UAP',NULL);

INSERT INTO analiza_obserwacji VALUES
(1,1,4,1,4,'2026-11-12 10:00:00','Układ świateł typowy dla dronów'),
(2,1,3,1,1,'2026-11-13 11:00:00','Możliwy przelot samolotów'),
-- T-08
(3,2,3,4,2,'2026-11-16 12:00:00','Odbicie światła od balonu'),
(4,2,4,4,4,'2026-11-18 10:00:00','Ruch typowy dla drona'),
(5,4,3,2,6,'2026-11-27 13:00:00','Brak wyjaśnienia');

INSERT INTO log_aktywnosci VALUES
(1,1,'ADNO00001','2026-11-03 09:00:00','rozpatrzenie wniosku','powodzenie','Wniosek 1 zaakceptowany'),
-- T-03
(2,1,'ADNO00001','2026-11-04 14:00:00','rozpatrzenie wniosku','powodzenie','Wniosek 2 odrzucony: Brak zaakceptowanego wniosku'),
-- T-01
(3,2,'EWKO00002','2026-11-11 07:55:00','logowanie','niepowodzenie','Błędny kod z tokena'),
(4,2,'EWKO00002','2026-11-11 07:56:00','logowanie','powodzenie',NULL),
(5,2,'EWKO00002','2026-11-11 08:00:00','rejestracja obserwacji','powodzenie','Obserwacja 1'),
(6,4,'ANWI00004','2026-11-12 10:00:00','analiza obserwacji','powodzenie','Obserwacja 1'),
(7,3,'PIZI00003','2026-11-13 11:00:00','analiza obserwacji','powodzenie','Obserwacja 1'),
(8,NULL,'XXXX99999','2026-11-14 03:12:00','logowanie','niepowodzenie','Nieznany identyfikator'),
(9,2,'EWKO00002','2026-11-15 09:00:00','rejestracja obserwacji','powodzenie','Obserwacja 2'),
-- T-07
(10,2,'EWKO00002','2026-11-15 09:10:00','dołączenie multimedium','powodzenie','Multimedium 3 do obserwacji 2'),
(11,3,'PIZI00003','2026-11-16 12:00:00','analiza obserwacji','powodzenie','Obserwacja 2'),
-- T-04
(12,1,'ADNO00001','2026-11-17 09:00:00','zmiana poziomu uprawnień','powodzenie','ANWI00004: poziom 1 -> 2'),
-- T-08
(13,4,'ANWI00004','2026-11-18 10:00:00','analiza obserwacji','powodzenie','Obserwacja 2'),
(14,3,'PIZI00003','2026-11-27 13:00:00','analiza obserwacji','powodzenie','Obserwacja 4'),
-- T-02
(15,NULL,'olga.kaczmarek@ufo.local','2026-12-03 10:00:00','złożenie wniosku','powodzenie','Wniosek 4'),
-- T-05
(16,2,'EWKO00002','2026-12-06 09:00:00','rejestracja obserwacji','powodzenie','Obserwacja 6'),
-- T-09
(17,5,'JALE00005','2026-12-07 10:00:00','odczyt obserwacji','niepowodzenie','Obserwacja 2: klauzula 1 wyższa niż poziom 0');

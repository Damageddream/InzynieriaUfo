-- MySQL Workbench Forward Engineering
-- baza_struktura.sql, wersja 1.0, 2026-12-10
-- Białobrzewski Bartłomiej (nr indeksu), Matelski Jakub (nr indeksu), Grabowski Marcin (nr indeksu), Wielgus Michał (nr indeksu), Gołąbek Rafał (nr indeksu), rok akademicki 2026/2027, wydział: ..., grupa: ..., semestr zimowy

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema ufo_uap
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema ufo_uap
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `ufo_uap` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_polish_ci ;
USE `ufo_uap` ;

-- -----------------------------------------------------
-- Table `ufo_uap`.`rola`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`rola` (
  `id_rola` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nazwa` VARCHAR(50) NOT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id_rola`),
  UNIQUE INDEX `uq_rola_nazwa` (`nazwa` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`uzytkownik`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`uzytkownik` (
  `id_uzytkownik` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `login` CHAR(9) NOT NULL,
  `imie` VARCHAR(50) NOT NULL,
  `nazwisko` VARCHAR(100) NOT NULL,
  `telefon` VARCHAR(32) NOT NULL,
  `email` VARCHAR(254) NOT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  `data_wprowadzenia` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `poziom_uprawnien` TINYINT UNSIGNED NOT NULL,
  `aktywny` TINYINT UNSIGNED NOT NULL DEFAULT 1,
  `id_rola` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id_uzytkownik`),
  UNIQUE INDEX `uq_uzytkownik_login` (`login` ASC) VISIBLE,
  INDEX `idx_uzytkownik_rola` (`id_rola` ASC) VISIBLE,
  CONSTRAINT `fk_uzytkownik_rola`
    FOREIGN KEY (`id_rola`)
    REFERENCES `ufo_uap`.`rola` (`id_rola`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`wniosek_o_dostep`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`wniosek_o_dostep` (
  `id_wniosek_o_dostep` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `imie` VARCHAR(50) NOT NULL,
  `nazwisko` VARCHAR(100) NOT NULL,
  `telefon` VARCHAR(32) NOT NULL,
  `email` VARCHAR(254) NOT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  `id_roli_wnioskowanej` INT UNSIGNED NOT NULL,
  `poziom_wnioskowany` TINYINT UNSIGNED NOT NULL,
  `wiadomosc` TEXT NULL DEFAULT NULL,
  `data_zlozenia` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status` ENUM('oczekujacy', 'zaakceptowany', 'odrzucony') NOT NULL DEFAULT 'oczekujacy',
  `uzasadnienie` TEXT NULL DEFAULT NULL,
  `data_rozpatrzenia` DATETIME NULL DEFAULT NULL,
  `id_administrator` INT UNSIGNED NULL DEFAULT NULL,
  `poziom_przyznany` TINYINT UNSIGNED NULL DEFAULT NULL,
  `id_uzytkownik` INT UNSIGNED NULL DEFAULT NULL,
  PRIMARY KEY (`id_wniosek_o_dostep`),
  UNIQUE INDEX `uq_wniosek_uzytkownik` (`id_uzytkownik` ASC) VISIBLE,
  INDEX `idx_wniosek_status_data` (`status` ASC, `data_zlozenia` ASC) VISIBLE,
  INDEX `idx_wniosek_rola` (`id_roli_wnioskowanej` ASC) VISIBLE,
  INDEX `idx_wniosek_administrator` (`id_administrator` ASC) VISIBLE,
  CONSTRAINT `fk_wniosek_rola`
    FOREIGN KEY (`id_roli_wnioskowanej`)
    REFERENCES `ufo_uap`.`rola` (`id_rola`),
  CONSTRAINT `fk_wniosek_administrator`
    FOREIGN KEY (`id_administrator`)
    REFERENCES `ufo_uap`.`uzytkownik` (`id_uzytkownik`),
  CONSTRAINT `fk_wniosek_uzytkownik`
    FOREIGN KEY (`id_uzytkownik`)
    REFERENCES `ufo_uap`.`uzytkownik` (`id_uzytkownik`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`obserwator`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`obserwator` (
  `id_obserwator` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `imie` VARCHAR(50) NULL DEFAULT NULL,
  `nazwisko` VARCHAR(100) NULL DEFAULT NULL,
  `pseudonim` VARCHAR(100) NULL DEFAULT NULL,
  `data_urodzenia` DATE NULL DEFAULT NULL,
  `adres` VARCHAR(255) NULL DEFAULT NULL,
  `telefon` VARCHAR(32) NULL DEFAULT NULL,
  `email` VARCHAR(254) NULL DEFAULT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  `fotografia` LONGBLOB NULL DEFAULT NULL,
  PRIMARY KEY (`id_obserwator`),
  INDEX `idx_obserwator_nazwisko` (`nazwisko` ASC, `imie` ASC) VISIBLE,
  INDEX `idx_obserwator_pseudonim` (`pseudonim` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`typ_zjawiska_slownik`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`typ_zjawiska_slownik` (
  `id_typ_zjawiska_slownik` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nazwa` VARCHAR(100) NOT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id_typ_zjawiska_slownik`),
  UNIQUE INDEX `uq_typ_zjawiska_nazwa` (`nazwa` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`zrodlo_slownik`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`zrodlo_slownik` (
  `id_zrodlo_slownik` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nazwa` VARCHAR(100) NOT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id_zrodlo_slownik`),
  UNIQUE INDEX `uq_zrodlo_nazwa` (`nazwa` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`obserwacja`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`obserwacja` (
  `id_obserwacja` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `data_obserwacji` DATE NULL DEFAULT NULL,
  `godzina_obserwacji` TIME NULL DEFAULT NULL,
  `lokalizacja` VARCHAR(255) NULL DEFAULT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  `id_typ_zjawiska_slownik` INT UNSIGNED NULL DEFAULT NULL,
  `id_zrodlo_slownik` INT UNSIGNED NULL DEFAULT NULL,
  `klauzula_poufnosci` TINYINT UNSIGNED NOT NULL,
  `kompletna` TINYINT UNSIGNED NOT NULL DEFAULT 0,
  `id_operator` INT UNSIGNED NOT NULL,
  `data_rejestracji` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_obserwacja`),
  INDEX `idx_obserwacja_data` (`data_obserwacji` ASC) VISIBLE,
  INDEX `idx_obserwacja_lokalizacja` (`lokalizacja` ASC) VISIBLE,
  INDEX `idx_obserwacja_klauzula_data` (`klauzula_poufnosci` ASC, `data_obserwacji` ASC) VISIBLE,
  INDEX `idx_obserwacja_typ` (`id_typ_zjawiska_slownik` ASC) VISIBLE,
  INDEX `idx_obserwacja_zrodlo` (`id_zrodlo_slownik` ASC) VISIBLE,
  INDEX `idx_obserwacja_operator` (`id_operator` ASC) VISIBLE,
  FULLTEXT INDEX `ftx_obserwacja_opis` (`opis`) VISIBLE,
  CONSTRAINT `fk_obserwacja_typ`
    FOREIGN KEY (`id_typ_zjawiska_slownik`)
    REFERENCES `ufo_uap`.`typ_zjawiska_slownik` (`id_typ_zjawiska_slownik`),
  CONSTRAINT `fk_obserwacja_zrodlo`
    FOREIGN KEY (`id_zrodlo_slownik`)
    REFERENCES `ufo_uap`.`zrodlo_slownik` (`id_zrodlo_slownik`),
  CONSTRAINT `fk_obserwacja_operator`
    FOREIGN KEY (`id_operator`)
    REFERENCES `ufo_uap`.`uzytkownik` (`id_uzytkownik`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`obserwacja_obserwator`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`obserwacja_obserwator` (
  `id_obserwacja_obserwator` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_obserwacja` INT UNSIGNED NOT NULL,
  `id_obserwator` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`id_obserwacja_obserwator`),
  UNIQUE INDEX `uq_obserwacja_obserwator_para` (`id_obserwacja` ASC, `id_obserwator` ASC) VISIBLE,
  INDEX `idx_oo_obserwator` (`id_obserwator` ASC) VISIBLE,
  CONSTRAINT `fk_oo_obserwacja`
    FOREIGN KEY (`id_obserwacja`)
    REFERENCES `ufo_uap`.`obserwacja` (`id_obserwacja`),
  CONSTRAINT `fk_oo_obserwator`
    FOREIGN KEY (`id_obserwator`)
    REFERENCES `ufo_uap`.`obserwator` (`id_obserwator`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`multimedium`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`multimedium` (
  `id_multimedium` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_obserwacja` INT UNSIGNED NOT NULL,
  `typ` ENUM('zdjecie', 'audio', 'wideo', 'rysunek') NOT NULL,
  `nazwa_pliku` VARCHAR(255) NOT NULL,
  `format_mime` VARCHAR(127) NOT NULL,
  `dane` LONGBLOB NOT NULL,
  `rozmiar_bajtow` BIGINT GENERATED ALWAYS AS (OCTET_LENGTH(dane)) VIRTUAL,
  `data_dodania` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id_multimedium`),
  INDEX `idx_multimedium_obserwacja` (`id_obserwacja` ASC) VISIBLE,
  CONSTRAINT `fk_multimedium_obserwacja`
    FOREIGN KEY (`id_obserwacja`)
    REFERENCES `ufo_uap`.`obserwacja` (`id_obserwacja`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`klasyfikacja_slownik`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`klasyfikacja_slownik` (
  `id_klasyfikacja_slownik` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nazwa` VARCHAR(100) NOT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id_klasyfikacja_slownik`),
  UNIQUE INDEX `uq_klasyfikacja_nazwa` (`nazwa` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`interpretacja_slownik`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`interpretacja_slownik` (
  `id_interpretacja_slownik` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `nazwa` VARCHAR(100) NOT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id_interpretacja_slownik`),
  UNIQUE INDEX `uq_interpretacja_nazwa` (`nazwa` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`analiza_obserwacji`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`analiza_obserwacji` (
  `id_analiza_obserwacji` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_obserwacja` INT UNSIGNED NOT NULL,
  `id_analityk` INT UNSIGNED NOT NULL,
  `id_klasyfikacja_slownik` INT UNSIGNED NOT NULL,
  `id_interpretacja_slownik` INT UNSIGNED NOT NULL,
  `data_analizy` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `komentarz` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id_analiza_obserwacji`),
  INDEX `idx_analiza_obserwacja` (`id_obserwacja` ASC) VISIBLE,
  INDEX `idx_analiza_analityk` (`id_analityk` ASC) VISIBLE,
  INDEX `idx_analiza_klasyfikacja` (`id_klasyfikacja_slownik` ASC) VISIBLE,
  INDEX `idx_analiza_interpretacja` (`id_interpretacja_slownik` ASC) VISIBLE,
  CONSTRAINT `fk_analiza_obserwacja`
    FOREIGN KEY (`id_obserwacja`)
    REFERENCES `ufo_uap`.`obserwacja` (`id_obserwacja`),
  CONSTRAINT `fk_analiza_analityk`
    FOREIGN KEY (`id_analityk`)
    REFERENCES `ufo_uap`.`uzytkownik` (`id_uzytkownik`),
  CONSTRAINT `fk_analiza_klasyfikacja`
    FOREIGN KEY (`id_klasyfikacja_slownik`)
    REFERENCES `ufo_uap`.`klasyfikacja_slownik` (`id_klasyfikacja_slownik`),
  CONSTRAINT `fk_analiza_interpretacja`
    FOREIGN KEY (`id_interpretacja_slownik`)
    REFERENCES `ufo_uap`.`interpretacja_slownik` (`id_interpretacja_slownik`))
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ufo_uap`.`log_aktywnosci`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `ufo_uap`.`log_aktywnosci` (
  `id_log_aktywnosci` BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
  `id_uzytkownik` INT UNSIGNED NULL DEFAULT NULL,
  `login_proby` VARCHAR(254) NULL DEFAULT NULL,
  `data_zdarzenia` DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `operacja` VARCHAR(100) NOT NULL,
  `wynik` ENUM('powodzenie', 'niepowodzenie') NOT NULL,
  `opis` TEXT NULL DEFAULT NULL,
  PRIMARY KEY (`id_log_aktywnosci`),
  INDEX `idx_log_data` (`data_zdarzenia` ASC) VISIBLE,
  INDEX `idx_log_uzytkownik_data` (`id_uzytkownik` ASC, `data_zdarzenia` ASC) VISIBLE,
  CONSTRAINT `fk_log_uzytkownik`
    FOREIGN KEY (`id_uzytkownik`)
    REFERENCES `ufo_uap`.`uzytkownik` (`id_uzytkownik`))
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
-- begin attached script 'script'
-- Ograniczenia CHECK - tabela uzytkownik

ALTER TABLE ufo_uap.uzytkownik

ADD CONSTRAINT chk_uzytkownik_login
CHECK (CHAR_LENGTH(login) = 9),

ADD CONSTRAINT chk_uzytkownik_poziom
CHECK (poziom_uprawnien BETWEEN 0 AND 3),

ADD CONSTRAINT chk_uzytkownik_aktywny
CHECK (aktywny IN (0, 1));


-- Ograniczenia CHECK - tabela wniosek_o_dostep

ALTER TABLE ufo_uap.wniosek_o_dostep

ADD CONSTRAINT chk_wniosek_poziom
CHECK (poziom_wnioskowany BETWEEN 0 AND 3),

ADD CONSTRAINT chk_wniosek_poziom_przyznany
CHECK (poziom_przyznany BETWEEN 0 AND 3),

ADD CONSTRAINT chk_wniosek_decyzja
CHECK (
    (status = 'oczekujacy'
        AND data_rozpatrzenia IS NULL
        AND id_administrator IS NULL
        AND poziom_przyznany IS NULL
        AND id_uzytkownik IS NULL)
    OR
    (status = 'zaakceptowany'
        AND data_rozpatrzenia IS NOT NULL
        AND id_administrator IS NOT NULL
        AND poziom_przyznany IS NOT NULL
        AND id_uzytkownik IS NOT NULL
        AND uzasadnienie IS NOT NULL)
    OR
    (status = 'odrzucony'
        AND data_rozpatrzenia IS NOT NULL
        AND id_administrator IS NOT NULL
        AND uzasadnienie IS NOT NULL
        AND poziom_przyznany IS NULL
        AND id_uzytkownik IS NULL)
),

ADD CONSTRAINT chk_wniosek_data
CHECK (data_rozpatrzenia >= data_zlozenia);


-- Ograniczenia CHECK - tabela obserwacja

ALTER TABLE ufo_uap.obserwacja

ADD CONSTRAINT chk_obserwacja_klauzula
CHECK (klauzula_poufnosci BETWEEN 0 AND 3),

ADD CONSTRAINT chk_obserwacja_kompletna
CHECK (kompletna IN (0, 1)),

ADD CONSTRAINT chk_obserwacja_godzina
CHECK (
    godzina_obserwacji BETWEEN '00:00:00' AND '23:59:59'
),

ADD CONSTRAINT chk_obserwacja_wymagane_dane
CHECK (
    kompletna = 0 OR (
        data_obserwacji IS NOT NULL
        AND godzina_obserwacji IS NOT NULL
        AND lokalizacja IS NOT NULL
        AND CHAR_LENGTH(TRIM(lokalizacja)) > 0
        AND opis IS NOT NULL
        AND CHAR_LENGTH(TRIM(opis)) > 0
        AND id_typ_zjawiska_slownik IS NOT NULL
        AND id_zrodlo_slownik IS NOT NULL
    )
);
-- end attached script 'script'

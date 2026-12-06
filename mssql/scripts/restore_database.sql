/*
    Stellt die Vollsicherung einer SQL-Server-Datenbank wieder her.
    Das Beispiel verwendet die erste Sicherungsdatei aus backup_database.sql
    und legt Daten- und Protokolldatei in getrennten Verzeichnissen ab.

    Vor der Ausführung den Zieldatenbanknamen sowie die Pfade anpassen.
    Das SQL-Server-Dienstkonto benötigt Lesezugriff auf die Sicherungsdatei
    und Schreibzugriff auf die vorhandenen Zielverzeichnisse.

    Die Abfrage unten separat ausführen und die Werte aus LogicalName in
    die MOVE-Klauseln übernehmen. Für jede weitere Datei der Sicherung
    eine MOVE-Klausel mit eigenem Zielpfad ergänzen. FILE = 1 wählt den
    ersten Sicherungssatz. RECOVERY schließt die Wiederherstellung ab
    und öffnet die Datenbank zur Nutzung.
*/

USE master;
GO

/*
RESTORE FILELISTONLY
FROM DISK = N'C:\SQLBackup\BeispielDB_full.bak'
WITH FILE = 1;
*/

RESTORE DATABASE [BeispielDB]
FROM DISK = N'C:\SQLBackup\BeispielDB_full.bak'
WITH
    FILE = 1,
    MOVE N'BeispielDB'     TO N'C:\SQLData\BeispielDB.mdf',
    MOVE N'BeispielDB_log' TO N'C:\SQLLog\BeispielDB_log.ldf',
    RECOVERY,
    STATS = 5;
GO

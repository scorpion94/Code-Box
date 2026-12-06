/*
    Erstellt für zwei SQL-Server-Datenbanken je eine komprimierte
    COPY_ONLY-Vollsicherung mit Prüfsummen. Die reguläre Basis für
    differenzielle Sicherungen bleibt dabei erhalten.

    Vor der Ausführung die Beispieldatenbanken und die beiden Dateipfade
    anpassen. Der Zielordner muss bereits existieren und für das
    SQL-Server-Dienstkonto beschreibbar sein.

    FORMAT und INIT überschreiben vorhandene Sicherungen in den
    angegebenen Dateien. Zum Aufbewahren älterer Sicherungen für jeden
    Lauf neue Dateinamen wählen.
*/

BACKUP DATABASE [BeispielDB]
TO DISK = N'C:\SQLBackup\BeispielDB_full.bak'
WITH
    COPY_ONLY,
    FORMAT,
    INIT,
    COMPRESSION,
    CHECKSUM,
    STATS = 10;
GO

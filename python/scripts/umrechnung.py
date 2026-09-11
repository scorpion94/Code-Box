#!/usr/bin/env python3

import sys


# Jede Einheit enthält ihren Wert in KB.
# Weitere Einheiten können hier ergänzt werden.
einheiten = {
  "KB": 1,
  "MB": 1024,
  "GB": 1024 * 1024,
  "TB": 1024 * 1024 * 1024
}


# Das Skript erwartet genau zwei Angaben:
# 1. Zieleinheit, zum Beispiel MB
# 2. Datenmenge, zum Beispiel 5GB
if len(sys.argv) != 3:
  print("Aufruf: umrechnung.py <Zieleinheit> <Datenmenge>")
  print("Beispiel: umrechnung.py MB 5GB")
  sys.exit(1)


ziel_einheit = sys.argv[1].upper()
eingabe = sys.argv[2].upper()

# Die letzten zwei Zeichen sind die Einheit.
# Alles davor ist die Zahl.
quell_einheit = eingabe[-2:]

try:
  menge = float(eingabe[:-2].replace(",", "."))
except ValueError:
  print("Fehler: Die Datenmenge ist ungültig. Beispiel: 5GB")
  sys.exit(1)


if ziel_einheit not in einheiten:
  print("Fehler: Unbekannte Zieleinheit.")
  print("Erlaubt sind: KB, MB, GB und TB")
  sys.exit(1)

if quell_einheit not in einheiten:
  print("Fehler: Unbekannte Einheit der Datenmenge.")
  print("Erlaubt sind: KB, MB, GB und TB")
  sys.exit(1)

if menge < 0:
  print("Fehler: Die Datenmenge darf nicht negativ sein.")
  sys.exit(1)


# Zuerst wird die Eingabe in KB umgerechnet.
menge_in_kb = menge * einheiten[quell_einheit]

# Danach wird der KB-Wert in die gewünschte Einheit umgerechnet.
ergebnis = menge_in_kb / einheiten[ziel_einheit]

# Bei ganzen Zahlen wird zum Beispiel "5120" statt "5120.0" ausgegeben.
if ergebnis.is_integer():
  ergebnis = int(ergebnis)

print(ergebnis, ziel_einheit)

---
type: reference
title: "Second Brain — User-Anleitung (Alltag)"
updated: 2026-07-07
tags:
  - reference
  - second-brain
  - anleitung
  - workflow
status: draft
related:
  - "[[Second Brain — Setup-Anleitung]]"
  - "[[Tagesstart-Routine]]"
---

# 🧠 Second Brain — So arbeitest du im Alltag damit

Kurzanleitung für die tägliche Nutzung. Kernidee: **Gedanken rein, Struktur raus** — das Second Brain merkt sich Kontext über Sessions hinweg.

## 1. Tag starten: „Was steht heute an?"
Claude geht die **Tagesstart-Routine** durch:
- Termine/Kalender sichten (fixe Blöcke),
- geplante Arbeitszeit,
- Nachrichten (Mail/Teams/…),
- offene/heute fällige Aufgaben,
- ein **„Wo war ich?"-Briefing** aus den letzten Daily Notes,
- danach: heutige **Daily Note** anlegen und Tagesplan bauen.

## 2. Brain Dump — alles reinwerfen
Ideen, To-dos, Links jederzeit in **`_inbox/Brain Dump.md`** kippen. Beim nächsten Sessionstart sortiert Claude sie ein: ins Wiki, in die Daily Note, als Aufgabe, ins Archiv oder verwerfen. **Ziel: leere Inbox.**

## 3. Neue Dokumente ablegen & einlesen
Neue Dateien/Notizen **immer zuerst in `_inbox/`** ablegen (nicht in `.raw/`). Claude sortiert sie ein — wird es zur dauerhaften Quelle, wandert es nach `.raw/` und wird per „**ingest [datei]**" zu verlinkten Wiki-Seiten. `.raw/` ist der kuratierte, unveränderliche Quellenspeicher.

## 4. Fragen stellen
„**query: …**" oder „Was weißt du über …" → Claude liest erst den Index, dann die relevanten Seiten und antwortet **mit Quellen**.

## 5. Erkenntnisse sichern
Gutes Gespräch/Ergebnis? „**/save**" → Claude legt es als strukturierte Wiki-Notiz ab (richtiger Ordner, Frontmatter, Verlinkung).

## 6. Daily Notes & Entscheidungen
- Die Daily Note hält fest, **was du getan hast** (Aufgaben, Fortschritt, offene Punkte).
- Wichtige **Entscheidungen** wandern als eigene Seite nach `wiki/decisions/` und werden von der Daily Note nur verlinkt (keine Doppelpflege).

## 7. Aufräumen (regelmäßig)
- `_inbox/` leeren (s. o.).
- Alle 10–15 Ingests: „**lint the wiki**" → findet verwaiste Seiten, tote Links, Lücken.
- Erledigtes/Inaktives → `_archiv/`.

> Einrichtung: siehe [[Second Brain — Setup-Anleitung]].

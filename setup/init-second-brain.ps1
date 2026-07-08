# init-second-brain.ps1 — legt Struktur + Kern-Dateien an (Fallback ohne Git / ZIP-Variante)
$folders = '.raw','_inbox','_archiv','wiki','wiki/daily','wiki/decisions','wiki/references','wiki/projects','wiki/concepts','wiki/entities','wiki/sources','_templates','_attachments'
foreach ($f in $folders) {
  New-Item -ItemType Directory -Force -Path $f | Out-Null
  if (-not (Test-Path "$f/.gitkeep")) { New-Item -ItemType File -Path "$f/.gitkeep" | Out-Null }
}
if (-not (Test-Path '_inbox/Brain Dump.md')) {
@'
---
tags: [inbox]
status: offen
---

# Brain Dump

Wirf hier alles rein: Ideen, Links, Gedanken, To-Dos. Wird beim nächsten Session-Start einsortiert.
'@ | Set-Content -Encoding utf8 '_inbox/Brain Dump.md'
}
if (-not (Test-Path 'wiki/hot.md'))   { "---`ntype: meta`ntitle: `"Hot Cache`"`nupdated:`n---`n`n# Recent Context`n## Last Updated`n—`n## Key Recent Facts`n-`n## Active Threads`n-" | Set-Content -Encoding utf8 'wiki/hot.md' }
if (-not (Test-Path 'wiki/index.md')) { "---`ntype: meta`ntitle: `"Wiki Index`"`nupdated:`n---`n`n# Wiki Index`nKatalog aller Seiten mit Einzeiler, nach Kategorie. Wird bei jeder Frage zuerst gelesen.`n`n## Konzepte`n## Entitäten`n## Quellen" | Set-Content -Encoding utf8 'wiki/index.md' }
if (-not (Test-Path 'wiki/log.md'))   { "---`ntype: meta`ntitle: `"Wiki Log`"`n---`n`n# Wiki Log`nAppend-only: jeder Ingest / jede Query / jeder Lint. Format: `## [YYYY-MM-DD] Operation`" | Set-Content -Encoding utf8 'wiki/log.md' }
if (-not (Test-Path '_templates/daily-note.md')) {
@'
---
type: daily
date:
tags: [daily]
status: aktiv
---

# Daily Note

## Tagesstart-Routine
- [ ] Termine / Kalender heute sichten
- [ ] Geplante Arbeitszeit heute:
- [ ] Nachrichten sichten
- [ ] Offene / heute fällige Aufgaben durchgehen
- [ ] Wartet-auf / Nachhak-Punkte prüfen
- [ ] Arbeitstag strukturieren (letzte Daily Notes + _inbox + Tagesplan)

## Erledigt
-

## Entscheidungen
-

## Fortschritt / offen
- [ ]

## Notizen
-
'@ | Set-Content -Encoding utf8 '_templates/daily-note.md'
}
Write-Host "Second-Brain-Struktur, Kern-Dateien + Daily-Vorlage angelegt." -ForegroundColor Green

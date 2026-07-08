---
type: reference
title: "Second Brain — Setup-Anleitung"
updated: 2026-07-07
tags:
  - reference
  - second-brain
  - onboarding
  - anleitung
status: draft
related:
  - "[[Second Brain — User-Anleitung (Alltag)]]"
  - "[[LLM Wiki Pattern]]"
  - "[[Hot Cache]]"
  - "[[Tagesstart-Routine]]"
---

# 🧠 Second Brain — Setup-Anleitung (von Null)

Schritt-für-Schritt-Einrichtung eines Second Brain nach dem Schema dieses Vaults — für **jeden Kollegen**, der bei Null startet. Basis: ein **Obsidian-Vault** + **Claude Code** (mit den claude-obsidian-Skills) als persistente, mitwachsende Wissensbasis.

## Das Konzept dahinter — zwei Schichten

**Schicht 1 — Wissens-Wiki (Karpathys [[LLM Wiki Pattern]]):** Statt Dokumente bei jeder Frage neu zu durchsuchen (RAG), pflegt der LLM ein strukturiertes Wiki, das mit jeder Quelle reicher wird. Der Mensch kuratiert Quellen & stellt Fragen — der LLM schreibt.
- Drei Ebenen: `.raw/` (Quellen) · `wiki/` (LLM-Wissensbasis) · `CLAUDE.md` (Regeln).
- Drei Kern-Dateien im `wiki/`: **`hot.md`** (Hot Cache „wo waren wir?"), **`index.md`** (Katalog, wird bei Fragen zuerst gelesen), **`log.md`** (append-only Protokoll).
- Lese-Reihenfolge: `hot.md` → `index.md` → Domain-`_index.md` → Einzelseite.

**Schicht 2 — Arbeitsschicht (für den Alltag):** über das reine Wissens-Wiki gelegt.
- **`_inbox/`** (inkl. Brain Dump) → **`wiki/daily/`** (Tagesjournal `YYYY-MM-DD`) → **`_archiv/`**.
- **Session-Routinen:** Start → Inbox einsortieren & Tag strukturieren; „**Wo war ich?**" → letzte 2–3 Daily Notes + offene Punkte; Ende → Tageszusammenfassung anbieten.

---

## 1. Obsidian installieren
1. Download: **https://obsidian.md/download**
2. **Windows:** `.exe` ausführen. **Mac:** `.dmg` öffnen, Obsidian in „Programme" ziehen.
3. Starten — **noch keinen** Vault anlegen (Schritt 5).

## 2. Claude Code installieren
Für Nicht-Techniker am einfachsten der **native Installer** (auto-update):

**Windows** — PowerShell öffnen, einfügen, Enter:
```powershell
irm https://claude.ai/install.ps1 | iex
```
*(Alternative: `winget install Anthropic.ClaudeCode`)*

**Mac / Linux** — Terminal:
```bash
curl -fsSL https://claude.ai/install.sh | bash
```
*(Alternative: `brew install --cask claude-code`)*

**Alternativen:** Desktop-App (Win: https://claude.ai/api/desktop/win32/x64/setup/latest/redirect · Mac: https://claude.ai/api/desktop/darwin/universal/dmg/latest/redirect) · VS-Code-Extension „Claude Code" · npm: `npm install -g @anthropic-ai/claude-code@latest` (Node.js: https://nodejs.org)

📄 Doku: **https://code.claude.com/docs/en/quickstart**

## 3. Bei Claude anmelden
`claude` im Terminal → Browser-Login. **Konto:** Claude-Abo (Pro/Max/Team, https://claude.com/pricing) *oder* API-Key (https://console.anthropic.com/). Danach bleibt man angemeldet.

## 4. Git installieren (für Weg A)
Nur nötig für den Clone: **https://git-scm.com/downloads**

## 5. Vault-Struktur automatisiert anlegen
Nicht von Hand — zwei Wege:

**Weg A — Template-Repo clonen (empfohlen):**
```bash
git clone <URL-des-Template-Repos> mein-second-brain
```
Bringt Struktur (leere Ordner via `.gitkeep`), `CLAUDE.md`, `_templates/` (inkl. Daily-Note-Vorlage), die claude-obsidian-Skills (`.claude/`), den SessionStart-Hook **und** die Kern-Dateien `hot.md`/`index.md`/`log.md` mit.

**Weg B — Bootstrap-Skript (ohne Git / ZIP):** Ordner anlegen, Skript einmal darin ausführen. Legt Ordner, Kern-Dateien, Brain Dump **und die Daily-Note-Vorlage** an.

*Windows (`init-second-brain.ps1`):*
```powershell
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
# Karpathy-Kern-Dateien
if (-not (Test-Path 'wiki/hot.md'))   { "---`ntype: meta`ntitle: `"Hot Cache`"`nupdated:`n---`n`n# Recent Context`n## Last Updated`n—`n## Key Recent Facts`n-`n## Active Threads`n-" | Set-Content -Encoding utf8 'wiki/hot.md' }
if (-not (Test-Path 'wiki/index.md')) { "---`ntype: meta`ntitle: `"Wiki Index`"`nupdated:`n---`n`n# Wiki Index`nKatalog aller Seiten mit Einzeiler, nach Kategorie. Wird bei jeder Frage zuerst gelesen.`n`n## Konzepte`n## Entitäten`n## Quellen" | Set-Content -Encoding utf8 'wiki/index.md' }
if (-not (Test-Path 'wiki/log.md'))   { "---`ntype: meta`ntitle: `"Wiki Log`"`n---`n`n# Wiki Log`nAppend-only: jeder Ingest / jede Query / jeder Lint. Format: `## [YYYY-MM-DD] Operation`" | Set-Content -Encoding utf8 'wiki/log.md' }
# Daily-Note-Vorlage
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
- [ ] Nachrichten sichten (E-Mail, Teams, …)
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
```

*Mac/Linux (`init-second-brain.sh`):*
```bash
#!/usr/bin/env bash
for f in .raw _inbox _archiv wiki wiki/daily wiki/decisions wiki/references wiki/projects wiki/concepts wiki/entities wiki/sources _templates _attachments; do
  mkdir -p "$f"; [ -e "$f/.gitkeep" ] || touch "$f/.gitkeep"
done
[ -e "_inbox/Brain Dump.md" ] || printf '%s\n' '---' 'tags: [inbox]' 'status: offen' '---' '' '# Brain Dump' '' 'Wirf hier alles rein: Ideen, Links, Gedanken, To-Dos. Wird beim nächsten Session-Start einsortiert.' > "_inbox/Brain Dump.md"
[ -e "wiki/hot.md" ]   || printf '%s\n' '---' 'type: meta' 'title: "Hot Cache"' 'updated:' '---' '' '# Recent Context' '## Last Updated' '—' '## Key Recent Facts' '-' '## Active Threads' '-' > "wiki/hot.md"
[ -e "wiki/index.md" ] || printf '%s\n' '---' 'type: meta' 'title: "Wiki Index"' 'updated:' '---' '' '# Wiki Index' 'Katalog aller Seiten mit Einzeiler, nach Kategorie. Wird bei jeder Frage zuerst gelesen.' '' '## Konzepte' '## Entitäten' '## Quellen' > "wiki/index.md"
[ -e "wiki/log.md" ]   || printf '%s\n' '---' 'type: meta' 'title: "Wiki Log"' '---' '' '# Wiki Log' 'Append-only: jeder Ingest / jede Query / jeder Lint. Format: `## [YYYY-MM-DD] Operation`' > "wiki/log.md"
[ -e "_templates/daily-note.md" ] || printf '%s\n' '---' 'type: daily' 'date:' 'tags: [daily]' 'status: aktiv' '---' '' '# Daily Note' '' '## Tagesstart-Routine' '- [ ] Termine / Kalender heute sichten' '- [ ] Geplante Arbeitszeit heute:' '- [ ] Nachrichten sichten (E-Mail, Teams, …)' '- [ ] Offene / heute fällige Aufgaben durchgehen' '- [ ] Wartet-auf / Nachhak-Punkte prüfen' '- [ ] Arbeitstag strukturieren (letzte Daily Notes + _inbox + Tagesplan)' '' '## Erledigt' '-' '' '## Entscheidungen' '-' '' '## Fortschritt / offen' '- [ ]' '' '## Notizen' '-' > "_templates/daily-note.md"
echo "Second-Brain-Struktur, Kern-Dateien + Daily-Vorlage angelegt."
```

Ergebnis-Struktur:
```
.raw/           kuratierte Quellen (immutabel)
_inbox/         HIER neue Dokumente/Notizen ablegen (inkl. Brain Dump)
_archiv/        Erledigtes/Inaktives
wiki/
  hot.md        Hot Cache — „wo waren wir?"
  index.md      Katalog aller Seiten (bei Fragen zuerst gelesen)
  log.md        Append-only-Protokoll
  daily/        Tagesjournal (YYYY-MM-DD)
  decisions/ references/ projects/ concepts/ entities/ sources/
_templates/     Vorlagen (daily-note.md …)
_attachments/   Bilder & PDFs
```

## 6. Vault in Obsidian öffnen
Obsidian → **„Open folder as vault"** → den erstellten/geclonten Ordner wählen.

## 7. claude-obsidian-Skills aktivieren
- Bei **Weg A** sind die Skills dabei (`.claude/`-Ordner) — Claude Code erkennt sie automatisch.
- Prüfen: in Claude Code **`/plugin`** → Reiter **Installed**. Falls separat: `/plugin marketplace add <repo>` + `/plugin install <name>` (Scope **Project**).

## 8. Fertig konfigurieren
1. **`/wiki`** ausführen → prüft Setup, pflegt `index.md`/`hot.md`/`log.md` fortan automatisch.
2. **CLAUDE.md** enthält die Regeln: Ordnerzwecke, **Session-Routinen** (Start / „Wo war ich?" / Ende), „Verschieben/Löschen nur auf Ansage".
3. **SessionStart-Hook** + **Daily-Note-Vorlage** → die **Tagesstart-Routine** wird künftig beim Start angeboten.

## 9. Erste Befüllung
> [!important] Neue Inhalte kommen nach `_inbox/` — nicht nach `.raw/`
> Neue Dokumente/Notizen/Gedanken **immer zuerst in `_inbox/`**. Claude sortiert sie beim Session-Start ein; wird etwas zur **dauerhaften Quelle**, wandert es nach `.raw/` und wird ingestet. `.raw/` ist der kuratierte, unveränderliche Quellenspeicher.

## 10. Nachgelagerte Schritte (optional)
Wenn das Grundgerüst läuft, lassen sich **Konnektoren** anbinden, damit die Tagesstart-Routine mehr automatisch einbezieht:
- **Asana** — offene / heute fällige **Aufgaben lesend** in den Tagesstart holen. Schreiben nur als Entwurf → Review → Freigabe.
- **MS365-Kalender** — heutige **Termine** automatisch ziehen (z. B. über einen **n8n-Webhook**, den Claude beim Tagesstart per WebFetch abruft; Alternative: Microsoft-Graph-Connector).

Beides ist **optional** und wird **nach** dem Basis-Setup ergänzt.

> Bedienung im Alltag: siehe [[Second Brain — User-Anleitung (Alltag)]].

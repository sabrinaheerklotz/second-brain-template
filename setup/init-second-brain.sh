#!/usr/bin/env bash
# init-second-brain.sh — legt Struktur + Kern-Dateien an (Fallback ohne Git / ZIP-Variante)
for f in .raw _inbox _archiv wiki wiki/daily wiki/decisions wiki/references wiki/projects wiki/concepts wiki/entities wiki/sources _templates _attachments; do
  mkdir -p "$f"; [ -e "$f/.gitkeep" ] || touch "$f/.gitkeep"
done
[ -e "_inbox/Brain Dump.md" ] || printf '%s\n' '---' 'tags: [inbox]' 'status: offen' '---' '' '# Brain Dump' '' 'Wirf hier alles rein: Ideen, Links, Gedanken, To-Dos. Wird beim nächsten Session-Start einsortiert.' > "_inbox/Brain Dump.md"
[ -e "wiki/hot.md" ]   || printf '%s\n' '---' 'type: meta' 'title: "Hot Cache"' 'updated:' '---' '' '# Recent Context' '## Last Updated' '—' '## Key Recent Facts' '-' '## Active Threads' '-' > "wiki/hot.md"
[ -e "wiki/index.md" ] || printf '%s\n' '---' 'type: meta' 'title: "Wiki Index"' 'updated:' '---' '' '# Wiki Index' 'Katalog aller Seiten mit Einzeiler, nach Kategorie. Wird bei jeder Frage zuerst gelesen.' '' '## Konzepte' '## Entitäten' '## Quellen' > "wiki/index.md"
[ -e "wiki/log.md" ]   || printf '%s\n' '---' 'type: meta' 'title: "Wiki Log"' '---' '' '# Wiki Log' 'Append-only: jeder Ingest / jede Query / jeder Lint. Format: `## [YYYY-MM-DD] Operation`' > "wiki/log.md"
[ -e "_templates/daily-note.md" ] || printf '%s\n' '---' 'type: daily' 'date:' 'tags: [daily]' 'status: aktiv' '---' '' '# Daily Note' '' '## Tagesstart-Routine' '- [ ] Termine / Kalender heute sichten' '- [ ] Geplante Arbeitszeit heute:' '- [ ] Nachrichten sichten' '- [ ] Offene / heute fällige Aufgaben durchgehen' '- [ ] Wartet-auf / Nachhak-Punkte prüfen' '- [ ] Arbeitstag strukturieren (letzte Daily Notes + _inbox + Tagesplan)' '' '## Erledigt' '-' '' '## Entscheidungen' '-' '' '## Fortschritt / offen' '- [ ]' '' '## Notizen' '-' > "_templates/daily-note.md"
echo "Second-Brain-Struktur, Kern-Dateien + Daily-Vorlage angelegt."

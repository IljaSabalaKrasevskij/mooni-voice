<p align="center">
  <img src="docs/banner.png" alt="Mooni Voice — Sprich. Es steht da. Überall." width="680">
</p>

# Mooni Voice

**Sprich. Es steht da. Überall.**

Mooni Voice ist eine lokale Sprache-zu-Text-App für macOS. Sie verwandelt deine
Stimme in Text — in *jedem* Textfeld auf dem Mac, auch dort, wo es bisher keine
Stimme gab: Claude Code, Terminal, Mail, LinkedIn, WhatsApp. Alles läuft **offline
auf deinem Gerät**, nichts geht in die Cloud.

Gratis & Open Source (MIT).

> **Mooni Voice ist ein Fork von [Handy](https://github.com/cjpais/Handy) von
> [cjpais](https://github.com/cjpais)** (ebenfalls MIT). Großen Dank an CJ Pais und
> die Handy-Mitwirkenden für die hervorragende Grundlage. Die ursprüngliche
> Urheberschaft bleibt in `LICENSE` erhalten.

---

## Was Mooni Voice gegenüber Handy hinzufügt

- **Eigene Marke & Identität** (Mooni-Roboterkopf-Logo, Bernstein/Navy).
- **Festes dunkles Premium-Theme** (ein konsistenter Look, unabhängig von macOS).
- **Live-Kontext-Datei:** Verknüpfe eine lokale Datei (z. B. deine `CLAUDE.md`),
  die bei jeder KI-Politur frisch mitgelesen wird — so sitzen Eigennamen,
  Fachbegriffe und dein Schreibstil. (`src-tauri/src/actions.rs`,
  Setting `context_resource_path`.)
- **In-App-Datei-Picker** für diese Live-Kontext-Datei (Nachbearbeitung).
- Deutschsprachige Oberfläche.

## Funktionen

- **Lokale Spracherkennung** über [Parakeet](https://huggingface.co/nvidia/parakeet-tdt-0.6b-v3)
  (NVIDIA, CC-BY-4.0, 25 europäische Sprachen, Auto-Erkennung) oder
  [Whisper](https://github.com/openai/whisper) (~99 Sprachen) via whisper.cpp.
  Modelle werden bei Bedarf heruntergeladen, nicht mitgeliefert.
- **Funktioniert in jeder App** über systemweite Tastenkürzel.
- **Optionale KI-Politur** über ein lokales, OpenAI-kompatibles LLM
  (z. B. [Ollama](https://ollama.com) mit `qwen2.5:7b`) — räumt Satzzeichen,
  Tippfehler und Füllwörter auf.
- **Eigenes Vokabular** (Custom Words) für korrekte Eigennamen.

## Installation (Endnutzer)

Die fertige App gibt es als Download auf
**[sabala-mentoring.com/open-source-projekte/mooni-voice](https://sabala-mentoring.com/open-source-projekte/mooni-voice)**.

1. DMG öffnen, Mooni Voice in den Ordner *Programme* ziehen.
2. Beim ersten Start: Rechtsklick auf die App → *Öffnen* (die App ist noch nicht
   bei Apple notarisiert — das ist bei einer freien App normal).
3. Mikrofon und Bedienungshilfen erlauben, ein Modell laden — fertig.

Standard-Tastenkürzel (macOS): `Option (⌥) + Leertaste` halten und sprechen;
`Option + Shift + Leertaste` für die KI-Politur.

## Selbst bauen (Entwickler)

Voraussetzungen: macOS mit Apple-Chip, Xcode Command Line Tools, Rust, CMake, [bun](https://bun.sh).

```bash
brew install rust cmake
# bun: https://bun.sh

git clone https://github.com/IljaSabalaKrasevskij/mooni-voice.git
cd mooni-voice
bun install
bun run tauri dev        # Entwicklungsmodus
bun run tauri build      # .app + .dmg nach src-tauri/target/release/bundle/
```

Tech-Stack: [Tauri](https://tauri.app) (Rust-Backend + React/TypeScript-Frontend via
Vite), ONNX Runtime für Parakeet, whisper.cpp für Whisper.

## Mitmachen

Pull Requests und Issues sind willkommen. Forke das Repo, bau dein Feature auf
einem Branch, und öffne einen PR mit einer kurzen Beschreibung. Halte dich an den
bestehenden Code-Stil; Rust-Tests laufen mit `cd src-tauri && cargo test --lib`.

## Lizenz

[MIT](LICENSE). Mooni Voice ist ein Fork von Handy (cjpais) — das ursprüngliche
Copyright bleibt erhalten, eine Zeile für Sabala/Mooni Voice kommt hinzu.

## Credits

- [Handy](https://github.com/cjpais/Handy) von [cjpais](https://github.com/cjpais) — die Basis.
- [Parakeet](https://huggingface.co/nvidia/parakeet-tdt-0.6b-v3) (NVIDIA, CC-BY-4.0) für die Spracherkennung.
- [whisper.cpp](https://github.com/ggerganov/whisper.cpp) von Georgi Gerganov.
- Gebaut von [Sabala](https://sabala-mentoring.com) mit [Claude Code](https://claude.com/claude-code).

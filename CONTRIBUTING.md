# Mitmachen bei Mooni Voice

Schön, dass du beitragen willst. Mooni Voice ist ein **Fork von
[Handy](https://github.com/cjpais/Handy) (cjpais, MIT)** mit eigener Marke und
ein paar Erweiterungen. Pull Requests und Issues sind willkommen.

## Voraussetzungen

- macOS mit Apple-Chip (M1 oder neuer)
- [Rust](https://rustup.rs/) (stable), CMake, Xcode Command Line Tools
- [Bun](https://bun.sh/)

```bash
brew install rust cmake
git clone https://github.com/IljaSabalaKrasevskij/mooni-voice.git
cd mooni-voice
bun install
bun run tauri dev     # Entwicklungsmodus
bun run tauri build   # .app + .dmg nach src-tauri/target/release/bundle/
```

## Aufbau

- **Backend (Rust):** `src-tauri/src/` — `lib.rs` (Tauri-Setup), `settings.rs`,
  `shortcut/` (Befehle + globale Shortcuts), `actions.rs` (Diktat + KI-Politur,
  inkl. Live-Kontext-Feature).
- **Frontend (React/TypeScript):** `src/` — `components/settings/` (Einstellungen),
  `bindings.ts` (von tauri-specta generiert).

## Pull Requests

1. Forke das Repo, branche (`git checkout -b fix/...` oder `feat/...`).
2. Halte dich an den bestehenden Code-Stil. Rust: `cargo fmt` + `cargo clippy`.
   TypeScript: strikt, keine `any`.
3. Teste lokal. Rust-Unit-Tests: `cd src-tauri && cargo test --lib`.
4. Öffne einen PR mit einer kurzen Beschreibung, was und warum.

**KI-Assistenz ist willkommen** — sag im PR kurz, ob und womit (z. B. Claude Code).

## Bugs & Ideen

- **Bugs:** [Issue aufmachen](https://github.com/IljaSabalaKrasevskij/mooni-voice/issues)
  mit App-Version, macOS-Version, Schritten zum Reproduzieren.
- **Ideen / Fragen:** gern als Issue oder per Mail an
  [sabala@sabala-mentoring.com](mailto:sabala@sabala-mentoring.com).

## Lizenz

Mit deinem Beitrag stimmst du zu, dass er unter der **MIT-Lizenz** steht
(siehe [LICENSE](LICENSE)). Das ursprüngliche Copyright von Handy (cjpais) bleibt
erhalten.

Danke fürs Mitbauen.

// Mooni Voice: Apple-Intelligence-Anbindung (Swift / FoundationModels) entfernt.
//
// Diese App nutzt lokale Nachbearbeitung ueber Ollama. Das urspruengliche
// Swift-Bridge-Modul wurde aus dem Build genommen, weil die macOS Command Line
// Tools auf dieser Maschine eine inkonsistente Swift-Toolchain/SDK-Kombination
// haben (swiftc != SDK), wodurch `swiftc` den Stub nicht kompilieren kann.
//
// Reine Rust-Stubs halten die oeffentliche API stabil, ohne gegen Swift zu linken.

/// Apple Intelligence ist in diesem Build nicht verfuegbar.
pub fn check_apple_intelligence_availability() -> bool {
    false
}

/// Stub: Apple Intelligence wird nicht unterstuetzt. Nutze einen anderen
/// Post-Processing-Provider (z. B. den lokalen Ollama-/Custom-Provider).
pub fn process_text_with_system_prompt(
    _system_prompt: &str,
    _user_content: &str,
    _max_tokens: i32,
) -> Result<String, String> {
    Err("Apple Intelligence ist in diesem Mooni Voice-Build nicht verfuegbar".to_string())
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn test_availability_is_false() {
        assert!(!check_apple_intelligence_availability());
    }
}

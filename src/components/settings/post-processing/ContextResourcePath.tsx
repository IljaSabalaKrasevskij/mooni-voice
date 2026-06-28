import React from "react";
import { open } from "@tauri-apps/plugin-dialog";
import { FileText, X } from "lucide-react";

import { SettingContainer } from "@/components/ui";
import { Button } from "../../ui/Button";
import { Input } from "../../ui/Input";
import { useSettings } from "../../../hooks/useSettings";

// ponytail: hardcoded DE-Strings statt i18n-Keys -- ein einzelnes Feld,
// App-Default ist de-DE. i18n nachziehen, falls EN-Nutzer das Feld brauchen.
const ContextResourcePathComponent: React.FC = () => {
  const { getSetting, updateSetting } = useSettings();
  const path = getSetting("context_resource_path") || "";

  const handlePick = async () => {
    const selected = await open({
      multiple: false,
      directory: false,
      title: "Live-Kontext-Datei waehlen",
      filters: [
        { name: "Text / Markdown", extensions: ["md", "markdown", "txt"] },
      ],
    });
    if (typeof selected === "string") {
      updateSetting("context_resource_path", selected);
    }
  };

  return (
    <SettingContainer
      title="Live-Kontext-Datei"
      description="Eine lokale Datei (z.B. mooni-context.md oder deine CLAUDE.md). Ihr aktueller Inhalt -- Eigennamen, Fachbegriffe, Schreibstil, Business -- wird bei JEDER Politur frisch gelesen und dem Modell vorangestellt. Aenderungen an der Datei wirken sofort, kein Neustart noetig. Max. 6000 Zeichen, ~/ wird unterstuetzt. Greift nur, wenn Nachbearbeitung aktiv ist."
      descriptionMode="tooltip"
      layout="stacked"
      grouped={true}
    >
      <div className="flex items-center gap-2">
        <Input
          type="text"
          value={path}
          onChange={(e) =>
            updateSetting("context_resource_path", e.target.value)
          }
          placeholder="~/Documents/mooni-context.md"
          variant="compact"
          className="flex-1 min-w-[320px]"
        />
        <Button
          onClick={handlePick}
          variant="secondary"
          size="md"
          className="shrink-0 flex items-center gap-1.5"
        >
          <FileText className="h-4 w-4" />
          Datei waehlen
        </Button>
        {path && (
          <Button
            onClick={() => updateSetting("context_resource_path", "")}
            variant="secondary"
            size="md"
            className="shrink-0"
            aria-label="Live-Kontext entfernen"
          >
            <X className="h-4 w-4" />
          </Button>
        )}
      </div>
    </SettingContainer>
  );
};

export const ContextResourcePath = React.memo(ContextResourcePathComponent);
ContextResourcePath.displayName = "ContextResourcePath";

{ config, pkgs, ... }:

{
  home.file = {
    ".local/bin/rex".source =
      config.lib.file.mkOutOfStoreSymlink
        "/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";

    ".local/bin/rex-agy-session-start" = {
      executable = true;
      text = ''
        #!/usr/bin/env bash
        set -euo pipefail

        # Drain stdin payload from agy
        cat >/dev/null

        # Outside a Rex terminal, do nothing
        if [[ -z "''${REX_BLOCK:-}''${REX_SESSION:-}" ]]; then
          printf '{}\n'
          exit 0
        fi

        REX_BIN="''${REX_BIN_DIR:+$REX_BIN_DIR/rex}"
        if [[ -z "$REX_BIN" || ! -x "$REX_BIN" ]]; then
          REX_BIN="$HOME/.local/bin/rex"
        fi

        # Prefer Rex's own session-start prompt if available; fall back to rex whoami
        ctx="$("$REX_BIN" __internal session-start 2>/dev/null || "$REX_BIN" whoami 2>/dev/null || true)"
        if [[ -z "$ctx" ]]; then
          printf '{}\n'
          exit 0
        fi

        ${pkgs.jq}/bin/jq -n --arg msg "$ctx" '{
          injectSteps: [
            {
              systemMessage: {
                systemMessage: $msg
              }
            }
          ]
        }'
      '';
    };

  };
}

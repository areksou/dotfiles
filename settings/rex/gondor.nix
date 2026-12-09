{ config, ... }:

{
  home.file = {
    ".local/bin/rex".source =
      config.lib.file.mkOutOfStoreSymlink
        "/Applications/Rex.app/Contents/Helpers/Rex Server.rex/Contents/MacOS/rex";

    ".gemini/antigravity-cli/skills/rex/SKILL.md".text = ''
      ---
      name: rex
      description: Control Rex terminal sessions, tabs, splits, and panes when running inside a Rex terminal (when REX_BLOCK or REX_SERVER is set).
      ---
      # Rex Terminal Integration
    
      Before running Rex commands for the first time in a session:
      1. Run `rex whoami` to see the current session, window, and block IDs.
      2. Run `rex skill show` to read the up-to-date Rex CLI guide for this version of Rex, and follow it for opening tabs (`rex run`), splitting panes (`rex split`), waiting on commands (`rex wait`), sending input (`rex send`), and reading output (`rex capture`).
    '';
  };
}

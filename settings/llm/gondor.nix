{ config, ... }:

{
  home.file = {
    ".gemini/antigravity-cli/skills/rex/SKILL.md".text = ''
      ---
      name: rex
      description: Control Rex terminal sessions, tabs, splits, and panes when running inside a Rex terminal (when REX_BLOCK or REX_SERVER is set).
      ---
      # Rex Terminal Integration

      Before running Rex commands for the first time in a session:
      1. Run `rex whoami` to see the current session, window, and block IDs (if not already provided in your session context).
      2. Run `rex skill show` to read the up-to-date Rex CLI guide for this version of Rex, and follow it for opening tabs (`rex run`), splitting panes (`rex split`), waiting on commands (`rex wait`), sending input (`rex send`), and reading output (`rex capture`).
    '';

    ".gemini/antigravity-cli/skills/pg-lab/SKILL.md".text = ''
      ---
      name: pg-lab
      description: Scaffold, deploy, verify, and tear down local PostgreSQL labs using Docker Compose on Colima for DBRE/SRE testing and exploration.
      ---
      # PostgreSQL Lab Workflow

      When asked to spin up a PostgreSQL lab:

      1. **Directory layout**: Create `~/labs/<short-name>/` with:
         - `compose.yaml` — pin an explicit image tag (default `postgres:17-bookworm` unless the user specifies a version), bind ports to `127.0.0.1`, mount `./conf/postgresql.conf` (included via `postgres -c config_file=...` or `conf.d` override), mount `./init/` to `/docker-entrypoint-initdb.d`, and include a `pg_isready` healthcheck.
         - `conf/custom.conf` — small override file (e.g., `shared_buffers`, `log_min_duration_statement`, `log_checkpoints = on`, `log_lock_waits = on`, `shared_preload_libraries = 'pg_stat_statements'`).
         - `init/01-extensions.sql` — enable `pg_stat_statements` (plus any requested schema/seed data).
         - `Makefile` — targets for `up`, `down` (`docker compose down -v`), `reset`, `psql`, `logs`, `status`, and `bench` (`pgbench`).
         - `verify.sh` — executable script using `pg_isready` and `psql` to confirm the server accepts connections, extensions are loaded, and (for replication labs) `pg_stat_replication` shows active streaming.

      2. **Topology defaults**:
         - Start with a **single-node** lab unless the user asks for replication, failover, pooling, or HA.
         - If replication is requested, set up a primary + streaming standby (`wal_level = replica`, `max_wal_senders`, `pg_basebackup` entrypoint on standby) and verify WAL streaming in `verify.sh`.

      3. **Deploy & verify**:
         - Check `colima status` first.
         - Run `docker compose up -d --wait` (or wait via `verify.sh`), then run `./verify.sh`.
         - Report the exact `psql` connection command, `make` targets, and any custom parameters set.

      4. **Exploration with Rex**:
         - When running benchmarks (`pgbench`) or observing live metrics/logs, open a Rex split pane (`rex run --split`) for `docker compose logs -f` or `watch -n1` queries so the main conversation pane stays clean.
    '';

    ".gemini/config/AGENTS.md".text = ''
      # Gondor Lab Environment
      
        ## System & Runtime
        - Isolated macOS (`aarch64-darwin`) user `gondor`, packages managed via Nix Home Manager (do not try to install system packages with Homebrew or `sudo`).
        - Container runtime is Colima + Docker (`docker compose` v2 and `docker buildx`).
        - Before running any `docker` or `docker compose` command, run `colima status`. If Colima is not running, start it automatically without asking (`colima start`) and wait for it to finish before proceeding.
        - Prefer native `linux/arm64` images for speed unless a reproduction specifically requires `linux/amd64`.
      
        ## DBRE Lab Conventions
        - Create each reproduction in its own folder under `~/labs/<short-name>/`.
        - Always pin explicit database/image versions (never `:latest`).
        - Bind published ports to `127.0.0.1` only (never `0.0.0.0`).
        - Include `healthcheck` definitions and a small `verify.sh` (or `Makefile`) that confirms cluster/replication health before declaring a stack ready.
        - When running long-lived log tails, `watch` commands, or load generators (`pgbench`, `sysbench`), launch them in a separate Rex pane (`rex run --split`) so this pane stays responsive.
    '';

    ".gemini/config/hooks.json".text = builtins.toJSON {
      rex-session-start = {
        SessionStart = [
          {
            type = "command";
            command = "${config.home.homeDirectory}/.local/bin/rex-agy-session-start";
            timeout = 5;
          }
        ];
      };
    };
  };
}

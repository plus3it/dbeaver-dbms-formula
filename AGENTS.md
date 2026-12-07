# Agent Instructions

Before starting any task in this repository:

1. Run `make agents/sync`. It writes the shared Plus3 IT instructions for this repository's tardigrade-ci version to `.agents/plus3it/AGENTS.md`.
2. Read `.agents/plus3it/AGENTS.md` and follow it together with this file. If the sync fails, tell the user, and don't guess the conventions.

These rules always apply, even without the shared instructions:

- Don't push, open pull requests, publish releases, or apply infrastructure changes unless the user asks. List those steps for a person in your final report.
- Don't edit files under `.agents/plus3it/`; they are generated and overwritten by the sync.

@.agents/plus3it/AGENTS.md


## Repository-specific

### Purpose

This formula installs and configures the DBeaver database client on Linux and Windows. The `dbeaver-dbms` state includes `dbeaver-dbms.package` and `dbeaver-dbms.config`. The `dbeaver-dbms.clean`, `dbeaver-dbms.package.clean`, and `dbeaver-dbms.config.clean` states remove them. `package/install.sls`, `package/clean.sls`, `config/file.sls`, and `config/clean.sls` pick the `lin_*` or `win_*` state by `grains.kernel`. On Linux (`lin_install.sls`, `lin_file.sls`), it installs an OpenJDK package, downloads the DBeaver RPM, installs it, and writes defaults to `/etc/skel` and `dbeaver.ini`. On Windows (`win_install.sls`, `win_file.sls`, `win_driver_seeds.sls`), it downloads the installer EXE and runs it silently, then sets registry values, `.ini` settings, and JDBC driver seeds. Pillar keys live under `dbeaver-dbms:lookup`. Linux uses `pkg:name`, `pkg:download_uri`, `pkg:download_sig`, and `java_version`. Windows uses `pkg:requested_edition` and `pkg:driver_seeds`; `jvm_tunes:heap_initial` and `jvm_tunes:heap_max` set Windows JVM memory. CI tests the `dbeaver-dbms` state on AlmaLinux 8 and 9 and on `windows-2019`, `windows-2022`, and `windows-2025`.

### Formula-specific files

- `dbeaver-dbms/config/win_driver_seeds.sls`: downloads each `pkg:driver_seeds` entry (`name`, `source`) into `pkg:driver_repo_path`. `config/file.sls` includes it on Windows only.
- `dbeaver-dbms/_mapdata/`: template-formula helper that dumps `mapdata` to `/tmp/salt_mapdata_dump.yaml` (`/temp/...` on Windows).
- `dbeaver-dbms/parameters/`: only `defaults.yaml`, `os_family/RedHat.yaml`, and `os_family/Windows.yaml`.
- `tests/pillar/test-dbeaver-dbms/main.sls`: test pillar with one branch for `RedHat` and one for `Windows`. Both Linux and Windows test jobs use it.

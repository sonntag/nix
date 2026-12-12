# Kanata for macOS

This module installs Kanata as `/Applications/Nix Apps/Kanata.app` through
nix-darwin's standard application synchronization, signs the writable app copy
with a stable local identity, installs the compatible official Karabiner
DriverKit package, and runs both required background processes with launchd.

Kanata runs as root because the standalone Karabiner virtual HID daemon exposes
its IPC socket under `/Library/Application Support/org.pqrs/tmp/rootonly`.

## Background-service design

Nix owns both privileged LaunchDaemons and the primary user's setup
LaunchAgent. The setup agent does not install or register the root services; it
only runs the signed `Kanata.app` executable in the graphical login session so
macOS can request user-scoped privacy permissions. Keeping privileged service
registration in Nix gives each job a single owner and avoids an additional
Background Items approval competing with declarative activation.

For a future Developer ID-signed distribution that targets macOS 13 or newer,
the equivalent fully bundled design is to put the agent and daemon property
lists in `Contents/Library` and register them with `SMAppService`.

## First installation

1. Rebuild the nix-darwin system.

   The activation creates a ten-year local code-signing identity named
   `Kanata Local Code Signing` in the System keychain. It then installs and
   signs `/Applications/Nix Apps/Kanata.app`.

   It also installs the official PQRS DriverKit package if the installed
   version does not match Kanata:

   - Kanata before 1.13.0 uses DriverKit 6.2.0.
   - Kanata 1.13.0 and newer uses DriverKit 8.0.0.

2. Complete the setup window that opens automatically during the rebuild (or
   at the next login if no graphical session is active).

   A per-user LaunchAgent runs the signed app with `--setup-if-needed`. It exits
   silently when Input Monitoring, Accessibility, and the DriverKit package are
   already present. Otherwise, the app requests the privacy permissions and
   provides buttons that open the relevant System Settings panes. The
   background LaunchDaemon runs through this same app executable, which makes
   the visible `Kanata` permission entry the responsible application for the
   embedded engine. You can reopen the setup window later with
   `open-kanata-setup`.

3. In **System Settings → General → Login Items & Extensions → Driver
   Extensions**, enable
   `org.pqrs.Karabiner-DriverKit-VirtualHIDDevice`.

   This approval is enforced by macOS and cannot be performed by nix-darwin.
   A restart may be required after replacing a previously deactivated driver.

4. Restart Kanata after approving everything:

   ```sh
   kickstart-kanata
   ```

## Updates

The app and its embedded Kanata engine use the same explicit designated code
requirement:

```text
anchor <local Kanata certificate> and identifier "org.sonntag.kanata"
```

As long as the signing certificate and bundle identifier remain unchanged,
updated binaries identify as the same application to macOS. nix-darwin first
synchronizes the bundle into `/Applications/Nix Apps`; the Kanata activation
hook then signs and validates that copy before launchd is reloaded.

DriverKit is maintained as part of the same activation. Nix pins the official
PQRS package hash and upgrades the driver together with the Kanata protocol
boundary.

Activation reloads the daemon with `kanata-reload` instead of
`launchctl kickstart`. launchd records a lightweight code requirement (LWCR)
for a daemon's program when the job is bootstrapped, and re-signing
`Kanata.app` changes that program's cdhash. A kickstart keeps the stale
requirement, so launchd refuses every later spawn with exit code 78
(`EX_CONFIG`) and reports `needs LWCR update`; only a bootout and bootstrap
cycle makes launchd read the new signature. The same applies to the DriverKit
daemon after its package is replaced.

## Operations

- `kanata-status` checks the package versions, code signature, launchd jobs,
  and system extension. It reports each daemon's job state and last exit code,
  and warns when launchd holds a stale code requirement.
- `open-kanata-setup` requests or reviews privacy permissions.
- `reload-kanata` boots the daemon out and bootstraps it again. Use it when
  Kanata stops running after a rebuild, especially when `kanata-status`
  reports `job state spawn failed` with `last exit 78: EX_CONFIG`. Pass
  `sudo kanata-reload --with-driver` to reload the DriverKit daemon as well.
- `kickstart-kanata` restarts Kanata without reloading the job. It cannot
  recover a stale code requirement; use `reload-kanata` for that.
- `kill-kanata` stops Kanata until launchd starts it again.
- `kanata-logs` reads Kanata's structured Unified Log entries. It shows the
  last hour by default; pass another duration such as `kanata-logs 1d` when
  investigating an older failure. The app wrapper records engine starts,
  exits, signals, errors, and DriverKit state changes under the
  `org.sonntag.kanata` subsystem while suppressing repeated readiness noise.
- Legacy logs in `/Library/Logs/Kanata/kanata.{out,err}.log` are retained but
  are no longer written after upgrading to the Unified Logging wrapper.
- The active configuration is copied to
  `/Library/Application Support/Kanata/kanata.kbd`.

The plain `kanata` command remains on `PATH` for configuration checks and
diagnostics.

## Signing recovery

`kanata-create-signing-identity` is idempotent and can be run manually with
`sudo`. Do not delete or rotate the signing certificate unless you are prepared
to grant Input Monitoring and Accessibility again.

If a certificate exists without its private key, the activation stops rather
than installing an unsigned app. Repair or remove that unusable certificate,
run `sudo kanata-create-signing-identity`, and rebuild.

## Upstream documentation

- [Kanata macOS setup](https://github.com/jtroo/kanata/blob/main/docs/setup-macos.md)
- [Karabiner DriverKit releases](https://github.com/pqrs-org/Karabiner-DriverKit-VirtualHIDDevice/releases)

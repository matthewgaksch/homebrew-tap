# Gaksch Outpost for Homebrew

Start OrbStack or Docker Desktop on macOS, or Docker Engine on Linux.
Use a local Linux engine with Compose v2 and a matching ARM64 or AMD64 host.

```sh
brew install matthewgaksch/tap/outpost
outpost-ctl status
```

Homebrew verifies the versioned package and starts the panel. Create an
administrator at [the dashboard](http://127.0.0.1:8080). Dashboard and SFTP
listen on localhost. Docker socket access gives Outpost control of the engine.
For busy ports, set `HOMEBREW_OUTPOST_PORT` and `HOMEBREW_OUTPOST_SFTP_PORT`
before the first install. Existing settings take precedence on upgrades.

If asked for trust, review [the cask](Casks/outpost.rb) and use
`brew trust --cask matthewgaksch/tap/outpost` before retrying.
For an older launcher-only installation, run `brew uninstall --formula outpost`
first. A separate installation in `/opt/outpost` stays independent. Back it up
and use its original controller. The cask does not migrate that installation.

- `brew upgrade outpost` snapshots the database and upgrades the panel.
- `brew uninstall outpost` removes the panel and controller. Games keep running.
  Reinstall on the original engine to reuse `~/.local/share/gaksch-outpost`.
- For full removal, back up your worlds and run `outpost-ctl uninstall` first.
  Select **Remove all** and type `DELETE`. Finish with `brew uninstall outpost`.

See the [installation guide](https://outpost.gaksch.net/docs/installation/).

# Matthew Gaksch’s Homebrew tap

## Gaksch Outpost

On macOS or Linux, start a local Docker engine with Linux containers and Compose v2. Install the preview setup command with Homebrew, then run it separately.

```sh
brew install matthewgaksch/tap/outpost
outpost-setup
```

The installer needs curl and administrator access through sudo. It downloads the Docker image from Cloudflare and verifies its SHA-256 checksum. Run `outpost-setup --help` to see the available ports and directory options.

Open [the local dashboard](http://127.0.0.1:8080) to create the first administrator account.

- Use `outpost-ctl update` to update an installed panel.
- Use `outpost-ctl uninstall` to remove the panel and retain its data.
- Use `brew uninstall outpost` to remove only the setup command.

See the [installation guide](https://outpost.gaksch.net/docs/installation/) for platform requirements.

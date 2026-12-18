# Peach for Claude

Peach is an iOS and Android simulator for React Native, Swift and Android apps. This plugin connects Claude to the `peach` command-line tool on your computer, so Claude can open your app in a simulator, read what is on screen, tap and type through it, and take screenshots.

## Install Peach first

The plugin runs the `peach` CLI that is already installed on your machine. It does not download or install anything itself. Install the CLI on macOS or Linux with:

```bash
curl -fsSL https://www.peachsim.com/install.sh | sh
```

[Read the installer](https://www.peachsim.com/install.sh) before you run it. The installer puts `peach` in `~/.local/bin` and adds that folder to your `PATH`. Restart Claude after installing so it picks up the new `PATH`. Run `peach doctor` to check the install.

In Claude Code, add the plugin with:

```
/plugin install peach --marketplace sootbean/peach-claude-plugin
```

## What the plugin does

The plugin starts one local MCP server with `peach mcp`. The server runs on your computer over stdio. Each Peach CLI command is a tool with the same name and help text, and a tool call runs that command with the arguments Claude passes. For example, the `do` tool with `["tap-text", "Sign in"]` runs `peach do tap-text "Sign in"`. A command that writes a PNG, such as `screenshot`, also returns the image to Claude.

Typical use:

1. `open` runs your app from a dev server port, a bundle, an Xcode project or a Swift package.
2. `describe` reads the current screen.
3. `do` taps, types, scrolls and swipes.
4. `screenshot` captures the screen.

Each tool is marked read-only (for example `describe`, `find`, `get`, `list`) or as a tool that changes state. Tools that can delete or overwrite app or simulator state, such as `reset`, `storage`, `close` and `defaults`, are marked destructive, so Claude asks before running them. Commands that never return, run an interactive flow or change the Peach install (`serve`, `daemon`, `setup`, `upgrade` and similar) are not tools.

The full command reference is at [peachsim.com/docs/peach/cli/mcp](https://www.peachsim.com/docs/peach/cli/mcp).

## What it runs, sends and fetches

- The plugin contains only configuration. It runs `peach mcp`, which runs the installed `peach` CLI as a child process for each tool call.
- Commands that build and run your app work on your machine. On first use, the CLI downloads the Peach runtime, compiler and SDK from `peachsim.com`.
- Commands you choose to run against Peach Cloud, such as `stream`, `preview`, `test --cloud`, `support` and `open --upload-source`, upload the app bundle, source or report they name to Peach's servers.
- If you are signed in with `peach login`, the CLI counts command runs and simulator sessions by client name and version, such as "Claude Code". Anonymous diagnostics and crash reports send CLI and runtime versions, OS and architecture, the command name, exit code and a redacted error message. Turn these off with `peach config telemetry off` or by setting `DO_NOT_TRACK=1`.

## Privacy Policy

Peach is operated by Tamagui LLC. The full policy is at [peachsim.com/legal/privacy](https://www.peachsim.com/legal/privacy). In summary:

- **Data collection:** account data (email, display name, account ID and sign-in provider) if you sign in, the usage counts and diagnostics described above, and any app bundles, source, recordings or reports you choose to upload.
- **Usage and storage:** the data is used to run the service, for billing and for support, never for advertising. Uploads are stored in Cloudflare R2 with per-object access controls, and all traffic uses TLS. Your conversations with Claude are not sent to Peach. Only the command arguments and output of tools you run reach the CLI, and they stay on your computer unless the command uploads something.
- **Third-party sharing:** Peach shares data only with the sub-processors listed in the policy (Stripe, Cloudflare, Postmark, GitHub and AI model providers for Peach's AI features).
- **Data retention:** account records are kept for the life of the account, logs for 30 days, billing records for 7 years, and uploads according to your account's settings. You can export, correct or delete your data at any time.
- **Contact:** support@tamagui.dev

## Support

Ask questions or report a problem at [peachsim.com/support](https://www.peachsim.com/support), with `peach support ask "<question>"` or by emailing support@tamagui.dev.

## License

The plugin files are MIT licensed. See [LICENSE](LICENSE). The Peach CLI is covered by the [Peach terms](https://www.peachsim.com/legal/terms).

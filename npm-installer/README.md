<p align="center">
  <img src="https://browserbox.io/logo.svg" alt="BrowserBox" width="96" height="96">
</p>

# BrowserBox

**Remote browser isolation you run yourself.** BrowserBox runs a real Chrome on your own server and streams it to any browser, so web content never executes on the user's device.

This package installs the `bbx` command-line tool for BrowserBox.

## Install

```bash
npm i -g @browserbox/browserbox
bbx
```

On first run, if BrowserBox isn't installed yet, `bbx` runs the installer shipped inside this exact npm package and then hands over to the real CLI. It never downloads and executes a mutable installer script. If BrowserBox is already installed, it hands over straight away.

It works on macOS, Linux and Windows, and needs Node.js 18 or newer.

You can also install without npm:

```bash
# macOS / Linux
curl --proto '=https' --tlsv1.2 -fsSLO https://browserbox.io/install.sh
bash install.sh
```

```powershell
# Windows
Invoke-WebRequest https://browserbox.io/install.ps1 -OutFile install.ps1
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

## Get started

```bash
bbx setup      # choose port, hostname and access token
bbx certify    # activate your product key
bbx run        # start BrowserBox
```

Run `bbx` with no arguments to see every command.

## Product key

A product key is required for all BrowserBox usage. You can buy one, or choose an evaluation (free 14 days for validated organizations, $5 for 14 days on an eligible company domain, or $20 per seat for 7 days with any email), at [browserbox.io/evaluate](https://browserbox.io/evaluate).

## License

BrowserBox is commercial software. Use is governed by the BrowserBox License & Services Agreement, included in this package as `LICENSE.md`.

## Links

- Website: https://browserbox.io
- Source and releases: https://github.com/BrowserBox/BrowserBox
- Support: support@dosaygo.com

BrowserBox is made by [DOSAYGO](https://dosaygo.com). We are not affiliated with other sites or products using a similar name.

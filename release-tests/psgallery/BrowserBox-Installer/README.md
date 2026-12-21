# BrowserBox Installer for Windows

BrowserBox runs a full Chromium browser on Windows infrastructure you control and streams an interactive session to users in their browsers, keeping web content off endpoint devices.

## Install

Install the module from the PowerShell Gallery, then run its installer command.

```powershell
Install-Module -Name BrowserBox-Installer -Scope CurrentUser
Install-BrowserBox
```

Run `Install-BrowserBox -Help` first to see the options and environment overrides without installing anything.

If PowerShell Gallery cannot download or extract the module, use the [official Windows installer instructions](https://docs.browserbox.io/installation/#sec:windows).

## Get a license and run BrowserBox

BrowserBox is commercial software and requires a valid product key for all use, including evaluation. Commercial licenses start at US$149 per seat per year (1 seat = 1 concurrent session; non-commercial US$49 per seat per year, 25-seat / US$1,225 per year minimum).

Choose an evaluation at [browserbox.io](https://browserbox.io/go/pkg-psgallery?to=evaluate):

- **Free 14-day organization evaluation:** US$0, up to 2 concurrent sessions, work email on an organization domain with a website, subject to review (no payment details).
- **US$5 instant 14-day work-domain evaluation:** US$5 one-time by card for 2 concurrent sessions on eligible company domains, plus a single-use US$5 discount code for a commercial license (valid for 90 days).
- **US$29 per seat 7-day paid evaluation:** up to 10 seats, any email address, card payment via Stripe, no routine ID check (some orders need a Stripe identity check or manual review before the key is sent); the evaluation fee is refunded after a commercial license payment succeeds (otherwise all sales are final).

Follow the [first-run guide](https://docs.browserbox.io/installation/#suggested-first-run) to activate your key, configure BrowserBox, and start your first session.

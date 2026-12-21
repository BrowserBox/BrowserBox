<p align="center">
  <img src="browserbox_logo_pixel.jpg" alt="BrowserBox remote browser isolation by DOSAYGO" width="200" height="200">
</p>

<h1 align="center">BrowserBox — Remote Browser Isolation</h1>

<p align="center">
  <strong>Bring the web to any system...safely.</strong><br>
  A full remote browser. Clientless access. Native performance.<br>
  Self-host on Windows, macOS or Linux, or create cloud browser sessions through the API.
</p>

<p align="center">
  <strong>BrowserBox needs a product key to start.</strong> A commercial license is US$149 per seat per year. Three ways to evaluate first:<br>
  <strong>Free, 14 days:</strong> validated organizations, up to 2 concurrent sessions, subject to review.<br>
  <strong>US$5, 14 days, instant:</strong> company email domain, 2 concurrent sessions, plus a single-use US$5 discount code valid for 90 days. Some orders need manual review.<br>
  <strong>US$29 per seat, 7 days:</strong> any email. Refunded after your commercial license payment succeeds; otherwise all sales are final.<br>
  <a href="https://browserbox.io/go/gh-browserbox-readme-top?to=evaluate"><strong>Start an evaluation</strong></a> ·
  <a href="https://browserbox.io/go/gh-browserbox-readme-top?to=pricing"><strong>See pricing</strong></a><br>
  <sub>Installed from a catalog such as TrueNAS? <a href="https://browserbox.io/go/gh-browserbox-readme-key?to=truenas">Get your product key</a>.</sub>
</p>

<p align="center">
  <a href="https://browserbox.io/go/gh-browserbox-readme-nav?to=evaluate">Start Evaluation</a> ·
  <a href="https://browserbox.io/go/gh-browserbox-readme-nav?to=pricing">Pricing</a> ·
  <a href="https://win9-5.com/demo">Live Demo</a> ·
  <a href="https://docs.browserbox.io/">Documentation</a> ·
  <a href="https://github.com/BrowserBox/BrowserBox/releases/latest">Latest Release</a>
</p>

**BrowserBox is a remote browser isolation (RBI) platform for secure web access, browser automation, and embedded browsing.** It runs a full browser on a remote host and streams the rendered view to your users, with support for 60 FPS streaming. Give employees and contractors access to web applications, investigate untrusted sites, or add a live browser to your product. End users connect from a modern web browser without installing an agent or plugin.

[![The same page reports macOS on the laptop and Linux in BrowserBox](readme-files/script-runs-demo.webp)](https://browserbox.io/go/gh-browserbox-readme-demo?to=evaluate)

Watch the 54-second recorded demo, then pick an evaluation.

The same page runs its JavaScript on the BrowserBox host instead of the laptop.

**As of v20, BrowserBox's production runtime is written entirely in [freelang](https://freelang.dev/) and compiled to a self-contained native executable.** The familiar `bbx` commands, configuration, policies, and login links carry forward. [Read about the freelang architecture](#built-with-freelang).

From the DOSAYGO blog: [Three releases in nine hours](https://dosaygo.com/blog/three-releases-in-nine-hours.html), on what broke in 21.0.0 and what `bbx start` does now, and [Open untrusted links without running the page on the analyst's laptop](https://dosaygo.com/blog/open-untrusted-links-away-from-the-analyst-laptop.html), a remote browser setup for phishing triage.

## Table of Contents

1. [Why BrowserBox?](#1-why-browserbox)
2. [Key Benefits](#2-key-benefits)
3. [Who Uses It](#3-who-uses-it)
4. [Real-World Use Cases](#4-real-world-use-cases)
5. [Core Features](#5-core-features)
6. [What's New in v20 & Freelang](#6-whats-new)
7. [See It In Action](#7-see-it-in-action)
8. [Supported Network Topologies](#8-supported-network-topologies)
9. [Platform Compatibility](#9-platform-compatibility)
10. [Install](#10-install)
11. [Quick Start](#11-quick-start)
12. [Documentation](#12-documentation)
13. [GitHub Actions](#13-github-actions)
14. [Cloud API](#14-cloud-api)
15. [Embed BrowserBox](#15-embed-browserbox)
16. [Advanced Usage](#16-advanced-usage)
17. [Flipbook Recording](#17-flipbook-recording)
18. [License Compliance & Privacy](#18-license-compliance--privacy)
19. [FAQ](#19-faq)
20. [Licensing](#20-licensing)
21. [Support](#21-support)
22. [About DOSAYGO](#22-about-dosaygo)

---

## 1. Why BrowserBox?

Move web browsing into infrastructure you control. With BrowserBox, remote websites execute on the host while users interact with a streamed view. This separates website execution from the endpoint and gives your team a central place to manage browsing policy, access, and sessions.

Deploy a **self-hosted remote browser** inside your network for access to internal applications, run isolated sessions for security work, or use the **Cloud API** when you want on-demand capacity without managing servers. The same browsing experience can also be embedded in your own application with [Hyper-Frame](https://www.hyper-frame.art).

[Evaluate BrowserBox on your infrastructure](https://browserbox.io/go/gh-browserbox-readme-why?to=evaluate) or [discuss an enterprise deployment](mailto:sales@dosaygo.com?subject=BrowserBox%20Enterprise%20Deployment).

## 2. Key Benefits

- **Reduce endpoint exposure.** Run untrusted web content on a remote host, with browser policy enforced in the session.
- **Simplify access.** Users open a login link in their existing browser; no endpoint agent or browser extension is required.
- **Keep browsing responsive.** Support for 60 FPS streaming, WebRTC transport, and WebSocket fallback. Actual performance depends on the host, workload, and network.
- **Choose where sessions run.** Deploy on your own Windows, macOS, or Linux systems, or purchase hosted browser minutes.
- **Build browser features into your product.** Embed a live session and control navigation, tabs, and capture through the Hyper-Frame API.
- **Manage concurrent users.** Linux Fleet pools let you run multiple isolated seats on one host, with capacity and health visible in the desktop app.

## 3. Who Uses It

| Team | What BrowserBox helps you do |
| :--- | :--- |
| Security and IT | Isolate browsing activity, investigate suspicious sites, and enforce session policy. |
| Enterprise operations | Give employees, contractors, and vendors browser access to internal web applications. |
| SaaS builders and integrators | Add interactive remote browsers to customer portals, workflows, and support tools. |
| Automation and QA | Automate browser workflows and let a person take over the same session when needed. |
| Healthcare, finance, and government | Apply browsing restrictions, data loss prevention controls, and policy logging within your deployment. |

## 4. Real-World Use Cases

### Enterprise: Secure Remote Browser Gateway

Place BrowserBox inside a protected network and give authorized users access to intranets, admin consoles, and business applications through a remote browser. Users can work from their existing devices while administrators control which sites and browser capabilities the session permits.

Manage clipboard access, uploads, downloads, printing, and developer tools through policy. Navigation allowlists and private-network restrictions let you tailor access to each workflow, while policy decision logs support review. [Talk to sales](mailto:sales@dosaygo.com?subject=BrowserBox%20Enterprise%20Demo) about seat capacity, deployment requirements, and support.

### SaaS: An Embedded Browser for Your Product

Use `<hyper-frame>` to put a live browser inside your application. Build guided onboarding, interactive demos, support sessions, or automation with human handoff. Use your own BrowserBox deployment or create paid cloud sessions through REST, then pass the session's login URL to the embedding component. [Explore the embedding API](https://www.hyper-frame.art).

### Home Lab: An Always-On Jump Browser

Run BrowserBox on a supported home server or virtual machine to reach router consoles, cameras, printers, and other internal web interfaces from one remote session. Choose a private overlay network or an authenticated HTTPS entry point, then use browsing policy to limit what the session can reach. Downloads stay on the host unless you enable a transfer to the client.

## 5. Core Features

- **Clientless remote browser isolation:** a full browser streamed to desktop and mobile browsers.
- **Native freelang runtime:** compiled executables for Windows, macOS, and Linux.
- **`bbx` CLI and desktop app:** manage sessions, policies, licenses, and connection modes.
- **Data loss prevention (DLP) controls:** manage clipboard, file transfer, printing, navigation, and other browser capabilities.
- **Linux Fleet:** run a pool of isolated browser seats on one host.
- **Hyper-Frame embedding:** control tabs, pages, capture, and policy-gated capabilities from your application.
- **Cloud browser API:** create and end ephemeral sessions using purchased minutes.
- **Session recording:** save browsing sessions as self-contained [flipbook sites](#17-flipbook-recording).
- **Remote audio:** supported on macOS and Linux. On Linux, `bbx start` runs its own PulseAudio; `bbx status` shows `Audio: Capture source available` when it is ready.
- **Flexible networking:** direct HTTPS, Cloudflare Tunnel, Tor, ZeroTier, and nginx.
- **Remote DevTools and document viewing:** inspect pages and view supported documents within the remote environment.

## 6. What's New

### Built with freelang

**BrowserBox v20 completes the rewrite of its production runtime in freelang**, formally named FreedomLang: DOSAYGO's systems language for compiling programs ahead of time directly to native machine code. BrowserBox's server services, streaming pipeline, browser policy, licensing, and process control now run as native code. You install the released executable without a separate application runtime or package manager to maintain. Earlier BrowserBox releases used Node.js; v20 replaced that runtime with native freelang.

Freelang is designed around explicit state, bounded resources, and clear ownership. Timeouts, disconnected peers, and unavailable resources are outcomes the program handles directly. BrowserBox applies that model to connection admission, frame delivery, and service shutdown, with explicit limits and cleanup paths. External components such as TLS and WebRTC adapters run in separate, version-locked processes called **sidecars**, communicating through validated protocols instead of sharing the application's memory. This keeps failures in those components outside the freelang heap and makes their interfaces independently testable.

For deployment teams, the result is native packaging across supported platforms, fewer application-runtime dependencies to manage, and a design that makes resource limits and failure handling explicit. Existing `bbx` commands, configuration, login links, Fleet deployments, and connection modes remain familiar. Chrome and the system tools required by your chosen features are installed or configured through the normal BrowserBox setup. [See the Freelang Builder's Kit](https://freelang.dev/go/gh-browserbox-readme?to=pricing).

### Desktop App and Operational Improvements

Open **`bbx gui`** to manage BrowserBox from the included desktop app. Start and stop sessions, select a connection mode, copy login links, and manage browser policy. On Linux, the Fleet dashboard shows seat capacity, routes, and health. The desktop app is in beta; the CLI provides the complete command interface.

<p align="center">
  <img src="readme-files/bbx-gui-desktop-app.png" alt="BrowserBox desktop app showing connected devices, a Cloudflare tunnel, and session management" width="960">
</p>

Recent releases also include structured CLI output (`bbx status --json` and `bbx --help-json`), atomic executable updates with a download mirror and GitHub fallback, and additional license-validation endpoints. See the [release notes](https://github.com/BrowserBox/BrowserBox/releases) and [current Customer Guide](./docs/CUSTOMER-GUIDE.pdf) for deployment details.

On macOS, the signed and notarized BrowserBox Passkeys helper enables website passkey authentication from a remote session using the local Mac's Secure Enclave and Touch ID. [Contact support for helper setup](mailto:api@browserbox.io?subject=BrowserBox%20Passkeys%20Setup).

---

## 7. See It In Action

<div align="center">
  <figure style="display: inline-block; margin: 10px;">
    <img width="600" alt="BrowserBox remote browser session displaying a web page" src="readme-files/bbx-secure-web-browsing.webp" />
    <figcaption>Secure Web Browsing</figcaption>
  </figure>
  <figure style="display: inline-block; margin: 10px;">
    <img width="600" alt="PDF document open in a BrowserBox remote browser session" src="readme-files/bbx-pdf-viewing.webp" />
    <figcaption>Remote PDF Viewing</figcaption>
  </figure>
  <figure style="display: inline-block; margin: 10px;">
    <img width="600" alt="Chrome DevTools inspecting a page in BrowserBox" src="readme-files/bbx-devtools.webp" />
    <figcaption>Remote Chrome DevTools</figcaption>
  </figure>
  <figure style="display: inline-block; margin: 10px;">
    <img width="600" alt="File upload workflow in a BrowserBox remote browser" src="readme-files/bbx-file-uploads.webp" />
    <figcaption>File Uploads</figcaption>
  </figure>
</div>


Try the [live browser demo](https://win9-5.com/demo) or explore the [Hyper-Frame console](https://www.hyper-frame.art/console).

---

## 8. Supported Network Topologies

Choose the connection mode that fits your deployment. BrowserBox includes commands for direct access and common tunnel configurations; each mode retains its own settings.

| Connection | How it works | Typical use |
| :--- | :--- | :--- |
| Direct HTTPS / WSS / WebRTC | Serve BrowserBox on your hostname with encrypted browser access. | Self-hosted production deployments. |
| Cloudflare Tunnel | `bbx cf-run` creates an HTTPS entry point through a Cloudflare tunnel. | Evaluations and access behind NAT. |
| Tor | `bbx tor-run` provides an onion service and routes browsing through Tor. | Workflows that require Tor connectivity. |
| ZeroTier | `bbx zt-run --network-id <id>` serves BrowserBox on a private overlay network. | Private team and home-lab access. |
| nginx | `bbx ng-start` places an nginx front end on port 443. | A standard HTTPS entry point in front of BrowserBox. |
| SSH port forwarding | Forward BrowserBox's service ports through an SSH connection. | Private administration and bastion access. |
| KRNL add-on | Interact with BrowserBox through an SSH terminal interface. | Browsing from a terminal without a graphical client. |
| Legacy HTTP | `bbx win9x-run` provides a compatible endpoint for older browsers. | Windows 9x-era clients on trusted networks. |

**Cloudflare fault, checked 2026-12-16:** new quick tunnels (`bbx cf-run`, `bbx cf-start`) can start normally and still give you an address that does not open for several minutes, or at all. Reports began on 2026-12-15 and Cloudflare's [issue 1835](https://github.com/cloudflare/cloudflared/issues/1835) is still open. Reinstalling BrowserBox will not fix this. If you have a domain name, you can use [your own nginx and certificate](https://docs.browserbox.io/setup/#reverse-proxy-and-http-backend) instead.

ZeroTier requires its client on the accessing device. KRNL terminal access is a separate add-on; SSH port forwarding carries the regular browser connection. Legacy HTTP traffic is unencrypted, so use a trusted network or an encrypted tunnel. For ports, certificates, and reverse proxies, see the [Customer Guide](./docs/CUSTOMER-GUIDE.pdf).

## 9. Platform Compatibility

| Host platform | BrowserBox support |
| :--- | :--- |
| Windows and Windows Server | One BrowserBox instance per machine; CLI, desktop app, policy, and connection modes. |
| macOS | Native builds for Apple silicon and Intel; desktop app and remote audio. |
| Linux | Debian, Ubuntu, RHEL, Rocky Linux, CentOS Stream, and NixOS; Fleet and remote audio. |
| LXC | Linux container deployments on compatible hosts. |

End users connect from modern desktop or mobile browsers. Legacy clients on Windows 95, 98, 2000, and NT can use `bbx win9x-run`; the server still runs on a supported modern host. Tails is not supported because Chrome cannot be installed.

<p align="center">
  <img src="readme-files/browserbox-running-in-windows-98-ie-5.jpg" alt="BrowserBox remote browser running in Internet Explorer 5 on a Windows 98 client" width="800">
</p>

[Download the latest release](https://github.com/BrowserBox/BrowserBox/releases/latest) or run `bbx update` to update an existing installation. If BrowserBox is running, run `bbx restart` afterwards: it stays on the old version until you do.

---

## 10. Install

### Container image

BrowserBox v21.1.10 is available for Linux AMD64 and ARM64 as `ghcr.io/browserbox/browserbox:21.1.10`. A valid license is required; see the product key note at the top of this page. View Securely for downloaded documents is not available in the image; the download dialog offers Direct Download only.

Update every BrowserBox host to v21.1.9 or later before 25 December 2026 at 07:52:13 UTC; after that time, older versions cannot start a session.


### Install on your platform

BrowserBox needs a licence key on every route below. Organisations can request a free 14-day evaluation through the link on each line (it opens the evaluation page).

| Platform | How to install | Evaluation |
| :--- | :--- | :--- |
| Docker (GHCR) | `docker pull ghcr.io/browserbox/browserbox:21.1.10`. A direct `docker run` also needs `--security-opt seccomp=<file>` with [chrome-seccomp.json](https://browserbox.io/docker/chrome-seccomp.json), because Docker's default profile blocks the two system calls Chromium's sandbox needs; without it the container exits with a message before reading the product key or using a licence seat (`bbx docker` applies it for you; [full steps](https://browserbox.io/guides/run-browserbox-in-docker)) | [Evaluate](https://browserbox.io/go/cat-ghcr?to=evaluate) |
| Homebrew | `brew install do-say-go/tap/browserbox` (macOS Apple Silicon and Linux) | [Evaluate](https://browserbox.io/go/cat-brew?to=evaluate) |
| Kubernetes (Helm) | `helm repo add browserbox https://browserbox.github.io/helm-charts` ([Artifact Hub](https://artifacthub.io/packages/helm/browserbox/browserbox), [chart source](https://github.com/BrowserBox/helm-charts)) | [Evaluate](https://browserbox.io/go/cat-helm?to=evaluate) |
| CapRover | One-Click Apps, pick BrowserBox ([app file](https://github.com/caprover/one-click-apps/blob/master/public/v5/apps/browserbox.yml)) | [Evaluate](https://browserbox.io/go/cat-caprover?to=evaluate) |
| DockSTARTer | Add the BrowserBox app ([template](https://github.com/GhostWriters/DockSTARTer-Templates/tree/main/.apps/browserbox)). The template pins 21.1.9, so set `BROWSERBOX__TAG='21.1.10'` before starting. In `.env.app.browserbox` set `LICENSE_KEY`, `BBX_TEST_AGREEMENT='true'` (after reading the terms) and four HTTPS hostnames in `BBX_SERVICE_HOSTS` | [Evaluate](https://browserbox.io/go/cat-dockstarter?to=evaluate) |
| Umbrel | Add the community store `https://github.com/BrowserBox/umbrel-app-store` | [Evaluate](https://browserbox.io/go/cat-umbrel?to=evaluate) |
| Runtipi | Add the app store `https://github.com/BrowserBox/runtipi-appstore` | [Evaluate](https://browserbox.io/go/cat-runtipi?to=evaluate) |
| Portainer | Set the App Templates URL to `https://raw.githubusercontent.com/BrowserBox/portainer-templates/main/templates.json` | [Evaluate](https://browserbox.io/go/cat-portainer?to=evaluate) |
| Arcane | In Arcane, Projects, Templates, Manage Registries, add `https://registry.getarcane.app/registry.json`; then pick BrowserBox in Browse Templates and Create Project ([template](https://github.com/getarcaneapp/templates/tree/main/templates/browserbox)). Before the first start, add a file named `chrome-seccomp.json` to the project in Arcane's file editor (contents of [chrome-seccomp.json](https://browserbox.io/docker/chrome-seccomp.json)), because Docker Compose reads it on the machine that creates the container and the start fails without it. Put your key in `LICENSE_KEY` in the project's `.env`, then press Up | [Evaluate](https://browserbox.io/go/arcane?to=evaluate) |
| Sealos | Deploy the [BrowserBox template](https://github.com/labring-actions/templates/tree/kb-0.9/template/browserbox) on Sealos Cloud | [Evaluate](https://browserbox.io/go/cat-sealos?to=evaluate) |
| TrueNAS SCALE | Apps (Community train), pick BrowserBox ([catalog](https://apps.truenas.com/catalog/browserbox_community/), [app source](https://github.com/truenas/apps/tree/master/trains/community/browserbox)) | [Evaluate](https://browserbox.io/go/cat-truenas?to=evaluate) |
| Unraid | Community Applications, pick BrowserBox ([template](https://github.com/BrowserBox/unraid-templates)) | [Evaluate](https://browserbox.io/go/cat-unraid?to=evaluate) |
| Windows (PowerShell Gallery) | `Install-Module BrowserBox-Installer` ([PowerShell Gallery](https://www.powershellgallery.com/packages/BrowserBox-Installer)) | [Evaluate](https://browserbox.io/go/pkg-psgallery?to=evaluate) |

On 2026-12-07 the Runtipi, Portainer and CasaOS entries were installed on real instances of those platforms, and the Umbrel entry was checked against Umbrel's own compose handling (not on umbrelOS itself). Those tests used a placeholder key, so no session with a real licence key was part of them. The Runtipi and Portainer stacks need four HTTPS hostnames behind a reverse proxy that forwards WebSockets.

Use the native installer for your platform. To activate BrowserBox, [start an evaluation](https://browserbox.io/go/gh-browserbox-readme-install?to=evaluate) or [buy a commercial license](https://browserbox.io/go/gh-browserbox-readme-install?to=pricing).

### Linux & macOS

```bash
curl --proto '=https' --tlsv1.2 -fsSLO https://browserbox.io/install.sh && bash install.sh
```

**Firewall:** BrowserBox preserves active `ufw` state on Linux during installation, startup, and `bbx stop` (v21.1.0+; prior v21.0.3 `bbx stop` disabled `ufw`).

### Windows

```powershell
irm https://browserbox.io/install.ps1 | iex
```

For a non-interactive install (no terminal to answer the terms prompt), also set `BBX_TEST_AGREEMENT=true`. It tells the installer that you accept the terms at https://dosaygo.com/terms.txt, so set it only if you do.

For non-interactive full installs, set `BBX_INSTALL_HOSTNAME` and `BBX_INSTALL_EMAIL`. Legacy install aliases `BBX_HOSTNAME`, `BBX_EMAIL`, and `EMAIL` remain supported for compatibility.

### Updates and Mirrors

`bbx update` and background downloads use **`dl.getbrowserbox.com`**, with GitHub Releases as the fallback. Downloads are verified against the signed release manifest before installation. The first-time installers above download from GitHub Releases.

Set `BBX_NO_CDN=1` to download directly from GitHub, or set `BBX_ASSET_BASE` to your own mirror using the layout `<base>/<tag>/<asset>`.

#### What runs on Windows

A Windows install runs one BrowserBox instance per machine. Alongside setup, start, stop, status, licensing and policy, `bbx` on Windows offers:

| Command | What it does |
| :--- | :--- |
| `bbx cf-start` | A public HTTPS link through a Cloudflare quick tunnel, with no Cloudflare account |
| `bbx tor-start` | A Tor onion service, and browsing routed through Tor |
| `bbx zt-start --network-id <id>` | BrowserBox served on your private ZeroTier network |
| `bbx ng-start` | nginx in front of BrowserBox on port 443 |
| `bbx win9x-start` | A plain HTTP link for Windows 9x-era clients |
| `bbx restart` | Restart the same way it was last started |
| `bbx logs` | Service state, and the logs of each service and tunnel |
| `bbx use-chrome <version>` | Pin a Chrome for Testing build, or install stable Chrome |
| `bbx activate`, `bbx vacancy` | Buy seats, and check seat availability |

Connection commands install cloudflared, Tor, ZeroTier, or nginx when needed. Installing ZeroTier requires an elevated PowerShell session.

Remote audio and the multi-user commands (`bbx fleet`, `start-as`, `stop-user`) are not available on Windows. Use Linux for Fleet deployments.

## 11. Quick Start

After installing the CLI, activate with the product key from your license email and start your first session:

```bash
bbx install
bbx certify YOUR_PRODUCT_KEY
bbx setup
bbx run
```

Open the login link printed by `bbx`. Use `bbx gui` for the desktop app, `bbx status` to check a running session, and `bbx stop` to stop it. For a guided setup, see the [BrowserBox documentation](https://docs.browserbox.io/).

## 12. Documentation

- [Online documentation](https://docs.browserbox.io/): installation, first session, policy, embedding, and deployment guides.
- [Current Customer Guide PDF](./docs/CUSTOMER-GUIDE.pdf): a printable reference covering configuration, reverse proxies, Fleet, licensing, and environment variables. Earlier editions are kept in [`docs/`](./docs).
- [Release notes and downloads](https://github.com/BrowserBox/BrowserBox/releases): published binaries and version history.
- [Hyper-Frame](https://www.hyper-frame.art): embedding API and live console.
- [Cloud API reference](https://win9-5.com/api/): session creation, routing, lifecycle, and minute balances.

### Guides

Read guides on comparing, deploying, and using BrowserBox.

Browse the [all guides index](https://browserbox.io/guides), or view guides by language: [Deutsch](https://browserbox.io/de/) | [Espa&#241;ol](https://browserbox.io/es/) | [Fran&#231;ais](https://browserbox.io/fr/) | [&#26085;&#26412;&#35486;](https://browserbox.io/ja/) | [&#54620;&#44397;&#50612;](https://browserbox.io/ko/) | [&#32321;&#39636;&#20013;&#25991;](https://browserbox.io/zh-hant-tw/).

**Compare**

- [Self-hosted Kasm Workspaces alternative for browser isolation](https://browserbox.io/guides/kasm-workspaces-alternative)
- [Kasm Workspaces&#12398;&#20195;&#26367;: &#12502;&#12521;&#12454;&#12470;&#20998;&#38626;&#12434;&#12475;&#12523;&#12501;&#12507;&#12473;&#12488;&#12377;&#12427;](https://browserbox.io/ja/guides/kasm-workspaces-alternative)
- [Kasm Workspaces Alternative: Browser-Isolation selbst hosten](https://browserbox.io/de/guides/kasm-workspaces-alternative)
- [Self-hosted alternative to cloud remote browser isolation services](https://browserbox.io/guides/self-hosted-vs-cloud-rbi)
- [Open-source vs commercial remote browser isolation](https://browserbox.io/guides/open-source-browser-isolation-comparison)
- [Remote browser isolation cost per seat: what buyers actually pay](https://browserbox.io/guides/remote-browser-isolation-cost-per-seat)
- [Authentic8 Silo alternative: when a self-hosted browser makes sense](https://browserbox.io/guides/authentic8-silo-alternative-self-hosted)
- [Menlo Security alternative: when a self-hosted browser fits](https://browserbox.io/guides/menlo-security-alternative-self-hosted)
- [Zscaler Browser Isolation alternative: a self-hosted comparison](https://browserbox.io/guides/zscaler-browser-isolation-alternative-self-hosted)
- [Cloudflare Browser Isolation alternative: a self-hosted comparison](https://browserbox.io/guides/cloudflare-browser-isolation-alternative-self-hosted)
- [Enterprise browser vs remote browser isolation: where should web code run?](https://browserbox.io/guides/enterprise-browser-vs-remote-browser-isolation)
- [Kasm Workspaces &#45824;&#50504;: &#51088;&#52404; &#54840;&#49828;&#54021; &#48652;&#46972;&#50864;&#51200; &#44201;&#47532; &#48708;&#44368;](https://browserbox.io/ko/guides/kasm-workspaces-alternative)
- [Kasm Workspaces &#26367;&#20195;&#26041;&#26696;&#65306;&#33258;&#26550;&#36960;&#31471;&#28687;&#35261;&#22120;&#38548;&#38626;&#27604;&#36611;](https://browserbox.io/zh-hant-tw/guides/kasm-workspaces-alternative)
- [&#12475;&#12523;&#12501;&#12507;&#12473;&#12488;&#22411;&#12522;&#12514;&#12540;&#12488;&#12502;&#12521;&#12454;&#12470;&#20998;&#38626;: &#12463;&#12521;&#12454;&#12489;&#22411;RBI&#12392;&#12398;&#27604;&#36611;](https://browserbox.io/ja/guides/self-hosted-vs-cloud-rbi)
- [Selbst gehostete Alternative zu Remote Browser Isolation aus der Cloud](https://browserbox.io/de/guides/self-hosted-vs-cloud-rbi)
- [&#51088;&#52404; &#54840;&#49828;&#54021;&#44284; &#53364;&#46972;&#50864;&#46300; &#50896;&#44201; &#48652;&#46972;&#50864;&#51200; &#44201;&#47532;(RBI) &#48708;&#44368;](https://browserbox.io/ko/guides/self-hosted-vs-cloud-rbi)
- [&#22320;&#31471;&#33258;&#26550;&#33287;&#38642;&#31471;&#36960;&#31471;&#28687;&#35261;&#22120;&#38548;&#38626;&#65288;RBI&#65289;&#27604;&#36611;](https://browserbox.io/zh-hant-tw/guides/self-hosted-vs-cloud-rbi)
- [&#12522;&#12514;&#12540;&#12488;&#12502;&#12521;&#12454;&#12470;&#20998;&#38626;&#12398;&#27604;&#36611;: &#12458;&#12540;&#12503;&#12531;&#12477;&#12540;&#12473;&#12392;&#21830;&#29992;&#35069;&#21697;](https://browserbox.io/ja/guides/open-source-browser-isolation-comparison)
- [Remote Browser Isolation: Open Source und kommerzielle L&#246;sungen im Vergleich](https://browserbox.io/de/guides/open-source-browser-isolation-comparison)
- [Alternative auto-h&#233;berg&#233;e &#224; Kasm Workspaces pour isoler le navigateur](https://browserbox.io/fr/guides/kasm-workspaces-alternative)
- [Alternativa autoalojada a Kasm Workspaces para aislar el navegador](https://browserbox.io/es/guides/kasm-workspaces-alternative)
- [&#12522;&#12514;&#12540;&#12488;&#12502;&#12521;&#12454;&#12470;&#20998;&#38626;&#65288;RBI&#65289;&#12398;1&#12471;&#12540;&#12488;&#12354;&#12383;&#12426;&#36027;&#29992;: &#23455;&#38555;&#12398;&#23566;&#20837;&#32207;&#38989;&#12434;&#27604;&#36611;&#12377;&#12427;](https://browserbox.io/ja/guides/remote-browser-isolation-cost-per-seat)
- [Authentic8 Silo&#12398;&#20195;&#26367;: &#12475;&#12523;&#12501;&#12507;&#12473;&#12488;&#22411;&#20998;&#38626;&#12502;&#12521;&#12454;&#12470;&#12364;&#36969;&#12377;&#12427;&#22580;&#21512;](https://browserbox.io/ja/guides/authentic8-silo-alternative-self-hosted)
- [Remote Browser Isolation: Kosten pro Lizenzplatz richtig vergleichen](https://browserbox.io/de/guides/remote-browser-isolation-cost-per-seat)
- [Authentic8 Silo Alternative: Wann sich ein selbst gehosteter Browser eignet](https://browserbox.io/de/guides/authentic8-silo-alternative-self-hosted)
- [&#50896;&#44201; &#48652;&#46972;&#50864;&#51200; &#44201;&#47532;(RBI) &#51340;&#49437;&#45817; &#48708;&#50857;: &#44277;&#44060; &#44032;&#44201;&#44284; &#49892;&#51228; &#50868;&#50689;&#48708; &#48708;&#44368;](https://browserbox.io/ko/guides/remote-browser-isolation-cost-per-seat)
- [Menlo Security &#45824;&#50504;: &#51088;&#52404; &#54840;&#49828;&#54021; &#50896;&#44201; &#48652;&#46972;&#50864;&#51200; &#44201;&#47532;(RBI)&#44032; &#51201;&#54633;&#54620; &#44221;&#50864;](https://browserbox.io/ko/guides/menlo-security-alternative-self-hosted)
- [&#36960;&#31471;&#28687;&#35261;&#22120;&#38548;&#38626;&#65288;RBI&#65289;&#27599;&#24109;&#25104;&#26412;&#65306;&#25480;&#27402;&#20729;&#26684;&#33287;&#23526;&#38555;&#32173;&#36939;&#36027;&#29992;](https://browserbox.io/zh-hant-tw/guides/remote-browser-isolation-cost-per-seat)
- [Menlo Security &#26367;&#20195;&#26041;&#26696;&#65306;&#20309;&#26178;&#36969;&#21512;&#22320;&#31471;&#33258;&#26550;&#36960;&#31471;&#28687;&#35261;&#22120;&#38548;&#38626;&#65288;RBI&#65289;](https://browserbox.io/zh-hant-tw/guides/menlo-security-alternative-self-hosted)
- [Co&#251;t par poste de l'isolation de navigateur &#224; distance (RBI) : ce que paient r&#233;ellement les organisations](https://browserbox.io/fr/guides/remote-browser-isolation-cost-per-seat)
- [Precio del aislamiento remoto del navegador (RBI) por puesto: qu&#233; pagan realmente las organizaciones](https://browserbox.io/es/guides/remote-browser-isolation-cost-per-seat)
- [Menlo Security&#12398;&#20195;&#26367;: &#12475;&#12523;&#12501;&#12507;&#12473;&#12488;&#22411;&#12522;&#12514;&#12540;&#12488;&#12502;&#12521;&#12454;&#12470;&#20998;&#38626;&#12364;&#36969;&#12377;&#12427;&#22580;&#21512;](https://browserbox.io/ja/guides/menlo-security-alternative-self-hosted)
- [Cloudflare Browser Isolation&#12398;&#20195;&#26367;: &#12475;&#12523;&#12501;&#12507;&#12473;&#12488;&#22411;&#12522;&#12514;&#12540;&#12488;&#12502;&#12521;&#12454;&#12470;&#20998;&#38626;&#12392;&#12398;&#27604;&#36611;](https://browserbox.io/ja/guides/cloudflare-browser-isolation-alternative-self-hosted)
- [Menlo Security Alternative: Wann sich ein selbst gehosteter Remote-Browser eignet](https://browserbox.io/de/guides/menlo-security-alternative-self-hosted)
- [Cloudflare Browser Isolation Alternative: Vergleich mit Eigenbetrieb](https://browserbox.io/de/guides/cloudflare-browser-isolation-alternative-self-hosted)
- [Alternative &#224; Authentic8 Silo : quand choisir un navigateur auto-h&#233;berg&#233;](https://browserbox.io/fr/guides/authentic8-silo-alternative-self-hosted)
- [Alternativa a Authentic8 Silo: cu&#225;ndo conviene un navegador autoalojado](https://browserbox.io/es/guides/authentic8-silo-alternative-self-hosted)
- [Isolation de navigateur &#224; distance (RBI) : auto-h&#233;bergement ou service cloud ?](https://browserbox.io/fr/guides/self-hosted-vs-cloud-rbi)
- [Aislamiento remoto del navegador (RBI): autoalojado o servicio cloud](https://browserbox.io/es/guides/self-hosted-vs-cloud-rbi)
- [Island enterprise browser alternative: when to run the browser on your own host](https://browserbox.io/guides/island-enterprise-browser-alternative)
- [Zscaler Browser Isolation Alternative: selbst gehostet im Vergleich](https://browserbox.io/de/guides/zscaler-browser-isolation-alternative-self-hosted)
- [Alternativa a Zscaler Browser Isolation: comparaci&#243;n con un despliegue autoalojado](https://browserbox.io/es/guides/zscaler-browser-isolation-alternative-self-hosted)
- [Alternative &#224; Zscaler Browser Isolation : comparaison avec un d&#233;ploiement auto-h&#233;berg&#233;](https://browserbox.io/fr/guides/zscaler-browser-isolation-alternative-self-hosted)
- [Zscaler Browser Isolation&#12398;&#20195;&#26367;: &#12475;&#12523;&#12501;&#12507;&#12473;&#12488;&#22411;&#12398;&#27604;&#36611;](https://browserbox.io/ja/guides/zscaler-browser-isolation-alternative-self-hosted)
- [Zscaler Browser Isolation &#45824;&#50504;: &#51088;&#52404; &#54840;&#49828;&#54021; &#48708;&#44368;](https://browserbox.io/ko/guides/zscaler-browser-isolation-alternative-self-hosted)
- [Zscaler Browser Isolation &#26367;&#20195;&#26041;&#26696;&#65306;&#22320;&#31471;&#33258;&#26550;&#27604;&#36611;](https://browserbox.io/zh-hant-tw/guides/zscaler-browser-isolation-alternative-self-hosted)

**Deploy**

- [On-premise remote browser isolation without a cloud RBI vendor](https://browserbox.io/guides/on-premise-remote-browser-isolation)
- [&#12458;&#12531;&#12503;&#12524;&#12511;&#12473;&#12391;&#12398;&#12522;&#12514;&#12540;&#12488;&#12502;&#12521;&#12454;&#12470;&#20998;&#38626;: &#12463;&#12521;&#12454;&#12489;RBI&#12395;&#20381;&#23384;&#12375;&#12394;&#12356;&#27083;&#25104;](https://browserbox.io/ja/guides/on-premise-remote-browser-isolation)
- [Remote Browser Isolation selbst gehostet und On-Premises betreiben](https://browserbox.io/de/guides/on-premise-remote-browser-isolation)
- [Run browser agents on your own server: Grip locally, BrowserBox for isolated remote seats](https://browserbox.io/guides/run-browser-agents-own-server)
- [Run BrowserBox in Docker: image, network and deployment checks](https://browserbox.io/guides/run-browserbox-in-docker)
- [&#50728;&#54532;&#47112;&#48120;&#49828; &#50896;&#44201; &#48652;&#46972;&#50864;&#51200; &#44201;&#47532;(RBI): &#53364;&#46972;&#50864;&#46300; RBI &#50630;&#51060; &#51088;&#52404; &#51064;&#54532;&#46972;&#50640;&#49436; &#50868;&#50689;&#54616;&#44592;](https://browserbox.io/ko/guides/on-premise-remote-browser-isolation)
- [&#22320;&#31471;&#37096;&#32626;&#36960;&#31471;&#28687;&#35261;&#22120;&#38548;&#38626;&#65288;RBI&#65289;&#65306;&#19981;&#20381;&#36084;&#38642;&#31471; RBI &#20379;&#25033;&#21830;](https://browserbox.io/zh-hant-tw/guides/on-premise-remote-browser-isolation)
- [Isolation de navigateur &#224; distance sur site, sans fournisseur RBI cloud](https://browserbox.io/fr/guides/on-premise-remote-browser-isolation)
- [Aislamiento remoto del navegador en infraestructura propia, sin proveedor RBI en la nube](https://browserbox.io/es/guides/on-premise-remote-browser-isolation)
- [On-premise remote browser isolation on a restricted-egress private network](https://browserbox.io/guides/restricted-egress-private-network-rbi)
- [Zero trust web access with no endpoint agent: a login link into a browser you host](https://browserbox.io/guides/zero-trust-clientless-browser-access)
- [BrowserBox in Docker betreiben: Image, Netzwerk und Pr&#252;fung](https://browserbox.io/de/guides/run-browserbox-in-docker)
- [Ejecutar BrowserBox en Docker: imagen, red y comprobaciones de despliegue](https://browserbox.io/es/guides/run-browserbox-in-docker)
- [Ex&#233;cuter BrowserBox dans Docker : image, r&#233;seau et v&#233;rifications de d&#233;ploiement](https://browserbox.io/fr/guides/run-browserbox-in-docker)
- [Docker&#12391;BrowserBox&#12434;&#21205;&#12363;&#12377;: &#12452;&#12513;&#12540;&#12472;&#12289;&#12493;&#12483;&#12488;&#12527;&#12540;&#12463;&#12289;&#23566;&#20837;&#26178;&#12398;&#30906;&#35469;](https://browserbox.io/ja/guides/run-browserbox-in-docker)
- [Docker&#50640;&#49436; BrowserBox &#49892;&#54665;: &#51060;&#48120;&#51648;, &#45348;&#53944;&#50892;&#53356;, &#48176;&#54252; &#51216;&#44160;](https://browserbox.io/ko/guides/run-browserbox-in-docker)
- [&#22312; Docker &#20013;&#22519;&#34892; BrowserBox&#65306;&#26144;&#20687;&#27284;&#12289;&#32178;&#36335;&#33287;&#37096;&#32626;&#27298;&#26597;](https://browserbox.io/zh-hant-tw/guides/run-browserbox-in-docker)

**Use cases**

- [Give contractors access to internal web apps without VPN or a managed laptop](https://browserbox.io/guides/contractor-internal-web-app-access)
- [Isolated web browsing for healthcare clinics and contractors](https://browserbox.io/guides/healthcare-isolated-browsing)
- [Remote browser isolation for law firms and legal investigators](https://browserbox.io/guides/legal-browser-isolation)
- [Replace VDI for web-only apps with remote browser isolation](https://browserbox.io/guides/remote-browser-vdi-web-apps)
- [Embed a remote Chromium browser in your SaaS app](https://browserbox.io/guides/embed-remote-chromium-saas)
- [How IT and SOC teams open a suspicious link safely](https://browserbox.io/guides/open-suspicious-link-safely)
- [Isolate access to admin consoles and internal dashboards](https://browserbox.io/guides/isolate-admin-consoles-internal-dashboards)
- [Give unmanaged or BYOD devices access to internal web apps without a VPN](https://browserbox.io/guides/byod-internal-web-apps-without-vpn)
- [Remote browser isolation for MSPs: separate clients, policies and operations](https://browserbox.io/guides/remote-browser-isolation-for-msps)
- [Browser isolation for banks and payment teams](https://browserbox.io/guides/browser-isolation-banks-payment-teams)
- [Opening sources safely in a newsroom](https://browserbox.io/guides/opening-sources-safely-newsroom)
- [&#22806;&#37096;&#22996;&#35351;&#20808;&#12395;VPN&#12420;&#31649;&#29702;&#23550;&#35937;PC&#12394;&#12375;&#12391;&#31038;&#20869;Web&#12450;&#12503;&#12522;&#12408;&#12398;&#12450;&#12463;&#12475;&#12473;&#12434;&#25552;&#20379;&#12377;&#12427;](https://browserbox.io/ja/guides/contractor-internal-web-app-access)
- [Externen Mitarbeitern Zugriff auf interne Webanwendungen ohne VPN oder verwalteten Laptop erm&#246;glichen](https://browserbox.io/de/guides/contractor-internal-web-app-access)
- [VPN&#51060;&#45208; &#54924;&#49324; &#44288;&#47532; &#45432;&#53944;&#48513; &#50630;&#51060; &#50808;&#48512; &#44228;&#50557;&#51088;&#50640;&#44172; &#45236;&#48512; &#50937; &#50545; &#51217;&#44540; &#51228;&#44277;](https://browserbox.io/ko/guides/contractor-internal-web-app-access)
- [&#20813; VPN &#25110;&#20844;&#21496;&#21463;&#31649;&#31558;&#38651;&#65306;&#35731;&#22996;&#22806;&#33287;&#22806;&#21253;&#20154;&#21729;&#23384;&#21462;&#20839;&#37096;&#32178;&#38913;&#25033;&#29992;&#31243;&#24335;](https://browserbox.io/zh-hant-tw/guides/contractor-internal-web-app-access)
- [Web&#23554;&#29992;&#12450;&#12503;&#12522;&#12398;VDI&#20195;&#26367;: &#12522;&#12514;&#12540;&#12488;&#12502;&#12521;&#12454;&#12470;&#20998;&#38626;&#12408;&#12398;&#31227;&#34892;](https://browserbox.io/ja/guides/remote-browser-vdi-web-apps)
- [VDI-Alternative f&#252;r reine Webanwendungen: Remote Browser Isolation](https://browserbox.io/de/guides/remote-browser-vdi-web-apps)
- [On-premise remote browser isolation for government and public sector](https://browserbox.io/guides/government-on-premise-browser-isolation)
- [An isolated browser for kiosks and shared terminals](https://browserbox.io/guides/kiosk-shared-terminal-browser-isolation)
- [An isolated browser for OSINT and threat-intelligence work](https://browserbox.io/guides/osint-isolated-browser)
- [Browser isolation for universities and higher education](https://browserbox.io/guides/university-education-browser-isolation)
- [Web app data-leak controls: clipboard, download and upload in a remote browser](https://browserbox.io/guides/web-app-dlp-isolation)
- [Einen entfernten Chromium-Browser in eine SaaS-Anwendung einbetten](https://browserbox.io/de/guides/embed-remote-chromium-saas)
- [Remote Browser Isolation f&#252;r Kanzleien und juristische Ermittlungen](https://browserbox.io/de/guides/legal-browser-isolation)
- [Incrustar un navegador Chromium remoto en su aplicaci&#243;n SaaS](https://browserbox.io/es/guides/embed-remote-chromium-saas)
- [Aislamiento remoto del navegador para despachos jur&#237;dicos e investigadores legales](https://browserbox.io/es/guides/legal-browser-isolation)
- [Int&#233;grer un navigateur Chromium distant dans votre application SaaS](https://browserbox.io/fr/guides/embed-remote-chromium-saas)
- [Isolation de navigateur &#224; distance pour cabinets juridiques et enqu&#234;teurs](https://browserbox.io/fr/guides/legal-browser-isolation)
- [SaaS&#12450;&#12503;&#12522;&#12395;&#12522;&#12514;&#12540;&#12488;Chromium&#12502;&#12521;&#12454;&#12470;&#12434;&#22475;&#12417;&#36796;&#12416;](https://browserbox.io/ja/guides/embed-remote-chromium-saas)
- [&#27861;&#24459;&#20107;&#21209;&#25152;&#12392;&#27861;&#21209;&#35519;&#26619;&#25285;&#24403;&#32773;&#12398;&#12383;&#12417;&#12398;&#12522;&#12514;&#12540;&#12488;&#12502;&#12521;&#12454;&#12470;&#20998;&#38626;](https://browserbox.io/ja/guides/legal-browser-isolation)
- [SaaS &#50545;&#50640; &#50896;&#44201; Chromium &#48652;&#46972;&#50864;&#51200; &#51076;&#48288;&#46300;&#54616;&#44592;](https://browserbox.io/ko/guides/embed-remote-chromium-saas)
- [&#47196;&#54156;&#44284; &#48277;&#47456; &#51312;&#49324; &#45812;&#45817;&#51088;&#47484; &#50948;&#54620; &#50896;&#44201; &#48652;&#46972;&#50864;&#51200; &#44201;&#47532;](https://browserbox.io/ko/guides/legal-browser-isolation)
- [&#22312; SaaS &#25033;&#29992;&#31243;&#24335;&#20013;&#23884;&#20837;&#36960;&#31471; Chromium &#28687;&#35261;&#22120;](https://browserbox.io/zh-hant-tw/guides/embed-remote-chromium-saas)
- [&#27861;&#24459;&#20107;&#21209;&#25152;&#33287;&#27861;&#21209;&#35519;&#26597;&#30340;&#36960;&#31471;&#28687;&#35261;&#22120;&#38548;&#38626;&#25351;&#21335;](https://browserbox.io/zh-hant-tw/guides/legal-browser-isolation)
- [Browser isolation for PCI DSS call centres taking card payments](https://browserbox.io/guides/pci-dss-call-centre-browser-isolation)
- [What isolating the browser does and does not stop: phishing, drive-by downloads and ransomware](https://browserbox.io/guides/phishing-ransomware-browser-isolation)
- [Record a browser session for audit or evidence on your own server](https://browserbox.io/guides/record-browser-session-audit-evidence)
- [A disposable browser for SOC analysts who open live malicious links](https://browserbox.io/guides/soc-analyst-browser-for-malicious-links)
- [Investigate scam and counterfeit sites without exposing your office](https://browserbox.io/guides/investigate-scam-website-safely-isolated-browser)
- [Open .onion sites from a remote browser on a host you run, routed through Tor](https://browserbox.io/guides/open-onion-sites-isolated-remote-browser)
- [Reach plant-floor web consoles from one remote browser, without routing a laptop onto the plant network](https://browserbox.io/guides/remote-browser-access-plant-floor-web-consoles)

---

## 13. GitHub Actions

Launch BrowserBox directly on a GitHub Actions runner with [BrowserBox/browserbox-action](https://github.com/BrowserBox/browserbox-action).

- Supports `tunnel: none`, `cloudflare`, and `tor`
- Defaults to a minimal runner footprint with `BBX_MINIMAL_MODE=true`
- Disables update checks during runner launches with `BBX_NO_UPDATE=true`
- Requires a BrowserBox license key ([evaluation](https://browserbox.io/go/gh-browserbox-readme-actions?to=evaluate) or [purchase](https://browserbox.io/go/gh-browserbox-readme-actions?to=pricing))

```yaml
jobs:
  browserbox:
    runs-on: ubuntu-latest
    steps:
      - name: Launch BrowserBox
        id: browserbox
        uses: BrowserBox/browserbox-action@v1
        with:
          license-key: ${{ secrets.BROWSERBOX_LICENSE_KEY }}
          tunnel: cloudflare

      - name: Print login link
        run: echo "${{ steps.browserbox.outputs.login-link }}"
```

## 14. Cloud API

Create on-demand cloud browser sessions without managing a server. [Purchase browser minutes](https://win9-5.com/pricing/), then create a session with your API key and a routing region:

```bash
curl -X POST https://win9-5.com/api/v1/sessions \
  -H "Authorization: Bearer YOUR_API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"minutes": 15, "region": "na-east"}'
```

The response includes a `login_url` for opening or embedding the session. To embed it on your own site, include your site's origin in `allowedEmbeddingOrigins` when creating the paid session. See the [Cloud API reference](https://win9-5.com/api/) for routing choices, access rules, and session management.

## 15. Embed BrowserBox

Add a live remote browser to your site with [Hyper-Frame](https://www.hyper-frame.art). Load the component, then set `login-link` to the complete URL returned by your BrowserBox deployment or the Cloud API:

```html
<script src="https://www.hyper-frame.art/hyper-frame.js" type="module"></script>
<hyper-frame
  login-link="https://your-instance.com/login?token=YOUR_SESSION_TOKEN"
  width="1024"
  height="768">
</hyper-frame>
```

Control navigation through the component's JavaScript API:

```js
const bbx = document.querySelector('hyper-frame');
await bbx.whenReady();
await bbx.page.navigate('https://example.com');
```

The API also exposes tabs, capture, augmentation, selection, and policy-gated capabilities. Allow your embedding origin in the session configuration before connecting. [Try the live console](https://www.hyper-frame.art/console) to explore the API.

[Watch the 54-second embedding demo](https://www.youtube.com/watch?v=z6yGI-tiXqU) to see a live page in `<hyper-frame>` alongside a regular iframe. To test an embedded browser with one of your apps, [request an organization evaluation](https://browserbox.io/go/gh-browserbox-readme?to=evaluate#free).

## 16. Advanced Usage

- **Secure document viewing:** view supported documents in the remote environment without transferring the original file to the client (Linux only).
- **Remote DevTools:** inspect the remote page with Chrome DevTools, subject to your browsing policy.
- **Tor and SSH tunneling:** use `bbx tor-run` for Tor connectivity or SSH forwarding for a private route to BrowserBox.
- **Managed browsing policy:** configure allowed sites and browser capabilities for your workflow; consult the Customer Guide for policy profiles and enforcement details.

---

## 17. Flipbook Recording

BrowserBox can record a browsing session as a **flipbook**: a self-contained static site with an interactive viewer. Use recordings for support handoffs, walkthroughs, and session review. Frames come from the existing screencast pipeline.

Recordings stay local by default in v21.1.0+. Publishing to Cloudflare Pages requires explicit opt-in and publishes the entire flipbook directory, including earlier recordings. If you recorded flipbooks on v21.0.3 or earlier, upgrade to v21.1.2 and check your Cloudflare Pages projects for unintended deployments.

### Quick Start

```bash
# Enable recording during setup
bbx setup --flipbook-record ~/my-recording --flipbook-description "Demo walkthrough"

# Run BrowserBox normally
bbx run

# Stop compiles the local flipbook site without publishing
bbx stop
```

### How It Works

1. `bbx setup --flipbook-record <dir>` enables recording by writing `BBX_FLIPBOOK_DIR` to the BrowserBox config.
2. During recording, screencast frames are saved as JPEG images with JSON metadata.
3. On `bbx stop`, BrowserBox finalizes the recording and generates the flipbook site.
4. Finalization stays local unless you explicitly opt in to publish to Cloudflare Pages.

### Publishing to Cloudflare Pages (opt-in)

Install and authenticate [Cloudflare Wrangler](https://developers.cloudflare.com/workers/wrangler/) yourself, then use one of the following. Each publishes the entire directory, including earlier recordings. If Wrangler is absent, BrowserBox will not install it or deploy.

```bash
npm install -g wrangler
wrangler login
bbx stop --deploy-flipbook
# Or publish an existing directory:
bbx flipbook-deploy ~/my-recording
# Or opt in for a stop via the environment:
BBX_FLIPBOOK_DEPLOY_CF=1 bbx stop
```

### Output

Each recording produces a timestamped directory:

```
~/my-recording/
  2026-04-14T02-25-00-000Z--2026-04-14T02-30-00-000Z/
    site/
      index.html        # self-contained viewer
      manifest.json     # flipbook v1 manifest
      pages/            # sequential JPEG frames (000000.jpg, 000001.jpg, ...)
      assets/           # viewer.css, viewer.js, sw.js
      meta/             # provenance.json with full per-frame metadata
```

Multiple runs to the same directory produce separate timestamped subdirectories — each is a standalone flipbook site that can be served with any static file server or deployed to any hosting platform.

### Options

| Flag | Description |
|------|-------------|
| `--flipbook-record <dir>` | Enable recording. Compiled flipbook sites are written here. |
| `--flipbook-description <text>` | Optional description embedded in the manifest and provenance metadata. |

## 18. License Compliance & Privacy

BrowserBox requires a valid license for commercial, non-commercial, development, and evaluation use. See [LICENSE.md](LICENSE.md) for the license terms, and the [Privacy Policy](https://dosaygo.com/privacy.txt.html) for information about data handling.

### Source Availability

This repository distributes BrowserBox releases and public documentation. Current product source is private and proprietary; BrowserBox is not open source. Legacy source was removed from this repository in March 2026 after the migration to binary distribution. Historical forks do not include the current product's fixes and features, and their availability does not grant permission to use or redistribute them. See [LICENSE.md](LICENSE.md) and [TRADEMARK.md](TRADEMARK.md) for the applicable terms.

Qualifying enterprise customers can request source access for due diligence. [Contact sales](mailto:sales@dosaygo.com?subject=BrowserBox%20Source%20Access) to discuss eligibility and terms.

## 19. FAQ

**What is remote browser isolation?**

Remote browser isolation runs websites in a browser on a separate host and sends a rendered view to the user. BrowserBox uses this approach to separate website execution from endpoint devices while providing interactive browsing and centralized policy controls.

**Can I self-host BrowserBox?**

Yes. Install it on a supported Windows, macOS, or Linux host. Linux Fleet supports multiple isolated seats on one machine. The Cloud API is available when you prefer hosted sessions.

**What is BrowserBox written in?**

As of v20, BrowserBox's production runtime is written entirely in freelang and compiled to native executables. See [Built with freelang](#built-with-freelang) for the architecture and deployment benefits.

**Do users need to install anything?**

For standard web access, users open a login link in a modern browser. Optional workflows such as ZeroTier access, KRNL terminal browsing, and macOS passkeys use their respective clients or helpers.

**Can I evaluate it before purchasing an annual license?**

Yes. Validated organizations can apply for a free 14-day evaluation with a work email (reviewed). Eligible company domains can start a [$5 instant 14-day evaluation](https://browserbox.io/go/gh-browserbox-readme-faq?to=evaluate) with 2 concurrent sessions and a $5 discount code toward a commercial license. With any email you can buy a 7-day evaluation at $29 per seat, up to 10 seats. For some orders, a photo ID check through Stripe or manual review is required before the key is issued. The evaluation fee is refunded after a commercial license payment succeeds; otherwise all sales are final. You can also explore the [hosted demo](https://win9-5.com/demo).

**What do I receive when I purchase?**

A product key, access to platform binaries, updates, documentation, and support under your license terms. Contact sales for volume pricing, enterprise support, or source-access requirements.

**How should I evaluate BrowserBox against other RBI products?**

Compare where sessions can run, whether users need endpoint software, which policies you can enforce, and how the browser integrates with your applications. Test your real sites, network conditions, and concurrent-seat requirements during the evaluation.

**How do I add seats or discuss enterprise terms?**

Email [sales@dosaygo.com](mailto:sales@dosaygo.com). The team can help with additional seats, multi-year agreements, source access, and licensing questions.

## 20. Licensing

Choose an evaluation for a deployment test, a commercial license for production, or a sales conversation for a larger rollout. Seats are concurrent users.

| Option | Best for | Next step |
| :--- | :--- | :--- |
| **Free 14-day evaluation** | Validated organizations (reviewed; apply with a work email), up to 2 sessions. | [Apply](https://browserbox.io/go/gh-browserbox-readme-licensing?to=evaluate) |
| **$5 instant 14-day evaluation** | Eligible company domains, 2 concurrent sessions, with a $5 license discount code. | [Start](https://browserbox.io/go/gh-browserbox-readme-licensing?to=evaluate) |
| **7-day paid evaluation** | $29 per seat with any email, up to 10 seats. Fee refunded after commercial license payment succeeds. | [Start an evaluation](https://browserbox.io/go/gh-browserbox-readme-licensing?to=evaluate) |
| **Commercial license** | $149 per seat per year for production deployments with updates and support. Volume options are available. | [View current pricing and buy](https://browserbox.io/go/gh-browserbox-readme-licensing?to=pricing) |
| **Non-commercial license** | $49 per seat per year for eligible non-profits, NGOs and government; 25-seat minimum ($1,225 per year). | [View eligibility and pricing](https://browserbox.io/go/gh-browserbox-readme-licensing?to=pricing) |
| **Enterprise** | Larger seat pools, tailored terms, and qualifying source-access requests. | [Talk to sales](mailto:sales@dosaygo.com?subject=BrowserBox%20Enterprise%20Licensing) |
| **Hosted browser minutes** | On-demand Cloud API sessions without self-hosting. | [Buy minutes](https://win9-5.com/pricing/) |

A valid license is required for all use, including development and evaluation. BrowserBox is commercial, proprietary software.

### Seats

On Linux, `bbx fleet` runs multiple isolated seats on one host. Windows and macOS run one BrowserBox instance per machine. Check occupancy with:

```bash
bbx vacancy
```

On Linux, `bbx stop-user <username>` stops a user's session and releases the seat. To expand an existing deployment, [contact sales](mailto:sales@dosaygo.com) to add seats to your existing license without changing your product key.

## 21. Support

- **Technical support:** [api@browserbox.io](mailto:api@browserbox.io)
- **General questions:** [hello@browserbox.io](mailto:hello@browserbox.io)
- **Sales and licensing:** [sales@dosaygo.com](mailto:sales@dosaygo.com)

## 22. About DOSAYGO

[DOSAYGO](https://dosaygo.com) builds BrowserBox, [freelang](https://freelang.dev/), and DiskerNet. We develop the language, runtime, and browser infrastructure behind BrowserBox, and work directly with customers on deployment and support.

---

<p align="center">
  <strong>Put BrowserBox to work on your own applications.</strong><br>
  <a href="https://browserbox.io/go/gh-browserbox-readme-footer?to=evaluate">Start an Evaluation</a> ·
  <a href="https://browserbox.io/go/gh-browserbox-readme-footer?to=pricing">Buy a Commercial License</a> ·
  <a href="mailto:sales@dosaygo.com?subject=BrowserBox%20Enterprise%20Demo">Talk to Sales</a>
</p>

BrowserBox&trade; is &copy; 2018–2026 DOSAYGO Corporation USA. All rights reserved.

[BrowserBox](https://browserbox.io) · [DOSAYGO](https://dosaygo.com) · [Documentation](https://docs.browserbox.io/)

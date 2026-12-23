#!/usr/bin/env bash
# -*- coding: utf-8 -*-
##########################################################
#  ____                                  ____
# | __ ) _ __ _____      _____  ___ _ __| __ )  _____  __
# |  _ \| '__/ _ \ \ /\ / / __|/ _ \ '__|  _ \ / _ \ \/ /
# | |_) | | | (_) \ V  V /\__ \  __/ |  | |_) | (_) >  <
# |____/|_|  \___/ \_/\_/ |___/\___|_|  |____/ \___/_/\_\
# 
##########################################################

# Machine discovery runs before agreement, update, config, and service probes.
# Keep the catalogue in this standalone script so installed bbx has the same API.
_bbx_help_json() {
  cat <<'BBX_HELP_JSON'
{"schema":"bbx.help/1","name":"bbx","commands":[
{"path":["docker","setup"],"name":"docker setup","group":"Docker","description":"Configure a local Docker deployment.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"},{"name":"hostname","flag":"--hostname","type":"text","required":false,"choices":[],"description":"Defaults to the installed BrowserBox hostname"},{"name":"port","flag":"--port","type":"integer","required":false,"choices":[],"description":"Main service port"},{"name":"free-port","flag":"--free-port","type":"flag","required":false,"choices":[],"description":"Pick a random free port block on this host."}],"aliases":[],"confirm":false,"platform":"unix","note":"Reuses the installed licence, terms agreement and TLS conventions. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","run"],"name":"docker run","group":"Docker","description":"Create and start a local deployment. For saved deployments, choose docker start.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"},{"name":"hostname","flag":"--hostname","type":"text","required":false,"choices":[],"description":"Defaults to the installed BrowserBox hostname"},{"name":"port","flag":"--port","type":"integer","required":false,"choices":[],"description":"Main service port"},{"name":"free-port","flag":"--free-port","type":"flag","required":false,"choices":[],"description":"Pick a random free port block on this host."}],"aliases":[],"confirm":false,"platform":"unix","note":"Reuses the installed licence, terms agreement and TLS conventions. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","start"],"name":"docker start","group":"Docker","description":"Start a saved Docker deployment.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"}],"aliases":[],"confirm":false,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","stop"],"name":"docker stop","group":"Docker","description":"Gracefully stop a Docker deployment.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"}],"aliases":[],"confirm":true,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","restart"],"name":"docker restart","group":"Docker","description":"Restart a Docker deployment.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"}],"aliases":[],"confirm":true,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","status"],"name":"docker status","group":"Docker","description":"Inspect Docker deployment health.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","logs"],"name":"docker logs","group":"Docker","description":"Read Docker runtime logs.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"},{"name":"follow","flag":"--follow","type":"flag","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","link"],"name":"docker link","group":"Docker","description":"Read the ready Docker login link.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"}],"aliases":[],"confirm":false,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","update"],"name":"docker update","group":"Docker","description":"Update a deployment to a verified image.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"},{"name":"version","flag":"--version","type":"text","required":false,"choices":[],"description":""},{"name":"image","flag":"--image","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","remove"],"name":"docker remove","group":"Docker","description":"Remove a Docker deployment; retain data by default.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"},{"name":"purge","flag":"--purge","type":"flag","required":false,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","list"],"name":"docker list","group":"Docker","description":"List every saved Docker deployment.","fields":[{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"unix","note":"Reads saved metadata only; it never starts Docker or Colima and never exposes login credentials."},
{"path":["docker","clean"],"name":"docker clean","group":"Docker","description":"Remove saved Docker deployment containers and all recorded image references while retaining data.","fields":[],"aliases":[],"confirm":true,"platform":"unix","note":"Linux/macOS. Preserves named volumes, saved deployment configuration, Docker and Colima."},
{"path":["docker","config"],"name":"docker config","group":"Docker","description":"Print a saved Compose project.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"}],"aliases":[],"confirm":false,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["docker","exec"],"name":"docker exec","group":"Docker","description":"Invoke existing commands inside a deployment.","fields":[{"name":"name","flag":"","type":"text","required":true,"choices":[],"description":"Named deployment"},{"name":"command","flag":"","type":"text","required":true,"choices":[],"description":"Executable inside the container; add arguments separately."}],"aliases":[],"confirm":false,"platform":"unix","note":"Linux/macOS. Dependencies are managed on demand. Named deployments have separate data; host Session controls do not stop them."},
{"path":["status"],"name":"status","group":"Instance","description":"Read current service, endpoint, and audio status.","fields":[{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"out","flag":"--out","type":"text","required":false,"choices":[],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["start"],"name":"start","group":"Instance","description":"Start BrowserBox for the current or selected user.","fields":[{"name":"port","flag":"--port","type":"integer","required":false,"choices":[],"description":""},{"name":"free-port","flag":"--free-port","type":"flag","required":false,"choices":[],"description":"Pick a random free 5-port block."},{"name":"hostname","flag":"--hostname","type":"text","required":false,"choices":[],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":["run"],"confirm":false,"platform":"all","note":""},
{"path":["flipbook-deploy"],"name":"flipbook-deploy","group":"Instance","description":"Publish an entire flipbook directory to Cloudflare Pages.","fields":[{"name":"dir","flag":"","type":"text","required":true,"choices":[],"description":"Flipbook directory to publish."}],"aliases":[],"confirm":true,"platform":"unix","note":"Requires Wrangler installed on PATH."},
{"path":["stop"],"name":"stop","group":"Instance","description":"Stop the current or selected BrowserBox instance.","fields":[{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""},{"name":"deploy-flipbook","flag":"--deploy-flipbook","type":"flag","required":false,"choices":[],"description":"Publish the entire flipbook directory to Cloudflare Pages after finalization."}],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["restart"],"name":"restart","group":"Instance","description":"Restart BrowserBox using the current configuration type.","fields":[],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["logs"],"name":"logs","group":"Instance","description":"Show service process information and log instructions.","fields":[],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["setup"],"name":"setup","group":"Setup","description":"Configure ports, hostname, transport, token and recording.","fields":[{"name":"port","flag":"--port","type":"integer","required":false,"choices":[],"description":""},{"name":"free-port","flag":"--free-port","type":"flag","required":false,"choices":[],"description":"Pick a random free 5-port block."},{"name":"hostname","flag":"--hostname","type":"text","required":false,"choices":[],"description":""},{"name":"token","flag":"--token","type":"secret","required":false,"choices":[],"description":""},{"name":"backend","flag":"--backend","type":"text","required":false,"choices":["http","https"],"description":""},{"name":"zeta","flag":"--zeta","type":"flag","required":false,"choices":[],"description":""},{"name":"http-only","flag":"--http-only","type":"flag","required":false,"choices":[],"description":""},{"name":"flipbook-record","flag":"--flipbook-record","type":"text","required":false,"choices":[],"description":""},{"name":"flipbook-description","flag":"--flipbook-description","type":"text","required":false,"choices":[],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["activate"],"name":"activate","group":"Setup","description":"Activate a license for the requested number of users.","fields":[{"name":"number_of_users","flag":"","type":"integer","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":"May ask questions in the launching terminal."},
{"path":["certify"],"name":"certify","group":"Setup","description":"Validate the current license.","fields":[],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["vacancy"],"name":"vacancy","group":"Setup","description":"Read the current license vacancy snapshot.","fields":[],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["use-chrome"],"name":"use-chrome","group":"Setup","description":"Install and select a Chrome-family browser.","fields":[{"name":"version_or_url","flag":"","type":"text","required":true,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["update"],"name":"update","group":"Maintenance","description":"Install a BrowserBox version or latest release candidate.","fields":[{"name":"version","flag":"","type":"text","required":false,"choices":[],"description":""},{"name":"latest-rc","flag":"--latest-rc","type":"flag","required":false,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"all","note":"BBX_NO_UPDATE also disables explicit updates. Clear it deliberately outside the development session to enable updates."},
{"path":["update-background"],"name":"update-background","group":"Maintenance","description":"Check for an update in the background.","fields":[],"aliases":[],"confirm":true,"platform":"all","note":"Disabled when BBX_NO_UPDATE is set."},
{"path":["uninstall"],"name":"uninstall","group":"Maintenance","description":"Remove all BrowserBox components.","fields":[],"aliases":[],"confirm":true,"platform":"all","note":"May require terminal input and administrator privileges."},
{"path":["install"],"name":"install","group":"Maintenance","description":"Display the standalone installation instructions.","fields":[],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["start-as"],"name":"start-as","group":"Users","description":"Start an instance owned by another OS user.","fields":[{"name":"username","flag":"","type":"text","required":false,"choices":[],"description":""},{"name":"port","flag":"--port","type":"integer","required":false,"choices":[],"description":""},{"name":"free-port","flag":"--free-port","type":"flag","required":false,"choices":[],"description":"Pick a random free 5-port block."},{"name":"temporary","flag":"--temporary","type":"flag","required":false,"choices":[],"description":""}],"aliases":["run-as"],"confirm":false,"platform":"linux","note":""},
{"path":["stop-user"],"name":"stop-user","group":"Users","description":"Stop an instance for a specific OS user.","fields":[{"name":"username","flag":"","type":"text","required":true,"choices":[],"description":""},{"name":"delay_seconds","flag":"","type":"integer","required":false,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["cf-start"],"name":"cf-start","group":"Tunnels","description":"Run through a Cloudflare tunnel.","fields":[{"name":"port","flag":"--port","type":"integer","required":false,"choices":[],"description":""},{"name":"free-port","flag":"--free-port","type":"flag","required":false,"choices":[],"description":"Pick a random free 5-port block."},{"name":"background","flag":"--background","type":"flag","required":false,"choices":[],"description":""}],"aliases":["cf-run"],"confirm":false,"platform":"all","note":""},
{"path":["zt-start"],"name":"zt-start","group":"Tunnels","description":"Run on a ZeroTier network.","fields":[{"name":"network-id","flag":"--network-id","type":"text","required":true,"choices":[],"description":"The 16-character ZeroTier network ID."}],"aliases":["zt-run"],"confirm":false,"platform":"all","note":""},
{"path":["tor-start"],"name":"tor-start","group":"Tunnels","description":"Run with Tor routing or an onion service.","fields":[{"name":"anonymize","flag":"--anonymize","type":"flag","required":false,"choices":[],"description":""},{"name":"clearnet-only","flag":"--clearnet-only","type":"flag","required":false,"choices":[],"description":""},{"name":"no-darkweb","flag":"--no-darkweb","type":"flag","required":false,"choices":[],"description":""},{"name":"no-anonymize","flag":"--no-anonymize","type":"flag","required":false,"choices":[],"description":""},{"name":"onion","flag":"--onion","type":"flag","required":false,"choices":[],"description":""},{"name":"no-onion","flag":"--no-onion","type":"flag","required":false,"choices":[],"description":""},{"name":"port","flag":"--port","type":"integer","required":false,"choices":[],"description":"macOS: choose a fixed main port instead of a random free block."},{"name":"free-port","flag":"--free-port","type":"flag","required":false,"choices":[],"description":"Pick a random free 5-port block (the default)."}],"aliases":["tor-run"],"confirm":false,"platform":"all","note":""},
{"path":["ng-start"],"name":"ng-start","group":"Tunnels","description":"Proxy BrowserBox through Nginx.","fields":[{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":["ng-run"],"confirm":false,"platform":"all","note":""},
{"path":["ng-config","print"],"name":"ng-config print","group":"Tunnels","description":"Print external Nginx configuration.","fields":[],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["ng-config","validate"],"name":"ng-config validate","group":"Tunnels","description":"Validate external Nginx configuration.","fields":[],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["ng-config","apply"],"name":"ng-config apply","group":"Tunnels","description":"Apply external Nginx configuration.","fields":[],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["win9x-start"],"name":"win9x-start","group":"Tunnels","description":"Start Windows 9x compatibility mode.","fields":[],"aliases":["win9x-run"],"confirm":false,"platform":"all","note":""},
{"path":["fleet","init"],"name":"fleet init","group":"Fleet","description":"Initialize the seat pool and routing.","fields":[{"name":"size","flag":"--size","type":"integer","required":false,"choices":[],"description":""},{"name":"user-width","flag":"--user-width","type":"integer","required":false,"choices":[],"description":""},{"name":"port-start","flag":"--port-start","type":"integer","required":false,"choices":[],"description":""},{"name":"port-end","flag":"--port-end","type":"integer","required":false,"choices":[],"description":""},{"name":"user-prefix","flag":"--user-prefix","type":"text","required":false,"choices":[],"description":""},{"name":"domain","flag":"--domain","type":"text","required":false,"choices":[],"description":""},{"name":"routing","flag":"--routing","type":"text","required":false,"choices":["subdomain","direct-port"],"description":""},{"name":"subdomain-mode","flag":"--subdomain-mode","type":"text","required":false,"choices":["port","seat","random"],"description":""},{"name":"backend","flag":"--backend","type":"text","required":false,"choices":["http","https"],"description":""},{"name":"cert-file","flag":"--cert-file","type":"text","required":false,"choices":[],"description":""},{"name":"key-file","flag":"--key-file","type":"text","required":false,"choices":[],"description":""},{"name":"allow-proxied-domain","flag":"--allow-proxied-domain","type":"flag","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":true,"platform":"linux","note":"Requires Linux and root or a sudo-authorized operator. Allocation output may contain secret login links."},
{"path":["fleet","acquire"],"name":"fleet acquire","group":"Fleet","description":"Allocate a clean-slate BrowserBox session.","fields":[{"name":"timeout","flag":"--timeout","type":"integer","required":false,"choices":[],"description":""},{"name":"seat","flag":"--seat","type":"text","required":false,"choices":[],"description":""},{"name":"port","flag":"--port","type":"integer","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":false,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","release"],"name":"fleet release","group":"Fleet","description":"Release a session and clean its browser profile.","fields":[{"name":"allocation_id","flag":"","type":"text","required":true,"choices":[],"description":""},{"name":"force","flag":"--force","type":"flag","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":true,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","restart"],"name":"fleet restart","group":"Fleet","description":"Restart active seats one at a time, keeping user, ports, login link and browser profile.","fields":[{"name":"seat","flag":"","type":"text","required":false,"choices":[],"description":"Seat name; omit with --all."},{"name":"all","flag":"--all","type":"flag","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":true,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","list"],"name":"fleet list","group":"Fleet","description":"List active or all allocations.","fields":[{"name":"all","flag":"--all","type":"flag","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":false,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","status"],"name":"fleet status","group":"Fleet","description":"Show a fleet summary or one allocation.","fields":[{"name":"allocation_id","flag":"","type":"text","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":false,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","reconcile"],"name":"fleet reconcile","group":"Fleet","description":"Inspect or repair state drift.","fields":[{"name":"fix","flag":"--fix","type":"flag","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":true,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","reap"],"name":"fleet reap","group":"Fleet","description":"Release confirmed dead allocations.","fields":[{"name":"grace","flag":"--grace","type":"integer","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":true,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","monitor"],"name":"fleet monitor","group":"Fleet","description":"Continuously reap dead allocations.","fields":[{"name":"interval","flag":"--interval","type":"integer","required":false,"choices":[],"description":""},{"name":"grace","flag":"--grace","type":"integer","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":true,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","doctor"],"name":"fleet doctor","group":"Fleet","description":"Check fleet environment and configuration.","fields":[{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":false,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","config","show"],"name":"fleet config show","group":"Fleet","description":"Show fleet-wide environment defaults.","fields":[{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":false,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","config","set"],"name":"fleet config set","group":"Fleet","description":"Set one fleet environment default.","fields":[{"name":"key","flag":"","type":"text","required":true,"choices":[],"description":""},{"name":"value","flag":"","type":"text","required":true,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":true,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","config","unset"],"name":"fleet config unset","group":"Fleet","description":"Remove a fleet environment default.","fields":[{"name":"key","flag":"","type":"text","required":true,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":true,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","routing","show"],"name":"fleet routing show","group":"Fleet","description":"Show fleet routing configuration.","fields":[{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":false,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","routing","apply"],"name":"fleet routing apply","group":"Fleet","description":"Apply fleet Nginx routing.","fields":[{"name":"allow-active","flag":"--allow-active","type":"flag","required":false,"choices":[],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"json-schema","flag":"--json-schema","type":"text","required":false,"choices":["1","2"],"description":""}],"aliases":[],"confirm":true,"platform":"linux","note":"Requires Linux and root or passwordless sudo. Allocation output may contain secret login links."},
{"path":["fleet","help"],"name":"fleet help","group":"Fleet","description":"Explain fleet commands and routing.","fields":[],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","where"],"name":"policy where","group":"Policy","description":"Locate the policy bundle.","fields":[{"name":"scope","flag":"--scope","type":"text","required":false,"choices":["user","global"],"description":""},{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","baselines"],"name":"policy baselines","group":"Policy","description":"List available baselines.","fields":[{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","controls"],"name":"policy controls","group":"Policy","description":"List policy controls.","fields":[{"name":"json","flag":"--json","type":"flag","required":false,"choices":[],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","show"],"name":"policy show","group":"Policy","description":"Show the policy bundle.","fields":[{"name":"scope","flag":"--scope","type":"text","required":false,"choices":["user","global"],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","get"],"name":"policy get","group":"Policy","description":"Read the policy bundle.","fields":[{"name":"scope","flag":"--scope","type":"text","required":false,"choices":["user","global"],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","resolve"],"name":"policy resolve","group":"Policy","description":"Resolve the effective policy.","fields":[{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","check"],"name":"policy check","group":"Policy","description":"Evaluate an action against policy.","fields":[{"name":"action","flag":"--action","type":"text","required":true,"choices":[],"description":""},{"name":"url","flag":"--url","type":"text","required":false,"choices":[],"description":""},{"name":"source","flag":"--source","type":"text","required":false,"choices":[],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","trace"],"name":"policy trace","group":"Policy","description":"Show recent policy decisions.","fields":[{"name":"last","flag":"--last","type":"integer","required":false,"choices":[],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","init"],"name":"policy init","group":"Policy","description":"Init the policy bundle.","fields":[{"name":"scope","flag":"--scope","type":"text","required":false,"choices":["user","global"],"description":""},{"name":"baseline","flag":"--baseline","type":"text","required":false,"choices":["regulated","compat"],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["policy","reset"],"name":"policy reset","group":"Policy","description":"Reset the policy bundle.","fields":[{"name":"scope","flag":"--scope","type":"text","required":false,"choices":["user","global"],"description":""},{"name":"baseline","flag":"--baseline","type":"text","required":false,"choices":["regulated","compat"],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["policy","set"],"name":"policy set","group":"Policy","description":"Install a policy bundle from a JSON file.","fields":[{"name":"scope","flag":"--scope","type":"text","required":false,"choices":["user","global"],"description":""},{"name":"file","flag":"--file","type":"text","required":true,"choices":[],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["policy","validate"],"name":"policy validate","group":"Policy","description":"Validate a policy file or current policy.","fields":[{"name":"scope","flag":"--scope","type":"text","required":false,"choices":["user","global"],"description":""},{"name":"file","flag":"--file","type":"text","required":false,"choices":[],"description":""},{"name":"for","flag":"--for","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","managed-profile","status"],"name":"policy managed-profile status","group":"Policy","description":"Status the managed browser profile.","fields":[{"name":"user","flag":"--user","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","managed-profile","install"],"name":"policy managed-profile install","group":"Policy","description":"Install the managed browser profile.","fields":[{"name":"user","flag":"--user","type":"text","required":false,"choices":[],"description":""},{"name":"file","flag":"--file","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["policy","managed-profile","remove"],"name":"policy managed-profile remove","group":"Policy","description":"Remove the managed browser profile.","fields":[{"name":"user","flag":"--user","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":true,"platform":"all","note":""},
{"path":["policy","managed-profile","show"],"name":"policy managed-profile show","group":"Policy","description":"Show the managed browser profile.","fields":[{"name":"user","flag":"--user","type":"text","required":false,"choices":[],"description":""},{"name":"file","flag":"--file","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["policy","help"],"name":"policy help","group":"Policy","description":"Show full policy command help.","fields":[],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["--help"],"name":"--help","group":"Help","description":"Show bbx human-readable help.","fields":[],"aliases":["help","-h"],"confirm":false,"platform":"all","note":""},
{"path":["--help-json"],"name":"--help-json","group":"Help","description":"Show the machine-readable command catalogue.","fields":[{"name":"out","flag":"--out","type":"text","required":false,"choices":[],"description":""}],"aliases":[],"confirm":false,"platform":"all","note":""},
{"path":["--version"],"name":"--version","group":"Help","description":"Show bbx version.","fields":[],"aliases":["-v"],"confirm":false,"platform":"all","note":""},
{"path":["--faq"],"name":"--faq","group":"Help","description":"Show frequently asked questions.","fields":[],"aliases":[],"confirm":false,"platform":"all","note":""}
]}
BBX_HELP_JSON
}

# Capture the existing CLI dispatch without parsing a command string or adding
# another execution engine. A fresh private log is opened once, then inherited.
if [[ "${1:-}" == "--output-log" ]]; then
  if [[ $# -lt 4 || "$2" != /* || "$3" != "--" ]]; then
    printf '%s\n' 'usage: bbx --output-log /absolute/new/log -- command [args...]' >&2
    exit 2
  fi
  umask 077
  set -C
  exec 7> "$2" || exit 2
  set +C
  exec 1>&7 2>&7 7>&-
  shift 3
fi

# Container operations own their agreement and dependency setup. They must not
# read, certify, update, or configure the host BrowserBox instance.
if [[ -z "${BBX_LIB_MODE:-}" && "${1:-}" == docker ]]; then
  shift
  _bbx_bin_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  _bbx_docker_cli="${_bbx_bin_dir}/bbx-docker.d/cli.sh"
  [[ -f "$_bbx_docker_cli" ]] || _bbx_docker_cli="${_bbx_bin_dir}/deploy-scripts/docker/cli.sh"
  [[ -f "$_bbx_docker_cli" ]] || { printf 'Docker commands are missing; reinstall BrowserBox commands.\n' >&2; exit 1; }
  exec bash "$_bbx_docker_cli" "$@"
fi

# Named instances: `bbx instance <command> NAME`, the same shape as `bbx docker`.
# Every other bbx command stays on the default instance and never reaches here.
if [[ -z "${BBX_LIB_MODE:-}" && "${1:-}" == instance ]]; then
  shift
  _bbx_bin_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  _bbx_instance_cli="${_bbx_bin_dir}/bbx-instance.d/cli.sh"
  [[ -f "$_bbx_instance_cli" ]] || _bbx_instance_cli="${_bbx_bin_dir}/deploy-scripts/instance/cli.sh"
  [[ -f "$_bbx_instance_cli" ]] || { printf 'Instance commands are missing; reinstall BrowserBox commands.\n' >&2; exit 1; }
  BBX_INSTANCE_BBX="${_bbx_bin_dir}/$(basename "${BASH_SOURCE[0]}")" exec bash "$_bbx_instance_cli" "$@"
fi

if [[ "${1:-}" == "--help-json" ]]; then
  shift
  if (( $# == 0 )); then _bbx_help_json; exit $?; fi
  if [[ $# == 2 && "$1" == "--out" && "$2" == /* ]]; then
    (umask 077; set -C; _bbx_help_json > "$2")
    exit $?
  fi
  printf '%s\n' 'usage: bbx --help-json [--out /absolute/new/file]' >&2
  exit 2
fi

# Structured progress for supervising front ends such as bbx-gui. Opt-in with
# BBX_PROGRESS_EVENTS=1. Each event is one line on the same stream as the
# sentence it accompanies, so a person reading the log sees them side by side.
# Step and failure identifiers are a contract with bbx-gui/bbx-progress.flx.
_bbx_progress() {
  [[ "${BBX_PROGRESS_EVENTS:-}" == 1 ]] || return 0
  printf '@bbx-progress %s\n' "$1"
}
_bbx_failure() {
  [[ "${BBX_PROGRESS_EVENTS:-}" == 1 ]] || return 0
  printf '@bbx-failure %s\n' "$1"
}

is_debug_enabled() {
  case "$(printf '%s' "${BBX_DEBUG:-}" | tr '[:upper:]' '[:lower:]')" in
    1|true|yes|y|on|debug) return 0 ;;
    *) return 1 ;;
  esac
}

if is_debug_enabled; then
  export BBX_DEBUG
  set -x
fi

case "${BBX_SUDOLESS:-false}" in
  true|false) ;;
  *) printf 'BBX_SUDOLESS must be exactly true or false.\n' >&2; exit 2 ;;
esac

# Preserve service selection variables from the caller environment across script chains.
for _bbx_svc_var in BBX_MINIMAL_MODE BBX_DISABLE_DOCS BBX_DOC_SERVICE BBX_SERVICES; do
  if [[ -n "${!_bbx_svc_var+x}" ]]; then
    export "${_bbx_svc_var}"
  fi
done
unset _bbx_svc_var

# BBX_BROWSER_PATH: friendly alias for CHROME_PATH covering any Chrome-type
# browser (Chrome, Chromium, Brave, Edge, …). Normalized here once so every
# CHROME_PATH check downstream — has_browser_dep, _has_chrome, the Node
# launcher's chrome-finder — honors it unchanged. Explicit CHROME_PATH wins.
if [[ -n "${BBX_BROWSER_PATH:-}" && -z "${CHROME_PATH:-}" ]]; then
  export CHROME_PATH="${BBX_BROWSER_PATH}"
fi

# ANSI color codes
RED='\033[0;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
CYAN='\033[1;36m'
PURPLE='\033[1;95m'  # Bright magenta, defined as purple
BLUE='\033[1;34m'
PINK='\033[1;95m'    # Bright magenta, closest to pink in ANSI
NC='\033[0m'
BOLD='\033[1m'

# ASCII Banner
banner() {
    printf "${banner_color}${BOLD}"
    cat << 'EOF'
  
   ███████████                                                                ███████████
  ░░███░░░░░███                                                              ░░███░░░░░███
   ░███    ░███ ████████   ██████  █████ ███ █████  █████   ██████  ████████  ░███    ░███  ██████  █████ █████
   ░██████████ ░░███░░███ ███░░███░░███ ░███░░███  ███░░   ███░░███░░███░░███ ░██████████  ███░░███░░███ ░░███
   ░███░░░░░███ ░███ ░░░ ░███ ░███ ░███ ░███ ░███ ░░█████ ░███████  ░███ ░░░  ░███░░░░░███░███ ░███ ░░░█████░
   ░███    ░███ ░███     ░███ ░███ ░░███████████   ░░░░███░███░░░   ░███      ░███    ░███░███ ░███  ███░░░███
   ███████████  █████    ░░██████   ░░████░████    ██████ ░░██████  █████     ███████████ ░░██████  █████ █████
  ░░░░░░░░░░░  ░░░░░      ░░░░░░     ░░░░ ░░░░    ░░░░░░   ░░░░░░  ░░░░░     ░░░░░░░░░░░   ░░░░░░  ░░░░░ ░░░░░
  
EOF
    printf "${NC}\n"
}

# Prefer GH_TOKEN if provided; fall back to GITHUB_TOKEN so private/internal
# releases can be accessed without extra env juggling.
if [[ -z "${GH_TOKEN:-}" && -n "${GITHUB_TOKEN:-}" ]]; then
  GH_TOKEN="$GITHUB_TOKEN"
fi

# Function to find Tor control auth cookie across different platforms
find_tor_cookie() {
  # Ordered by priority: Homebrew > system > user home.
  # Tor Browser is deliberately excluded — it runs a separate tor
  # instance (ports 9150/9151) that does not serve our hidden services.
  local cookie_locations=(
    # macOS Homebrew (ARM)
    "/opt/homebrew/var/lib/tor/control_auth_cookie"
    # macOS Homebrew (Intel)
    "/usr/local/var/lib/tor/control_auth_cookie"
    # Linux systemd
    "/run/tor/control.authcookie"
    # Linux Debian/Ubuntu standard
    "/var/lib/tor/control_auth_cookie"
    # Linux manual/alternate
    "/var/run/tor/control.authcookie"
    # User home directory
    "${HOME}/.tor/control_auth_cookie"
  )

  for cookie in "${cookie_locations[@]}"; do
    if [[ -r "$cookie" ]]; then
      echo "$cookie"
      return 0
    fi
    # A separately authenticated operator may inspect a system Tor cookie.
    # An empty SUDO is an authority boundary, not permission to fall back to
    # whichever `sudo` happens to be on PATH.
    if [[ -n "${SUDO:-}" ]] && $SUDO test -r "$cookie" 2>/dev/null; then
      echo "$cookie"
      return 0
    fi
  done

  # Return empty if not found
  return 1
}

# Returns the Tor SOCKS proxy URL (socks5h://127.0.0.1:<port>).
# Reads SocksPort from known torrc locations; defaults to 9050.
_bbx_tor_socks_url() {
  local socks_port=9050
  local torrc=""
  for _f in /opt/homebrew/etc/tor/torrc /usr/local/etc/tor/torrc /etc/tor/torrc "${HOME}/.tor/torrc"; do
    if [[ -f "$_f" ]]; then torrc="$_f"; break; fi
  done
  if [[ -n "$torrc" ]]; then
    local _p
    _p=$(grep "^SocksPort" "$torrc" 2>/dev/null | awk '{print $2}' | head -1)
    [[ "$_p" =~ ^[0-9]+$ ]] && socks_port="$_p"
  fi
  echo "socks5h://127.0.0.1:${socks_port}"
}

_bbx_sed_inplace() {
  local expr="$1"
  local file="$2"
  if [[ "$(uname -s)" == "Darwin" ]]; then
    sed -i '' -e "$expr" "$file"
  else
    sed -i -e "$expr" "$file"
  fi
}


protecc_win_sysadmins() {
    # Check for Windows environments
    if [[ "$OSTYPE" == "msys" || "$OSTYPE" == "cygwin" || "$OSTYPE" == "win32" || -n "$WINDIR" || "$(uname -s)" =~ ^MINGW || "$(uname -s)" =~ ^CYGWIN || -n "$WSL_DISTRO_NAME" ]]; then
        echo -e "\033[1;31m⚠️ WARNING: You're on Windows! ⚠️\033[0m"
        echo -e "\033[1;33mThis Bash script (bbx) isn't meant for Windows sysadmins.\033[0m"
        echo -e "Please use the native PowerShell install method instead:"
        echo -e "\033[1;32mirm dosaygo.com/browserbox | iex\033[0m"
        echo -e "Run this in PowerShell to get a Windows-friendly bbx setup."
        exit 1
    fi
}

# ====================================================================
# BINARY DISTRIBUTION SUPPORT
# Functions for downloading and managing pre-compiled BrowserBox binaries
# ====================================================================

# Configuration
PUBLIC_REPO="${BBX_RELEASE_REPO:-BrowserBox/BrowserBox}"
BINARY_NAME="browserbox"

# ---- Release asset distribution: CDN first, GitHub as fallback ----
# GitHub serves release assets from an origin that is a cold trans-Pacific
# fetch for much of the world (measured from APAC: ~80 KB/s, i.e. ~30 minutes
# for the Linux binary). We mirror every release asset to a CDN and read from
# there first, falling back to GitHub on any failure.
#
# The CDN is untrusted by construction: nothing downloaded here is installed
# until verify_release_bundle() checks it against the release manifest, which
# is RSA-signed with a key baked into this script. A hostile or broken mirror
# can cause a fallback, never a bad install.
#
# Assets live under a per-tag prefix, e.g.
#   https://dl.getbrowserbox.com/v18.10.0/browserbox-linux-x64
BBX_ASSET_BASE="${BBX_ASSET_BASE:-https://dl.getbrowserbox.com}"
# Set BBX_NO_CDN=1 to skip the mirror entirely and use GitHub only.
BBX_NO_CDN="${BBX_NO_CDN:-}"
# Internal: set when a CDN artifact fails verification so the retry uses GitHub.
BBX_ASSET_FORCE_GITHUB=""
# Internal: which origin served the most recent asset ("cdn" | "github").
BBX_LAST_ASSET_SOURCE=""

# True when the mirror may be used for this release. Private and internal
# releases are fetched through the authenticated GitHub asset API instead --
# they are not mirrored.
cdn_eligible() {
  [[ -z "$BBX_ASSET_FORCE_GITHUB" ]] || return 1
  [[ -z "$BBX_NO_CDN" ]] || return 1
  [[ -n "$BBX_ASSET_BASE" ]] || return 1
  [[ -z "${GH_TOKEN:-}" ]] || return 1
  [[ "$PUBLIC_REPO" == "BrowserBox/BrowserBox" ]] || return 1
  return 0
}

cdn_asset_url() {  # <tag> <asset_name>
  printf '%s/%s/%s' "${BBX_ASSET_BASE%/}" "$1" "$2"
}

github_asset_url() {  # <tag> <asset_name>
  printf 'https://github.com/%s/releases/download/%s/%s' "$PUBLIC_REPO" "$1" "$2"
}

# Fetch one release asset to a destination path, CDN first then GitHub.
# Sets BBX_LAST_ASSET_SOURCE. Extra curl args may be passed after the dest.
# The CDN attempt fails fast (short connect timeout, low-speed abort) so a
# dead or degraded mirror costs seconds, not minutes, before we fall back.
fetch_release_asset() {  # <tag> <asset_name> <dest> [extra curl args...]
  local tag="$1" asset="$2" dest="$3"; shift 3
  local curl_auth=()
  if [[ -n "${GH_TOKEN:-}" ]]; then
    curl_auth=(-H "Authorization: Bearer ${GH_TOKEN}")
  fi

  if cdn_eligible; then
    local cdn_url
    cdn_url="$(cdn_asset_url "$tag" "$asset")"
    if curl -L --fail --connect-timeout 5 --speed-time 20 --speed-limit 51200 \
         "$@" -o "$dest" "$cdn_url" 2>/dev/null; then
      if [[ -s "$dest" ]]; then
        BBX_LAST_ASSET_SOURCE="cdn"
        return 0
      fi
    fi
    rm -f "$dest" 2>/dev/null
  fi

  local gh_url
  gh_url="$(github_asset_url "$tag" "$asset")"
  if curl -L --fail --connect-timeout 60 "${curl_auth[@]}" "$@" -o "$dest" "$gh_url"; then
    [[ -s "$dest" ]] || { rm -f "$dest" 2>/dev/null; return 1; }
    BBX_LAST_ASSET_SOURCE="github"
    return 0
  fi
  rm -f "$dest" 2>/dev/null
  return 1
}

# After a verification failure, arrange for the next attempt to bypass the
# mirror. Returns 0 if a GitHub retry is worth making (i.e. the artifact that
# just failed came from the CDN), 1 if we already used GitHub.
asset_retry_on_github() {
  if [[ "$BBX_LAST_ASSET_SOURCE" == "cdn" && -z "$BBX_ASSET_FORCE_GITHUB" ]]; then
    BBX_ASSET_FORCE_GITHUB=1
    return 0
  fi
  return 1
}
GLOBAL_BIN_DIR="/usr/local/bin"
BINARY_DIR="$GLOBAL_BIN_DIR"
# Runtime reads never create or probe the global installation directory.
# Explicit install/update paths authenticate separately and publish atomically.
BINARY_PATH="${BINARY_DIR}/${BINARY_NAME}"

# Function to detect OS and architecture
detect_platform() {
  case "$(uname -s)" in
    Linux*) echo "linux" ;;
    Darwin*) echo "macos" ;;
    *)
      echo -e "${RED}Unsupported OS: $(uname -s)${NC}" >&2
      echo "This installer only supports Linux and macOS." >&2
      echo "For Windows, use: irm dosaygo.com/browserbox | iex" >&2
      exit 1
      ;;
  esac
}

# The release names Linux binaries by CPU; macOS ships arm64 only.
linux_release_arch() {
  case "$(uname -m)" in
    aarch64|arm64) echo "arm64" ;;
    *) echo "x64" ;;
  esac
}

# Shared update discovery diagnostics. The command wrapper stays self-contained
# because installed command bundles must not gain a new sourced dependency.
_bbx_update_notice() {
  printf '[update-check] %s\n' "$1" >&2
  if [[ -w "${BB_CONFIG_DIR}/update-check.log" ]]; then
    printf '[update-check] %s\n' "$1" >> "${BB_CONFIG_DIR}/update-check.log"
  fi
  return 0
}

_bbx_release_lookup_start() {
  local cache_file="$1" ts cached age="unknown" proxy="no"
  mkdir -p "$BB_CONFIG_DIR"
  if ! (umask 077; : > "${BB_CONFIG_DIR}/update-check.log"); then
    printf '[update-check] Cannot write update-check.log in the configuration directory.\n' >&2
  fi
  if env | grep -qE '^(https_proxy|HTTPS_PROXY|ALL_PROXY|all_proxy)='; then proxy="yes"; fi
  _bbx_update_notice "lookup=fresh exported_proxy=$proxy"
  if [[ -f "$cache_file" ]]; then
    read -r ts cached < "$cache_file" || true
    if [[ "$ts" =~ ^(0|[1-9][0-9]{0,9})$ ]]; then age=$(( $(date +%s) - ts )); fi
    if [[ "$cached" =~ ^v?[0-9]+\.[0-9]+\.[0-9]+(-rc\.[0-9]+)?$ ]]; then
      _bbx_update_notice "last_known=$cached cache_age_seconds=$age cache_used=no"
    else
      _bbx_update_notice "last_known=invalid cache_used=no"
    fi
  fi
}

# stdout is response data; diagnostics never contain tokens or proxy URLs.
_bbx_release_http() {
  local url="$1"; shift
  local response code rc=0 host
  host="${url#*://}"; host="${host%%/*}"; host="${host##*@}"
  response="$(curl -sS --connect-timeout 8 --max-time 20 --max-filesize 4194304 \
    -H 'Accept: application/vnd.github+json' -H 'Cache-Control: no-cache' \
    "$@" -w $'\n%{http_code}' "$url" 2>/dev/null)" || rc=$?
  code="${response##*$'\n'}"
  [[ "$code" =~ ^[0-9]{3}$ ]] || code="000"
  _bbx_update_notice "host=$host http=$code curl_exit=$rc"
  if [[ "$rc" -ne 0 || "$code" != 200 ]]; then return 1; fi
  printf '%s' "${response%$'\n'*}"
}

_bbx_release_tag_from_json() {
  if command -v jq >/dev/null 2>&1; then
    jq -r 'if type == "object" then .tag_name // empty else empty end' 2>/dev/null
  else
    sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]\+\)".*/\1/p' | head -n1
  fi
}

_bbx_latest_release_response() {
  local repo="$1" response tag
  local auth=()
  if [[ "$repo" == BrowserBox/BrowserBox ]] && cdn_eligible; then
    if response="$(_bbx_release_http "${BBX_ASSET_BASE%/}/latest.json")"; then
      tag="$(printf '%s' "$response" | _bbx_release_tag_from_json)"
      if _parse_tag "$tag" && (( PAR_STABLE == 1 )) &&
         ! printf '%s' "$response" | grep -qE '"(draft|prerelease)"[[:space:]]*:[[:space:]]*true'; then
        _bbx_update_notice "source=cdn tag=$tag"
        printf '%s' "$response"
        return 0
      fi
      _bbx_update_notice "source=cdn result=invalid_release"
    fi
    _bbx_update_notice "fallback=github"
  fi
  if [[ -n "${GITHUB_TOKEN:-}" ]]; then auth=(-H "Authorization: Bearer $GITHUB_TOKEN")
  elif [[ -n "${GH_TOKEN:-}" ]]; then auth=(-H "Authorization: Bearer ${GH_TOKEN}"); fi
  if response="$(_bbx_release_http "https://api.github.com/repos/${repo}/releases/latest" \
    "${auth[@]}" -H 'X-GitHub-Api-Version: 2022-11-28')"; then
    _bbx_update_notice "source=github"
    printf '%s' "$response"
    return 0
  fi
  return 1
}

get_latest_release() {
  # Skip API call if BBX_NO_UPDATE is set; if caller passed BBX_RELEASE_TAG, use it.
  if [[ -n "$BBX_NO_UPDATE" ]]; then
    if [[ -n "${BBX_RELEASE_TAG:-}" ]]; then
      echo "$BBX_RELEASE_TAG"
      return 0
    fi
    echo "unknown"
    return 1
  fi

  local repo="$1"
  local tag=""
  if [[ "$repo" != "BrowserBox/BrowserBox" && -z "${GH_TOKEN:-}" ]]; then
    echo -e "${RED}A token (GH_TOKEN or GITHUB_TOKEN) is required to read releases from private/internal repo ${repo}.${NC}" >&2
    exit 1
  fi

  mkdir -p "$BB_CONFIG_DIR"
  local cache_file="${BB_CONFIG_DIR}/latest_release_${repo//\//_}.cache"
  local now
  now="$(date +%s)"
  _bbx_release_lookup_start "$cache_file"

  # Public stable discovery uses the mirror first, like release downloads.
  if command -v curl >/dev/null 2>&1; then
    local response
    response="$(_bbx_latest_release_response "$repo")" || true
    
    if [[ -n "$response" ]]; then
      # Try jq first
      if command -v jq >/dev/null 2>&1; then
        tag=$(echo "$response" | jq -r '.tag_name // empty' 2>/dev/null)
      else
        # Fallback to sed
        tag=$(echo "$response" | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]\+\)".*/\1/p' | head -n1)
      fi
    fi
  fi
  
  if [[ -z "$tag" ]]; then
    echo -e "${RED}Failed to fetch latest release from ${repo}${NC}" >&2
    exit 1
  fi

  if [[ "$repo" == BrowserBox/BrowserBox ]] && ! _parse_tag "$tag"; then
    _bbx_update_notice "result=invalid_release"
    return 1
  fi

  printf '%s %s\n' "$now" "$tag" >"$cache_file" || true
  
  echo "$tag"
}

# Function to download the binary
# Returns the path to the downloaded executable on stdout
# All progress/logs go to stderr
download_binary() {
  local platform="$1"
  local tag="$2"
  local asset_name
  case "$platform" in
    macos) asset_name="browserbox-macos-arm64" ;;
    linux) asset_name="browserbox-linux-$(linux_release_arch)" ;;
    *) echo -e "${RED}Unsupported platform: $platform${NC}" >&2; exit 1 ;;
  esac
  
  local temp_file
  temp_file="$(mktemp "${TMPDIR:-/tmp}/browserbox.XXXX")"
  
  # Log to stderr >&2 so it is NOT captured by the caller
  echo -e "${CYAN}Downloading BrowserBox ${tag} for ${platform}...${NC}" >&2
  
  if ! command -v curl >/dev/null 2>&1; then
    echo -e "${RED}Error: curl is required but not installed.${NC}" >&2
    exit 1
  fi
  
  local curl_auth=()
  if [[ -n "${GH_TOKEN:-}" ]]; then
    curl_auth=(-H "Authorization: Bearer ${GH_TOKEN}")
  fi

  # 1. HANDLE PRIVATE / INTERNAL RELEASES
  if [[ -n "${GH_TOKEN:-}" || "$PUBLIC_REPO" != "BrowserBox/BrowserBox" ]]; then
    local release_json asset_id api_download_url
    if [[ -z "${GH_TOKEN:-}" ]]; then
      echo -e "${RED}GH_TOKEN is required for private repo ${PUBLIC_REPO}${NC}" >&2
      exit 1
    fi

    # Fetch metadata (Silent -sS, errors go to stderr)
    release_json=$(curl -sS --fail -H "Authorization: Bearer ${GH_TOKEN}" "https://api.github.com/repos/${PUBLIC_REPO}/releases/tags/${tag}") || {
      echo -e "${RED}Failed to fetch release metadata for ${tag}${NC}" >&2
      exit 1
    }

    # Parse Asset ID
    if command -v jq >/dev/null 2>&1; then
      asset_id=$(printf '%s' "$release_json" | jq -r --arg name "$asset_name" '.assets[] | select(.name==$name) | .id' | head -n1)
    else
      asset_id=$(printf '%s\n' "$release_json" | awk -v name="$asset_name" '
        BEGIN{RS="{";FS=","}
        {
          has=0;id=""
          for(i=1;i<=NF;i++){
            if($i ~ "\"name\"" && $i ~ name){has=1}
            if($i ~ "\"id\""){gsub(/[^0-9]/,"",$i); id=$i}
          }
          if(has && id!=""){print id; exit}
        }')
    fi

    if [[ -z "$asset_id" ]]; then
      echo -e "${RED}Asset ${asset_name} not found on release ${tag}${NC}" >&2
      exit 1
    fi

    api_download_url="https://api.github.com/repos/${PUBLIC_REPO}/releases/assets/${asset_id}"
    
    # DOWNLOAD PRIVATE BINARY
    # IMPORTANT: --progress-bar writes to stderr by default.
    # Do NOT use 2>&1 here, or the bar will be captured.
    if ! curl -L --fail --progress-bar --connect-timeout 60 \
        -H "Authorization: Bearer ${GH_TOKEN}" \
        -H "Accept: application/octet-stream" \
        -o "$temp_file" "$api_download_url"; then
      echo -e "${RED}Failed to download binary via asset API${NC}" >&2
      rm -f "$temp_file"
      exit 1
    fi

  else
    # 2. HANDLE PUBLIC RELEASES -- mirror first, GitHub as fallback.
    # DOWNLOAD PUBLIC BINARY
    # Do NOT use 2>&1: --progress-bar writes to stderr and would be captured.
    if ! fetch_release_asset "$tag" "$asset_name" "$temp_file" --progress-bar; then
      echo -e "${RED}Failed to download ${asset_name} for ${tag}${NC}" >&2
      echo -e "${YELLOW}Tried the release mirror and GitHub. Possible causes: no release asset, network issue, or bad tag.${NC}" >&2
      rm -f "$temp_file"
      exit 1
    fi
    if [[ "$BBX_LAST_ASSET_SOURCE" == "github" ]] && cdn_eligible; then
      echo -e "${YELLOW}Release mirror unavailable; downloaded from GitHub (slower).${NC}" >&2
    fi
  fi
  
  if [[ ! -s "$temp_file" ]]; then
    echo -e "${RED}Downloaded file is empty${NC}" >&2
    rm -f "$temp_file"
    exit 1
  fi

  chmod +x "$temp_file"
  
  # ONLY this goes to stdout
  echo "$temp_file"
}

# Function to check if binary exists and is executable
binary_exists() {
  [[ -f "$BINARY_PATH" ]] && [[ -x "$BINARY_PATH" ]]
}

extract_semver() {
  local text="$1" line
  while IFS= read -r line; do
    if [[ "$line" =~ ([vV]?[0-9]+(\.[0-9]+){1,2}(-[0-9A-Za-z\.-]+)?) ]]; then
      echo "${BASH_REMATCH[1]}"
      return 0
    fi
  done <<< "$text"
  return 1
}

# Function to get current binary version
get_binary_version() {
  if binary_exists; then
    local output
    output="$("$BINARY_PATH" --version 2>/dev/null || true)"
    if extract_semver "$output"; then
      return 0
    fi
    echo "unknown"
  else
    echo "not_installed"
  fi
}

# Semver helpers from legacy installer (stable > rc; explicit patch tie-break)
_parse_tag() {
  local s="$1" core pre a b c rcnum
  PAR_MAJ=0 PAR_MIN=0 PAR_PAT=0 PAR_STABLE=1 PAR_RCNUM=0
  PAR_HASPATCH=0

  [[ ${s:0:1} == "v" ]] && s="${s:1}"

  core="${s%%-*}"
  if [[ "$core" == "$s" ]]; then pre=""; else pre="${s#"$core"-}"; fi

  IFS='.' read -r a b c <<<"$core"

  [[ "$a" =~ ^[0-9]+$ ]] || return 1
  [[ "$b" =~ ^[0-9]+$ ]] || return 1
  if [[ -z "$c" ]]; then
    PAR_HASPATCH=0
    PAR_PAT=0
  else
    [[ "$c" =~ ^[0-9]+$ ]] || return 1
    PAR_HASPATCH=1
    PAR_PAT=$c
  fi

  PAR_MAJ=$a
  PAR_MIN=$b

  if [[ -n "$pre" ]]; then
    if [[ "$pre" == rc ]]; then
      PAR_STABLE=0; PAR_RCNUM=0
    elif [[ "$pre" == rc.* ]]; then
      rcnum="${pre#rc.}"
      [[ "$rcnum" =~ ^[0-9]+$ ]] || return 1
      PAR_STABLE=0; PAR_RCNUM=$rcnum
    else
      return 1
    fi
  fi
  return 0
}

_better_than() {
  local cMaj=$1 cMin=$2 cPat=$3 cSt=$4 cRc=$5 cHP=$6
  local bMaj=$7 bMin=$8 bPat=$9 bSt=${10} bRc=${11} bHP=${12}

  if   (( cMaj > bMaj )); then return 0
  elif (( cMaj < bMaj )); then return 1; fi
  if   (( cMin > bMin )); then return 0
  elif (( cMin < bMin )); then return 1; fi
  if   (( cPat > bPat )); then return 0
  elif (( cPat < bPat )); then return 1; fi

  if (( cSt != bSt )); then
    (( cSt > bSt )) && return 0 || return 1
  fi

  if (( cSt == 0 )); then
    if   (( cRc > bRc )); then return 0
    elif (( cRc < bRc )); then return 1; fi
  fi

  if (( cHP != bHP )); then
    (( cHP > bHP )) && return 0 || return 1
  fi

  return 1
}

version_is_newer() {
  local candidate="$1" baseline="$2"
  _parse_tag "$candidate" || return 1
  local cMaj=$PAR_MAJ cMin=$PAR_MIN cPat=$PAR_PAT cSt=$PAR_STABLE cRc=$PAR_RCNUM cHP=$PAR_HASPATCH
  _parse_tag "$baseline" || return 1
  local bMaj=$PAR_MAJ bMin=$PAR_MIN bPat=$PAR_PAT bSt=$PAR_STABLE bRc=$PAR_RCNUM bHP=$PAR_HASPATCH
  _better_than "$cMaj" "$cMin" "$cPat" "$cSt" "$cRc" "$cHP" "$bMaj" "$bMin" "$bPat" "$bSt" "$bRc" "$bHP"
}



# Call the function right away
protecc_win_sysadmins

ensure_modern_bash() {
  : "${MIN_BASH_MAJOR:=5}"

  # Only run this bootstrap on macOS (Darwin)
  case "$(uname -s)" in
    Darwin) ;;  # proceed
    *) return 0 ;;  # not macOS, skip entirely
  esac

  # If we're not in bash at all, try to exec the best bash we have first.
  if [ -z "${BASH_VERSION:-}" ]; then
    for b in /opt/homebrew/bin/bash /usr/local/bin/bash /bin/bash; do
      [ -x "$b" ] && exec "$b" "$0" "$@"
    done
  fi

  # Avoid infinite loops
  if [ -n "${__ENSURE_BASH_REEXECED:-}" ]; then
    return 0
  fi

  # Version check
  if [ -n "${BASH_VERSINFO:-}" ] && [ "${BASH_VERSINFO[0]}" -ge "$MIN_BASH_MAJOR" ]; then
    return 0
  fi

  _log() { printf '[ensure-bash] %s\n' "$*" >&2; }

  _find_new_bash() {
    if command -v brew >/dev/null 2>&1; then
      local p
      p="$(brew --prefix 2>/dev/null || true)"
      [ -n "$p" ] && [ -x "$p/bin/bash" ] && { printf '%s/bin/bash\n' "$p"; return 0; }
    fi
    for b in /opt/homebrew/bin/bash /usr/local/bin/bash; do
      [ -x "$b" ] && { printf '%s\n' "$b"; return 0; }
    done
    return 1
  }

  _install_brew_if_needed() {
    if command -v brew >/dev/null 2>&1; then
      return 0
    fi
    _log "Homebrew is required. Install it through your approved operator process; BrowserBox will not execute Homebrew HEAD."
    return 1
  }

  _install_bash_if_needed() {
    if _find_new_bash >/dev/null 2>&1; then
      return 0
    fi
    _log "Installing modern Bash with Homebrew…"
    brew list bash >/dev/null 2>&1 || brew install bash || return 1
    return 0
  }

  _log "Current bash: ${BASH_VERSION:-unknown}; upgrading to Bash >= ${MIN_BASH_MAJOR}…"

  _install_brew_if_needed || { _log "Cannot proceed without Homebrew."; exit 1; }
  _install_bash_if_needed || { _log "Installing bash failed."; exit 1; }

  newbash="$(_find_new_bash)" || { _log "New bash not found after install."; exit 1; }

  __ENSURE_BASH_REEXECED=1 exec "$newbash" "$0" "$@"
}

# Call the guard immediately
# We don't need modern bash
# ensure_modern_bash "$@"


# Sudo check - respect BBX_SUDOLESS for Docker/Cloud Run environments
if [[ "$EUID" -eq 0 && "${BBX_ADMIN_BOUNDARY:-}" == 1 ]]; then
  # Root still needs an exact user-switch primitive for delegated runtime
  # work. Never resolve that primitive through the caller's PATH.
  SUDO="/usr/bin/sudo -n"
elif [[ "${BBX_SUDOLESS:-false}" == "true" ]]; then
  SUDO=""
else
  # Ordinary run/start/status commands execute as the unprivileged BrowserBox
  # principal. Restricted sudoers rules installed for audio may authorize only
  # renice/loginctl; do not turn that narrow capability into a blanket `sudo
  # true` requirement. Operator commands authenticate explicitly below.
  SUDO=$(command -v sudo >/dev/null && echo "sudo -n" || echo "")
fi
_BBX_OPERATOR_SUDO_READY=""
readonly BBXDO_PATH="/usr/local/libexec/browserbox/bbxdo"

# The operator owns terms acceptance.  Fleet init is the one administrative
# command that may create that caller-owned receipt, so it does so before the
# fixed helper authenticates and crosses into root authority.  The helper then
# reopens and validates the receipt; no agreement environment variable crosses
# the boundary.
check_agreement() {
  local config_dir="${BB_CONFIG_DIR:-${HOME}/.config/dosaygo/bbpro}"
  local agreement_file="${config_dir}/.agreed"
  local terms_label="BrowserBox Terms"
  local version_major="${VERSION:-}"
  version_major="${version_major%%.*}"
  if [[ "$version_major" =~ ^[0-9]+$ ]]; then
    terms_label="BrowserBox v${version_major} Terms"
  fi
  if [[ "$EUID" -eq 0 && "${BBX_ADMIN_BOUNDARY:-}" == 1 ]]; then
    [[ "${BBX_ADMIN_AGREED_EMAIL:-}" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,63}$ ]] || {
      printf "${RED}Error: the authenticated operator has no valid agreement receipt.${NC}\n" >&2
      return 1
    }
    return 0
  fi
  if [[ -n "${BBX_TEST_AGREEMENT:-}" ]]; then
    local test_email="${EMAIL:-test@browserbox.io}"
    [[ "$test_email" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,63}$ ]] || {
      printf "${RED}Error: BBX_TEST_AGREEMENT requires a valid EMAIL value.${NC}\n" >&2
      return 1
    }
    if [[ ! -f "$agreement_file" ]]; then
      mkdir -p "$config_dir" || return 1
      (umask 077; printf '%s\n' "$test_email" > "$agreement_file") || return 1
    fi
    return 0
  fi
  if [[ ! -f "$agreement_file" ]]; then
      printf "${BLUE}%s:${NC} https://dosaygo.com/terms.txt\n" "$terms_label"
      printf "${BLUE}License:${NC} https://github.com/BrowserBox/BrowserBox-source/blob/main/LICENSE.md\n"
      printf "${BLUE}Privacy:${NC} https://dosaygo.com/privacy.txt\n"
      read -r -p " Agree? (yes/no): " AGREE
      [ "$AGREE" = "yes" ] || { printf "${RED}ERROR: Must agree to terms!${NC}\n"; exit 1; }

      while true; do
        read -r -p " Enter your email address: " USER_EMAIL
        if [[ "$USER_EMAIL" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,63}$ ]]; then
           break
        else
           printf "${RED}Invalid email format. Please try again.${NC}\n"
        fi
      done

      mkdir -p "$config_dir" || return 1
      (umask 077; printf '%s\n' "$USER_EMAIL" > "$agreement_file") || return 1
  fi
}

# Fleet init historically completed the ordinary caller-owned save_config
# path, so a valid LICENSE_KEY supplied for unattended setup became the
# operator's persisted credential before the first acquire. The administrative
# transition now happens earlier; retain that CLI contract with one narrow,
# atomic scalar writer. Nothing from the caller's config is executed, and the
# secret never enters bbxdo argv or its ambient privileged environment.
_bbx_persist_fleet_init_operator_config() {
  local config_dir="${BB_CONFIG_DIR:-${HOME}/.config/dosaygo/bbpro}"
  local config_file="${config_dir}/config"
  local license_key="${LICENSE_KEY:-}" existing_email="" existing_hostname=""
  local email="${EMAIL:-}" hostname="${BBX_HOSTNAME:-}" agreement_file="${config_dir}/.agreed"
  local mode="" bytes="" pending="" physical=""

  [[ -n "$license_key" ]] || return 0
  [[ "$license_key" =~ ^[A-Z0-9]{4}(-[A-Z0-9]{4}){7}$ ]] || {
    printf "${RED}Error: LICENSE_KEY has an invalid format.${NC}\n" >&2
    return 1
  }

  /bin/mkdir -p "$config_dir" || return 1
  [[ -d "$config_dir" && ! -L "$config_dir" && -O "$config_dir" ]] || {
    printf "${RED}Error: the operator config directory is unsafe.${NC}\n" >&2
    return 1
  }
  physical="$(cd "$config_dir" 2>/dev/null && pwd -P)" || return 1
  [[ "$physical" == "$config_dir" ||
      ( "$(/usr/bin/uname -s)" == Darwin && "$physical" == "/private${config_dir}" ) ]] || {
    printf "${RED}Error: the operator config directory must not use an indirect path.${NC}\n" >&2
    return 1
  }
  /bin/chmod 700 "$config_dir" || return 1

  if [[ -e "$config_file" || -L "$config_file" ]]; then
    [[ -f "$config_file" && ! -L "$config_file" && -O "$config_file" ]] || {
      printf "${RED}Error: the operator config file is unsafe.${NC}\n" >&2
      return 1
    }
    if [[ "$(/usr/bin/uname -s)" == Darwin ]]; then
      mode="$(/usr/bin/stat -f '%Lp' "$config_file" 2>/dev/null)"
    else
      mode="$(/usr/bin/stat -c '%a' "$config_file" 2>/dev/null)"
    fi
    bytes="$(/usr/bin/wc -c < "$config_file" | /usr/bin/tr -d '[:space:]')"
    if [[ ! "$mode" =~ ^[0-7]{3,4}$ || ! "$bytes" =~ ^[0-9]+$ ]] ||
        (( (8#$mode & 8#022) != 0 || bytes > 65536 )); then
      printf "${RED}Error: the operator config file is unsafe.${NC}\n" >&2
      return 1
    fi
    existing_email="$(/usr/bin/grep -E '^EMAIL=' "$config_file" 2>/dev/null | /usr/bin/head -n1 | /usr/bin/sed -E 's/^EMAIL="?([^\"]*)"?$/\1/')"
    existing_hostname="$(/usr/bin/grep -E '^BBX_HOSTNAME=' "$config_file" 2>/dev/null | /usr/bin/head -n1 | /usr/bin/sed -E 's/^BBX_HOSTNAME="?([^\"]*)"?$/\1/')"
  fi

  [[ "$existing_email" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,63}$ ]] || existing_email=""
  [[ -n "$email" ]] || email="$existing_email"
  if [[ -z "$email" && -f "$agreement_file" && ! -L "$agreement_file" ]]; then
    email="$(/usr/bin/tail -n1 "$agreement_file" 2>/dev/null | /usr/bin/tr -d '\r\n')"
  fi
  [[ -z "$email" || "$email" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,63}$ ]] || {
    printf "${RED}Error: the operator email has an invalid format.${NC}\n" >&2
    return 1
  }
  [[ "$existing_hostname" =~ ^[A-Za-z0-9._:-]{1,253}$ ]] || existing_hostname=""
  [[ -n "$hostname" ]] || hostname="$existing_hostname"
  [[ -z "$hostname" || "$hostname" =~ ^[A-Za-z0-9._:-]{1,253}$ ]] || {
    printf "${RED}Error: the BrowserBox hostname has an invalid format.${NC}\n" >&2
    return 1
  }

  pending="$(/usr/bin/mktemp "${config_file}.fleet-init.XXXXXX")" || return 1
  if ! (umask 077; printf 'EMAIL="%s"\nLICENSE_KEY="%s"\nBBX_HOSTNAME="%s"\n' \
      "$email" "$license_key" "$hostname" > "$pending"); then
    /bin/rm -f -- "$pending"
    return 1
  fi
  /bin/chmod 600 "$pending" || { /bin/rm -f -- "$pending"; return 1; }
  /bin/mv -f -- "$pending" "$config_file" || { /bin/rm -f -- "$pending"; return 1; }
}

_bbx_require_operator_sudo() {
  if [[ "$EUID" -eq 0 ]]; then
    _BBX_OPERATOR_SUDO_READY=true
    return 0
  fi
  if [[ "${BBX_SUDOLESS:-false}" == true ]]; then
    printf "${RED}Error: this system-changing command is unavailable with BBX_SUDOLESS=true.${NC}\n" >&2
    return 1
  fi
  if [[ "$_BBX_OPERATOR_SUDO_READY" == true ]]; then
    SUDO="sudo -n"
    return 0
  fi
  command -v sudo >/dev/null 2>&1 || {
    printf "${RED}Error: this command requires a separate sudo-authorized operator.${NC}\n" >&2
    return 1
  }
  if ! { [[ -x "$BBXDO_PATH" ]] &&
      sudo -n -- "$BBXDO_PATH" version >/dev/null 2>&1; } &&
      ! sudo -n true 2>/dev/null; then
    sudo -v || {
      printf "${RED}Error: sudo authorization failed.${NC}\n" >&2
      return 1
    }
  fi
  SUDO="sudo -n"
  _BBX_OPERATOR_SUDO_READY=true
}

# The existing bbx UX owns planning and diagnostics. Only this fixed,
# root-owned helper crosses into host authority; callers never resolve a
# privileged implementation through PATH or a target user's configuration.
_bbx_bbxdo() {
  if [[ "${BBX_SUDOLESS:-false}" == true ]]; then
    printf "${RED}Error: this host mutation is unavailable with BBX_SUDOLESS=true; pre-provision it in the image.${NC}\n" >&2
    return 1
  fi
  if [[ ! -x "$BBXDO_PATH" ]]; then
    printf "${RED}Error: the root-owned BrowserBox administrative helper is unavailable; run the global BrowserBox installer as an operator.${NC}\n" >&2
    return 1
  fi
  if [[ "$EUID" -eq 0 ]]; then
    "$BBXDO_PATH" "$@"
    return $?
  fi
  if command -v sudo >/dev/null 2>&1 && sudo -n -- "$BBXDO_PATH" version >/dev/null 2>&1; then
    sudo -n -- "$BBXDO_PATH" "$@"
    return $?
  fi
  _bbx_require_operator_sudo || return $?
  sudo -n -- "$BBXDO_PATH" "$@"
}

# Administrative command bodies remain in this wrapper for compatibility, but
# a non-root caller can reach them only through one exact, root-owned bbxdo
# verb. The helper re-enters with a root-only marker and a scrubbed environment.
_bbx_admin_delegate_if_needed() {
  local command="${1:-}" fleet_sub="${2:-help}"
  if [[ -n "${BBX_ADMIN_BOUNDARY:-}" ]]; then
    if [[ "${BBX_ADMIN_BOUNDARY}" != 1 || "$EUID" -ne 0 || -z "${BBX_ADMIN_OPERATOR:-}" ]]; then
      printf "${RED}Error: invalid administrative transition context.${NC}\n" >&2
      return 1
    fi
    return 0
  fi

  if _bbx_for_active; then
    case "$command" in
      setup|run|start|stop|status|ng-run|ng-start|policy)
        shift
        _bbx_bbxdo "admin.for.${command}" "$BBX_FOR_USER" "$@"
        exit $? ;;
      *)
        printf "${RED}Error: --for is not supported by command '%s'.${NC}\n" "$command" >&2
        printf "  Supported: setup, run, start, stop, status, ng-run, ng-start, policy.\n" >&2
        return 1 ;;
    esac
  fi

  case "$command" in
    stop-user|run-as|start-as)
      shift
      _bbx_bbxdo "admin.${command}" "$@"
      exit $? ;;
    fleet)
      case "$fleet_sub" in help|--help|-h) return 0 ;; esac
      case "$fleet_sub" in init|acquire|release|restart|list|status|reconcile|reap|monitor|doctor|config|routing) ;;
        *) printf "${RED}Error: unknown fleet subcommand '%s'. See: bbx fleet help${NC}\n" "$fleet_sub" >&2; return 1 ;;
      esac
      # `fleet init` owns first-run terms acceptance.  Complete it while the
      # process is still the operator; bbxdo subsequently validates the fixed
      # receipt before it admits the administrative transition.
      if [[ "$fleet_sub" == init ]]; then
        # When invoked through sudo, bbxdo validates SUDO_USER's receipt at
        # the privilege boundary. Do not prompt or write under root's HOME.
        if [[ "$EUID" -ne 0 || -z "${SUDO_USER:-}" || "$SUDO_USER" == root ]]; then
          check_agreement || return 1
          _bbx_persist_fleet_init_operator_config || return 1
        fi
      fi
      shift 2
      _bbx_bbxdo "admin.fleet.${fleet_sub}" "$@"
      exit $? ;;
  esac
}

# --for <target_user>: cross-cutting principal-switching support.
# Allows a privileged operator to run BBX commands on behalf of an
# unprivileged target runtime user. The operator supplies privilege
# for system-level work; the target user owns runtime state and processes.
BBX_FOR_USER=""
BBX_OPERATOR_USER=""

_bbx_for_active() { [[ -n "$BBX_FOR_USER" ]]; }

# The argv this invocation started with, before --for extraction. An in-band
# update re-execs the new wrapper with exactly this, so flags consumed during
# normalisation are not lost.
BBX_ORIGINAL_ARGV=("$@")

# Extract --for <user> from positional args before command dispatch.
_bbx_new_args=()
while (( $# )); do
  if [[ "$1" == "--for" ]]; then
    if [[ -z "${2:-}" ]]; then
      printf "${RED}Error: --for requires a username argument${NC}\n"
      exit 1
    fi
    BBX_FOR_USER="$2"
    shift 2
  elif [[ "$1" == --for=* ]]; then
    BBX_FOR_USER="${1#--for=}"
    if [[ -z "$BBX_FOR_USER" ]]; then
      printf "${RED}Error: --for requires a username argument${NC}\n"
      exit 1
    fi
    shift
  else
    _bbx_new_args+=("$1")
    shift
  fi
done
set -- "${_bbx_new_args[@]}"
unset _bbx_new_args

if _bbx_for_active; then
  # The same-user spelling is only a convenience alias. Normalize it before
  # any authority check so it remains fully unprivileged, including inside a
  # pre-provisioned BBX_SUDOLESS image.
  if [[ "$EUID" -eq 0 && "${BBX_ADMIN_BOUNDARY:-}" == 1 && -n "${BBX_ADMIN_OPERATOR:-}" ]]; then
    BBX_OPERATOR_USER="$BBX_ADMIN_OPERATOR"
  else
    BBX_OPERATOR_USER="$(id -un)"
  fi
  if [[ "$BBX_FOR_USER" == "$BBX_OPERATOR_USER" ]]; then
    printf "${YELLOW}Warning: --for target is the same as the operator. Running normally.${NC}\n" >&2
    BBX_FOR_USER=""
    BBX_OPERATOR_USER=""
  fi
fi

if _bbx_for_active; then
  if [[ "${BBX_SUDOLESS:-false}" == "true" ]]; then
    printf "${RED}Error: cross-user --for is unavailable with BBX_SUDOLESS=true; pre-provision and run as the target account.${NC}\n" >&2
    exit 1
  fi

  # Target user must exist
  if ! id "$BBX_FOR_USER" >/dev/null 2>&1; then
    printf "${RED}Error: --for target user '%s' does not exist.${NC}\n" "$BBX_FOR_USER"
    printf "  Create the user first, then retry.\n"
    exit 1
  fi

  # A root process is accepted only when the fixed bbxdo helper created this
  # exact transition. An ambient marker from an unprivileged caller is never
  # authority, and directly elevating the public wrapper remains unsupported.
  if [[ "$(id -u)" -eq 0 && ( "${BBX_ADMIN_BOUNDARY:-}" != 1 || -z "${BBX_ADMIN_OPERATOR:-}" ) ]]; then
    printf "${RED}Error: --for must be invoked from a non-root operator account with sudo.${NC}\n"
    exit 1
  fi
  printf "${CYAN}[--for %s] Operating on behalf of target user (operator: %s)${NC}\n" "$BBX_FOR_USER" "$BBX_OPERATOR_USER" >&2
fi

# Refuse privileged transitions before the wrapper creates config or agreement
# state. BBX_SUDOLESS is a pre-provisioned world, never a request to fall back
# to partially privileged behavior.
if [[ "${BBX_SUDOLESS:-false}" == true ]]; then
  case "${1:-}" in
    stop-user|run-as|start-as)
      printf "${RED}Error: %s is unavailable with BBX_SUDOLESS=true; use a pre-provisioned runtime account.${NC}\n" "${1:-}" >&2
      exit 1 ;;
    fleet)
      case "${2:-help}" in help|--help|-h) ;; *)
        printf "${RED}Error: fleet administration is unavailable with BBX_SUDOLESS=true; pre-provision it outside the runtime.${NC}\n" >&2
        exit 1 ;;
      esac ;;
  esac
fi

# Authenticate and re-enter before caller-owned config, agreement or update
# state is read or written. Library mode retains the function surface for
# focused tests without crossing authority.
if [[ -z "${BBX_LIB_MODE:-}" ]]; then
  _bbx_admin_delegate_if_needed "$@" || exit $?
fi

# env
export BBX_DONT_KILL_CHROME_ON_STOP="${BBX_DONT_KILL_CHROME_ON_STOP-true}"
export BBX_REQUIRE_RELEASE=1

# Map BBX_SSLCERTS_DIR to SSLCERTS_DIR for setup_nginx, tls, and Node runtime
if [[ -n "${BBX_SSLCERTS_DIR:-}" ]]; then
  export SSLCERTS_DIR="${BBX_SSLCERTS_DIR}"
fi
BBX_CALLER_HOSTNAME="${BBX_HOSTNAME:-}"
BBX_CALLER_DOMAIN="${DOMAIN:-}"
export BBX_CALLER_DOMAIN
# The two session overrides as the caller gave them, before any saved config
# is read. The caller's value wins over the saved one (load_config), and an
# explicit `bbx setup` saves exactly what the caller gave.
BBX_CALLER_USER_DATA_DIR="${BBX_USER_DATA_DIR:-}"
BBX_CALLER_ADOPT_CDP_PORT="${BBX_ADOPT_CDP_PORT:-}"
BBX_CALLER_TOR_PROXY="${TOR_PROXY:-}"

# Default paths
BBX_HOME="${HOME}/.bbx"
BBX_NEW_DIR="${BBX_HOME}/new"
readonly COMMAND_DIR="/usr/local/bin"
_bbx_fixed_global_command() {
  case "$1" in
    tls) printf '%s' '/usr/local/bin/tls' ;;
    setup_nginx) printf '%s' '/usr/local/bin/setup_nginx' ;;
    *) return 64 ;;
  esac
}
REPO_URL="https://github.com/BrowserBox/BrowserBox-source"
owner_repo="${REPO_URL#https://github.com/}"
BBX_SHARE="/usr/local/share/dosaygo"
BBX_BIN="${COMMAND_DIR}/bbx"

# Config file (secondary to test.env and login.link)
BB_CONFIG_DIR="${HOME}/.config/dosaygo/bbpro"
CONFIG_FILE="${BB_CONFIG_DIR}/config"
CERT_META_FILE="${BB_CONFIG_DIR}/tickets/cert.meta.env"
[ ! -d "$BB_CONFIG_DIR" ] && mkdir -p "$BB_CONFIG_DIR"

# A named instance's config directory records its name (bbx instance setup
# writes it; the default directory never has one). A stop raised from inside
# the instance carries only HOME, and must still stop that instance alone.
if [[ -z "${BBX_INSTANCE_NAME:-}" && -f "${BB_CONFIG_DIR}/instance.name" ]]; then
  BBX_INSTANCE_NAME="$(head -n 1 "${BB_CONFIG_DIR}/instance.name")"
  export BBX_INSTANCE_NAME
fi

# Docker containers file — commented out, not removed. Docker support may be re-enabled.
# DOCKER_CONTAINERS_FILE="$BB_CONFIG_DIR/docker_containers.json"
# [ ! -f "$DOCKER_CONTAINERS_FILE" ] && echo "{}" > "$DOCKER_CONTAINERS_FILE"

# Cloudflare tunnel PID file for background mode tracking
CF_PID_FILE="${BB_CONFIG_DIR}/cloudflared.pid"

# Sentinel file: prevents dying services from spawning a redundant `bbx stop`.
# Written by stop() before stop_bbpro; checked by branch-bbx-stop.js.
STOP_SENTINEL="${BB_CONFIG_DIR}/.stop-in-progress"

# Kill any existing Cloudflare tunnel started by bbx
# Plain bbx commands pertain to the default instance. User-wide process sweeps
# pass their pid lists through bbx_default_pids, which drops the processes of
# named instances (bbx instance run NAME). Without the instance commands
# installed it passes every pid through.
bbx_default_pids() { cat; }
_bbx_load_default_pids() {
  local lib bin_dir
  bin_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  for lib in "$bin_dir/bbx-instance.d/pids.sh" "$bin_dir/deploy-scripts/instance/pids.sh"; do
    if [[ -f "$lib" ]]; then . "$lib"; return 0; fi
  done
}

# A service command claims pm2/<service>/launch-owner (an empty directory) for
# its own run and removes it on the way out. Killed part-way it leaves the
# directory behind, and every later start and stop fails with "already owned".
# A lock is stale when it is at least 5 seconds old and no service command of
# this user is alive, or when it is older than a command can hold it (the
# 255-second settlement bound). Only an empty directory is ever removed.
_bbx_clear_stale_launch_locks() {
  local root="${BROWSERBOX_PM2_HOME:-${BB_CONFIG_DIR}/pm2}" lock now mtime age
  for lock in "$root"/*/launch-owner; do
    [[ -d "$lock" && ! -L "$lock" ]] || continue
    now="$(date +%s)"
    mtime="$(stat -f %m "$lock" 2>/dev/null || stat -c %Y "$lock" 2>/dev/null || printf '%s' "$now")"
    age=$((now - mtime))
    (( age >= 5 )) || continue
    if pgrep -u "$(id -u)" -f 'browserbox pm2 (start|stop|restart|delete)' >/dev/null 2>&1; then
      (( age > 300 )) || continue
    fi
    if rmdir "$lock" 2>/dev/null; then
      printf 'Cleared a stale launch lock (%ss old): %s\n' "$age" "$lock" >&2
    fi
  done
}

kill_cf_tunnel() {
  local quiet="${1:-}"
  if [[ -f "$CF_PID_FILE" ]]; then
    local cf_pid
    cf_pid="$(cat "$CF_PID_FILE" 2>/dev/null)"
    if [[ -n "$cf_pid" ]] && kill -0 "$cf_pid" 2>/dev/null; then
      [[ "$quiet" != "quiet" ]] && printf "${YELLOW}Stopping existing Cloudflare tunnel (PID: $cf_pid)...${NC}\n"
      kill "$cf_pid" 2>/dev/null || true
      # Wait up to 5 seconds for graceful shutdown
      local wait_count=0
      while kill -0 "$cf_pid" 2>/dev/null && [[ $wait_count -lt 10 ]]; do
        sleep 0.5
        wait_count=$((wait_count + 1))
      done
      # Force kill if still running
      if kill -0 "$cf_pid" 2>/dev/null; then
        kill -9 "$cf_pid" 2>/dev/null || true
      fi
      [[ "$quiet" != "quiet" ]] && printf "${GREEN}Cloudflare tunnel stopped.${NC}\n"
    fi
    rm -f "$CF_PID_FILE"
  fi
  # Also kill any orphan cloudflared quick-tunnel processes started by this user
  local orphans
  _bbx_load_default_pids
  orphans="$(pgrep -u "$(id -u)" -f "cloudflared.*tunnel.*--url" 2>/dev/null | bbx_default_pids || true)"
  [[ -z "$orphans" ]] || kill $orphans 2>/dev/null || true
}

# Version tracking and update lock files
# Note: VERSION_FILE and PREPARED_VERSION_FILE are deprecated in binary-based installation
# Version info is now obtained from `browserbox --version` command via get_canonical_bbx_version()
LOG_FILE="${BB_CONFIG_DIR}/update.log"
PREPARING_FILE="${BBX_HOME}/preparing"
PREPARED_FILE="${BBX_HOME}/prepared"

# Legacy note: Chai static assets used to be synchronized from a local source tree
# here. As part of the migration away from source-based installs, that logic now
# lives solely inside the binary `browserbox --install/--full-install` flow.

# Ensure installation_id exists with a UUID
ensure_installation_id() {
  local INSTALL_ID_DIR="${HOME}/.config/dosaygo/bbpro"
  local INSTALL_ID_FILE="${INSTALL_ID_DIR}/installation_id"
  
  # Create directory if it doesn't exist with owner-only permissions
  if [ ! -d "$INSTALL_ID_DIR" ]; then
    mkdir -p "$INSTALL_ID_DIR" 2>/dev/null || {
      [[ -n "$BBX_DEBUG" ]] && echo "Warning: Could not create $INSTALL_ID_DIR (may be read-only)"
      return 0
    }
    chmod 700 "$INSTALL_ID_DIR" 2>/dev/null || true
  fi
  
  # Create installation_id file if it doesn't exist
  if [ ! -f "$INSTALL_ID_FILE" ]; then
    local uuid=""
    
    # Try various methods to generate a UUID
    if command -v uuidgen >/dev/null 2>&1; then
      uuid=$(uuidgen 2>/dev/null)
    elif command -v browserbox >/dev/null 2>&1; then
      uuid=$(browserbox uuid 2>/dev/null)
    elif command -v python3 >/dev/null 2>&1; then
      uuid=$(python3 -c "import uuid; print(uuid.uuid4())" 2>/dev/null)
    elif command -v python >/dev/null 2>&1; then
      uuid=$(python -c "import uuid; print(uuid.uuid4())" 2>/dev/null)
    elif command -v node >/dev/null 2>&1; then
      uuid=$(node -e "console.log(require('crypto').randomUUID())" 2>/dev/null)
    elif command -v openssl >/dev/null 2>&1; then
      # Generate a UUID-like string using openssl
      uuid=$(openssl rand -hex 16 | sed 's/\(........\)\(....\)\(....\)\(....\)\(............\)/\1-\2-\3-\4-\5/' 2>/dev/null)
    fi
    
    if [ -n "$uuid" ]; then
      echo "$uuid" > "$INSTALL_ID_FILE" 2>/dev/null || {
        [[ -n "$BBX_DEBUG" ]] && echo "Warning: Could not write installation_id (may be read-only)"
        return 0
      }
      chmod 600 "$INSTALL_ID_FILE" 2>/dev/null || true
      [[ -n "$BBX_DEBUG" ]] && echo "Created installation_id: $uuid"
    else
      [[ -n "$BBX_DEBUG" ]] && echo "Warning: Could not generate UUID for installation_id"
    fi
  else
    [[ -n "$BBX_DEBUG" ]] && echo "installation_id already exists"
  fi
}

run_quietly() {
  if [[ -n ${BBX_DEBUG:-} ]]; then
    BBX_DEBUG="$BBX_DEBUG" "$@"
  else
    { BBX_DEBUG="$BBX_DEBUG" "$@"; } &>/dev/null
  fi
}

# -------------------------
# Pure-bash semver selector
# -------------------------

# --- in _parse_tag(), add a flag for "has explicit patch" --------------------
_parse_tag() {
  local s="$1" core pre a b c rcnum
  PAR_MAJ=0 PAR_MIN=0 PAR_PAT=0 PAR_STABLE=1 PAR_RCNUM=0
  PAR_HASPATCH=0     # <--- NEW

  [[ ${s:0:1} == "v" ]] && s="${s:1}"

  core="${s%%-*}"
  if [[ "$core" == "$s" ]]; then pre=""; else pre="${s#"$core"-}"; fi

  IFS='.' read -r a b c <<<"$core"

  [[ "$a" =~ ^[0-9]+$ ]] || return 1
  [[ "$b" =~ ^[0-9]+$ ]] || return 1
  if [[ -z "$c" ]]; then
    PAR_HASPATCH=0                  # explicit patch missing
    PAR_PAT=0
  else
    [[ "$c" =~ ^[0-9]+$ ]] || return 1
    PAR_HASPATCH=1                  # explicit patch present
    PAR_PAT=$c
  fi

  PAR_MAJ=$a
  PAR_MIN=$b

  if [[ -n "$pre" ]]; then
    if [[ "$pre" == rc ]]; then
      PAR_STABLE=0; PAR_RCNUM=0
    elif [[ "$pre" == rc.* ]]; then
      rcnum="${pre#rc.}"
      [[ "$rcnum" =~ ^[0-9]+$ ]] || return 1
      PAR_STABLE=0; PAR_RCNUM=$rcnum
    else
      return 1
    fi
  fi
  return 0
}


# --- in _better_than(), add a tie-break using PAR_HASPATCH -------------------
# Args: cMaj cMin cPat cStable cRcNum cHasPatch  bMaj bMin bPat bStable bRcNum bHasPatch
_better_than() {
  local cMaj=$1 cMin=$2 cPat=$3 cSt=$4 cRc=$5 cHP=$6
  local bMaj=$7 bMin=$8 bPat=$9 bSt=${10} bRc=${11} bHP=${12}

  # core compare
  if   (( cMaj > bMaj )); then return 0
  elif (( cMaj < bMaj )); then return 1; fi
  if   (( cMin > bMin )); then return 0
  elif (( cMin < bMin )); then return 1; fi
  if   (( cPat > bPat )); then return 0
  elif (( cPat < bPat )); then return 1; fi

  # same core: stable > rc
  if (( cSt != bSt )); then
    (( cSt > bSt )) && return 0 || return 1
  fi

  # both rc or both stable
  if (( cSt == 0 )); then
    if   (( cRc > bRc )); then return 0
    elif (( cRc < bRc )); then return 1; fi
  fi

  # FINAL TIE-BREAKER: prefer explicit patch (e.g., 2.1.0 over 2.1)
  if (( cHP != bHP )); then
    (( cHP > bHP )) && return 0 || return 1
  fi

  # equal
  return 1
}

# get_latest_release_tag_filtered <channel>
# channel: "stable" (default), "rc", or "any"
# Returns the *release* tag (not just a git tag). For "stable" we use the
# /releases/latest endpoint (non-draft, non-prerelease). For "rc" we scan
# releases for prerelease entries (or tags containing -rc). For "any" we
# scan all non-draft releases and pick the best by semver (stable > rc).
get_latest_release_tag_filtered() {
  # Skip API call if BBX_NO_UPDATE is set; allow caller-provided tag to short-circuit.
  if [[ -n "$BBX_NO_UPDATE" ]]; then
    if [[ -n "${BBX_RELEASE_TAG:-}" ]]; then
      echo "$BBX_RELEASE_TAG"
      return 0
    fi
    echo "unknown"
    return 1
  fi

  local channel="${1:-stable}"

  # Use PUBLIC_REPO for releases (releases are published to public repo, not source repo)
  local release_repo="${PUBLIC_REPO:-BrowserBox/BrowserBox}"
  local api="https://api.github.com/repos/${release_repo}"

  # For internal/non-public repos, skip strict tag validation to allow testing
  local is_internal_repo=false
  if [[ "$release_repo" != "BrowserBox/BrowserBox" ]]; then
    is_internal_repo=true
  fi

  # Curl opts (use token if present)
  local has_token=false
  local -a CURL_OPTS=( -sS --connect-timeout 8 -H "Accept: application/vnd.github+json" -H "X-GitHub-Api-Version: 2022-11-28" )
  if [[ -n "$GITHUB_TOKEN" ]]; then
    CURL_OPTS+=( -H "Authorization: Bearer $GITHUB_TOKEN" )
    has_token=true
  elif [[ -n "$GH_TOKEN" ]]; then
    CURL_OPTS+=( -H "Authorization: Bearer $GH_TOKEN" )
    has_token=true
  fi

  # Helper to safely parse tag_name (jq preferred, sed fallback)
  _extract_tag_name() {
    if command -v jq >/dev/null 2>&1; then
      jq -r '.tag_name // empty'
    else
      sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]\+\)".*/\1/p' | head -n1
    fi
  }

  # Helper to check for rate limit or other API errors
  _check_api_error() {
    local resp="$1"
    if [[ "$resp" == *'"message"'*'"API rate limit exceeded"'* ]] || [[ "$resp" == *'"message"'*'"rate limit"'* ]]; then
      echo "rate_limit"
    elif [[ "$resp" == *'"message"'*'"Not Found"'* ]]; then
      echo "not_found"
    elif [[ "$resp" == *'"message"'* ]] && [[ "$resp" != *'"tag_name"'* ]]; then
      echo "api_error"
    else
      echo "ok"
    fi
  }

  if [[ "$channel" == "stable" ]]; then
    local cache_file="${BB_CONFIG_DIR}/latest_release_${channel}.cache"
    local now ts cached
    now="$(date +%s)"
    _bbx_release_lookup_start "$cache_file"

    # GitHub's "latest" is the newest non-draft, non-prerelease release.
    local resp tag api_status
    resp="$(_bbx_latest_release_response "$release_repo")" || true
    api_status="$(_check_api_error "$resp")"

    if [[ "$api_status" == "rate_limit" ]]; then
      if [[ "$has_token" == "false" ]]; then
        printf "${YELLOW}GitHub API rate limit exceeded. Set GITHUB_TOKEN or GH_TOKEN to avoid this.${NC}\n" >&2
      else
        printf "${YELLOW}GitHub API rate limit exceeded (even with token).${NC}\n" >&2
      fi
      _bbx_update_notice "lookup_failed=rate_limit cache_used=no"
      echo "unknown - rate limited"; return 1
    elif [[ "$api_status" == "not_found" ]]; then
      [[ -n "$BBX_DEBUG" ]] && printf "${YELLOW}No releases found in repository.${NC}\n" >&2
      echo "unknown"; return 1
    elif [[ "$api_status" == "api_error" ]]; then
      [[ -n "$BBX_DEBUG" ]] && printf "${YELLOW}GitHub API error occurred.${NC}\n" >&2
      _bbx_update_notice "lookup_failed=api_error cache_used=no"
      echo "unknown"; return 1
    fi

    tag="$(printf '%s' "$resp" | _extract_tag_name)"

    # For internal repos, accept any non-draft release without strict tag validation
    if [[ "$is_internal_repo" == "true" ]]; then
      if [[ -n "$tag" && "$tag" != "null" ]]; then
        printf '%s %s\n' "$now" "$tag" >"$cache_file" || true
        echo "$tag"
        return 0
      fi
      # /releases/latest may fail for repos with only draft releases, try fetching list
      local list_resp first_non_draft
      list_resp="$(curl "${CURL_OPTS[@]}" "$api/releases?per_page=20" 2>/dev/null)" || true
      if command -v jq >/dev/null 2>&1; then
        first_non_draft="$(printf '%s' "$list_resp" | jq -r '[.[] | select(.draft==false)][0].tag_name // empty')"
      else
        # Fallback: just grab the first tag_name (less accurate but usable)
        first_non_draft="$(printf '%s' "$list_resp" | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]\+\)".*/\1/p' | head -n1)"
      fi
      if [[ -n "$first_non_draft" && "$first_non_draft" != "null" ]]; then
        printf '%s %s\n' "$now" "$first_non_draft" >"$cache_file" || true
        echo "$first_non_draft"
        return 0
      fi
    else
      # Public repo: filter out any accidental "-rc" tag names and validate semver
      if [[ -n "$tag" && "$tag" != "null" && "$tag" != *-rc* ]]; then
        # Validate with our semver parser to be safe
        if _parse_tag "$tag" && (( PAR_STABLE == 1 )); then
          printf '%s %s\n' "$now" "$tag" >"$cache_file" || true
          echo "$tag"
          return 0
        fi
      fi
    fi

    _bbx_update_notice "lookup_failed=no_valid_release cache_used=no"

    # If nothing found, fall through to failure (caller will fallback to tags)
    echo "unknown"; return 1
  fi

  # For "rc" and "any" we need to list releases and pick the best.
  # We'll iterate through all non-draft releases, filtering by channel.
  local cache_file="${BB_CONFIG_DIR}/latest_release_${channel}.cache"
  local now
  now="$(date +%s)"

  # Retain last-known metadata for diagnostics; resolve the channel afresh.
  _bbx_release_lookup_start "$cache_file"

  local resp tags best_tag="" api_status
  resp="$(_bbx_release_http "$api/releases?per_page=100" "${CURL_OPTS[@]}")" || true
  api_status="$(_check_api_error "$resp")"

  if [[ "$api_status" == "rate_limit" ]]; then
    if [[ "$has_token" == "false" ]]; then
      printf "${YELLOW}GitHub API rate limit exceeded. Set GITHUB_TOKEN or GH_TOKEN to avoid this.${NC}\n" >&2
    else
      printf "${YELLOW}GitHub API rate limit exceeded (even with token).${NC}\n" >&2
    fi
    _bbx_update_notice "lookup_failed=rate_limit cache_used=no"
    echo "unknown - rate limited"; return 1
  elif [[ "$api_status" != "ok" ]]; then
    [[ -n "$BBX_DEBUG" ]] && printf "${YELLOW}GitHub API error for channel ${channel}.${NC}\n" >&2
    _bbx_update_notice "lookup_failed=api_error cache_used=no"
    echo "unknown"; return 1
  fi

  # For internal repos, just return the first non-draft release without tag validation
  if [[ "$is_internal_repo" == "true" ]]; then
    local first_non_draft
    if command -v jq >/dev/null 2>&1; then
      first_non_draft="$(printf '%s' "$resp" | jq -r '[.[] | select(.draft==false)][0].tag_name // empty')"
    else
      first_non_draft="$(printf '%s' "$resp" | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]\+\)".*/\1/p' | head -n1)"
    fi
    if [[ -n "$first_non_draft" && "$first_non_draft" != "null" ]]; then
      printf '%s %s\n' "$now" "$first_non_draft" >"$cache_file" || true
      echo "$first_non_draft"
      return 0
    fi
    echo "unknown"; return 1
  fi

  if command -v jq >/dev/null 2>&1; then
    if [[ "$channel" == "rc" ]]; then
      tags="$(printf '%s' "$resp" | jq -r '.[] | select(.draft==false) | select(.prerelease==true or (.tag_name|test("-rc($|\\.)"))) | .tag_name')"
    else
      # any
      tags="$(printf '%s' "$resp" | jq -r '.[] | select(.draft==false) | .tag_name')"
    fi
  else
    # Very light fallback without jq: grab all tag_name lines then filter
    tags="$(printf '%s' "$resp" | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]\+\)".*/\1/p')"
    if [[ "$channel" == "rc" ]]; then
      tags="$(printf '%s\n' "$tags" | grep -E -- '-rc(\.|$)' || true)"
    fi
  fi

  # Walk tags with your semver comparator
  local bestMaj=0 bestMin=0 bestPat=0 bestStable=0 bestRc=0 bestHP=0
  local t
  while IFS= read -r t; do
    [[ -z "$t" ]] && continue
    if _parse_tag "$t"; then
      # For "any" we allow both; for "rc" we require rc; (stable handled above)
      if [[ "$channel" == "rc" && $PAR_STABLE -ne 0 ]]; then
        continue
      fi
      local cMaj=$PAR_MAJ cMin=$PAR_MIN cPat=$PAR_PAT cSt=$PAR_STABLE cRc=$PAR_RCNUM cHP=$PAR_HASPATCH
      if [[ -z "$best_tag" ]] || _better_than \
        "$cMaj" "$cMin" "$cPat" "$cSt" "$cRc" "$cHP" \
        "$bestMaj" "$bestMin" "$bestPat" "$bestStable" "$bestRc" "$bestHP"; then
        best_tag="$t"
        bestMaj=$cMaj; bestMin=$cMin; bestPat=$cPat; bestStable=$cSt; bestRc=$cRc; bestHP=$cHP
      fi
    fi
  done <<< "$tags"

  if [[ -n "$best_tag" ]]; then
    # Cache the result for rc/any channels
    printf '%s %s\n' "$now" "$best_tag" >"$cache_file" || true
    echo "$best_tag"; return 0
  fi

  _bbx_update_notice "lookup_failed=no_valid_release cache_used=no"

  echo "unknown"; return 1
}

# get_latest_tag_filtered <channel>
# (unchanged logic; still scans git tags. Kept here in case you want the updated copy.)
get_latest_tag_filtered() {
  local channel="${1:-stable}"
  local best_tag=""
  local bestMaj=0 bestMin=0 bestPat=0 bestStable=0 bestRc=0 bestHP=0
  local _hash ref tag

  while IFS=$'\t' read -r _hash ref; do
    [[ -z "$ref" ]] && continue
    tag="${ref#refs/tags/}"
    [[ "$tag" == *^{} ]] && continue

    if _parse_tag "$tag"; then
      # Filter by requested channel
      if [[ "$channel" == "stable" && $PAR_STABLE -eq 0 ]]; then
        continue
      elif [[ "$channel" == "rc" && $PAR_STABLE -ne 0 ]]; then
        continue
      fi
      local cMaj=$PAR_MAJ cMin=$PAR_MIN cPat=$PAR_PAT cSt=$PAR_STABLE cRc=$PAR_RCNUM cHP=$PAR_HASPATCH
      if [[ -z "$best_tag" ]] || _better_than \
          "$cMaj" "$cMin" "$cPat" "$cSt" "$cRc" "$cHP" \
          "$bestMaj" "$bestMin" "$bestPat" "$bestStable" "$bestRc" "$bestHP"; then
        best_tag="$t"
        bestMaj=$cMaj; bestMin=$cMin; bestPat=$cPat; bestStable=$cSt; bestRc=$cRc; bestHP=$cHP
      fi
    fi
  done

  [[ -n "$best_tag" ]] && { echo "$best_tag"; return 0; } || { echo "unknown"; return 1; }
}

# --- in get_latest_tag(), pass the new flag into comparator ------------------
# Back-compat: previous behavior was "latest (stable-preferred but could be rc)".
# We now default to "stable" to satisfy the new requirement.
get_latest_tag() {
  get_latest_tag_filtered "stable"
}

# get_latest_repo_version [stable|rc|any]
# Prefer *releases*; if unavailable, fall back to raw tags so the CLI still works.
# OPTIONAL: make tag-fallback opt-in to avoid picking non-released tags
get_latest_repo_version() {
  local channel="${1:-stable}"
  local out

  # 1) Releases first
  if out="$(get_latest_release_tag_filtered "$channel")" && [[ "$out" != "unknown" ]]; then
    echo "$out"; return 0
  fi

  # 2) If you want to REQUIRE releases, bail out here
  if [[ -n "$BBX_REQUIRE_RELEASE" ]]; then
    echo "unknown - cannot find any releases"; return 1
  fi

  # 3) Otherwise, fall back to tags
  _bbx_update_notice "fallback=git_tags"
  if out=$(timeout 7s git ls-remote --tags --refs "$REPO_URL" 2>/dev/null | get_latest_tag_filtered "$channel"); then
    echo "$out"; return 0
  fi

  echo "unknown"; return 1
}


# normalize a user-supplied version to a tag with 'v' prefix
normalize_tag() {
  local v="$1"
  if [[ "$v" =~ ^v[0-9]+\.[0-9]+(\.[0-9]+)?(-rc(\.[0-9]+)?)?$ ]]; then
    echo "$v"
  elif [[ "$v" =~ ^[0-9]+\.[0-9]+(\.[0-9]+)?(-rc(\.[0-9]+)?)?$ ]]; then
    echo "v$v"
  else
    echo ""
  fi
}

# returns 0 if tag exists in remote
tag_exists_remote() {
  local tag="$1"
  git ls-remote --tags --refs "$REPO_URL" "refs/tags/$tag" >/dev/null 2>&1
}


# Version - lazy load to avoid API call on every script run
# Only fetch version when actually needed (not during BBX_NO_UPDATE mode)
BBX_VERSION="unknown"
branch="main" # change to main for dist
if [[ "$branch" != "main" ]]; then
  export BBX_BRANCH="$branch"
fi
banner_color=$CYAN

# Helper: Get version info from version.json
# DEPRECATED: This function is no longer used in binary-based installation.
# Version info is now obtained via get_canonical_bbx_version() which calls `browserbox --version`
get_version_info() {
  local file="$1"
  if [ -f "$file" ]; then
    # Assuming version.json has { "tag": "..." }
    jq -r '.tag' "$file" 2>/dev/null || echo "unknown"
  else
    echo "unknown"
  fi
}

# Helper: Get canonical BBX version from browserbox command or fallback
get_canonical_bbx_version() {
  local version=""
  
  # Try to get version from installed browserbox (preferred) or bbpro
  local version_cmd=""
  if command -v browserbox >/dev/null 2>&1; then
    version_cmd="browserbox"
  elif command -v bbpro >/dev/null 2>&1; then
    version_cmd="bbpro"
  fi

  if [[ -n "$version_cmd" ]]; then
    local bb_output
    bb_output="$("$version_cmd" --version 2>/dev/null || true)"
    if [[ -n "$bb_output" ]]; then
      # Extract version number using regex (supports any dot-separated numeric format: X.Y, X.Y.Z, etc.)
      # Handles formats like "BrowserBox version: 15.1.2", "v15.1.2", or just "15.1.2"
      version="$(echo "$bb_output" | grep -oE '[0-9]+(\.[0-9]+)+' | head -n1)"
    fi
  fi
  
  # Fallback to BBX_VERSION if set and valid
  # Note: BBX_VERSION can be "unknown", "unknown - cannot find any releases", or a valid version
  # We explicitly exclude "unknown" and "unknown - ..." variants
  if [[ -z "$version" ]] && [[ -n "${BBX_VERSION:-}" ]] && [[ "$BBX_VERSION" != "unknown" ]] && [[ "$BBX_VERSION" != "unknown - "* ]]; then
    # Strip leading 'v' if present
    version="${BBX_VERSION#v}"
  fi
  
  # Final fallback
  if [[ -z "$version" ]]; then
    version="unknown"
  fi
  
  echo "$version"
}

# Set the canonical version for use throughout the script
VERSION="$(get_canonical_bbx_version)"

if [[ -z "${BBX_LIB_MODE:-}" ]] && { ! command -v bbpro &>/dev/null || ! test -d "${HOME}/.config/dosaygo/bbpro"; }; then
  if [[ "$1" != "install" ]] && [[ "$1" != "uninstall" ]] && [[ "$1" != "update-background" ]] && [[ "$1" != "--version" ]] && [[ "$1" != "-v" ]] && [[ "$1" != "--help" ]] && [[ "$1" != "-h" ]]; then
    banner
    printf "\n${RED}BrowserBox is not installed yet.${NC}\n"
    printf "\tRun: ${BOLD}curl --proto '=https' --tlsv1.2 -fsSLO https://browserbox.io/install.sh && bash install.sh${NC}\n"
    printf "\tIf reinstalling, run ${BOLD}bbx uninstall${NC} first.\n"
    exit 1
  fi
fi

# Check if in screen or if UTF-8 is not supported
if [ -n "$STY" ] || ! tput u8 >/dev/null 2>&1; then
  top_left="+"
  top_right="+"
  bottom_left="+"
  bottom_right="+"
  horizontal="-"
  vertical="|"
else
  top_left=$(printf "\xe2\x94\x8c")    # Upper-left corner
  top_right=$(printf "\xe2\x94\x90")   # Upper-right corner
  bottom_left=$(printf "\xe2\x94\x94") # Lower-left corner
  bottom_right=$(printf "\xe2\x94\x98") # Lower-right corner
  horizontal=$(printf "\xe2\x94\x80")  # Horizontal line
  vertical=$(printf "\xe2\x94\x82")    # Vertical line
fi

load_config() {
    # Respect caller-provided values: do not let persisted config clobber explicit env.
    local env_license_key="${LICENSE_KEY:-}"
    local env_email="${EMAIL:-}"
    local env_hostname="${BBX_CALLER_HOSTNAME:-}"
    local env_domain="${BBX_CALLER_DOMAIN:-}"

    # A typed root re-entry carries the operator's validated scalar identity
    # in its clean environment. It must never inherit a previous operator's
    # root-owned config or evaluate caller-owned config as root.
    if [[ "$EUID" -ne 0 || "${BBX_ADMIN_BOUNDARY:-}" != 1 ]]; then
        [ -f "$CONFIG_FILE" ] && source "$CONFIG_FILE"
    fi

    if [[ -n "$env_license_key" ]]; then
        LICENSE_KEY="$env_license_key"
    fi
    if [[ -n "$env_email" ]]; then
        EMAIL="$env_email"
    fi
    if [[ -n "$env_hostname" ]]; then
        BBX_HOSTNAME="$env_hostname"
    fi

    if [[ "$EUID" -ne 0 || "${BBX_ADMIN_BOUNDARY:-}" != 1 ]] && [[ -z "${EMAIL:-}" && -f "${BB_CONFIG_DIR}/.agreed" ]]; then
        local agreed_email=""
        agreed_email="$(tail -n1 "${BB_CONFIG_DIR}/.agreed" | tr -d '\r' | tr -d '\n')"
        if [[ "$agreed_email" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]]; then
            EMAIL="$agreed_email"
        fi
    fi

    # Then load runtime config, which can override for the session
    if [[ "$EUID" -ne 0 || "${BBX_ADMIN_BOUNDARY:-}" != 1 ]] && [ -f "${BB_CONFIG_DIR}/test.env" ]; then
        source "$BB_CONFIG_DIR/test.env"
        # user.env overrides survive bbx setup regeneration of test.env
        [ -f "${BB_CONFIG_DIR}/user.env" ] && source "${BB_CONFIG_DIR}/user.env" || true

        # For backward compatibility, ensure top-level vars are set from test.env
        PORT="${APP_PORT:-$PORT}"
        TOKEN="${LOGIN_TOKEN:-$TOKEN}"

        # Runtime DOMAIN is what the service reads. Persisted install identity
        # must not override a newer setup (including an explicit localhost).
        # Caller overrides are restored below.
        if [[ -n "${DOMAIN:-}" ]]; then
            BBX_HOSTNAME="$DOMAIN"
        fi
    fi

    # Configured proxies apply to curl and other child processes as well as
    # this shell. A bare user.env assignment otherwise remains shell-local.
    export http_proxy https_proxy HTTP_PROXY HTTPS_PROXY no_proxy NO_PROXY
    # Stop's native Chrome cleanup must see the same bare user.env assignment
    # as startup's existing BBX environment producer.
    [[ -z "${BBX_CALLER_USER_DATA_DIR:-}" ]] || BBX_USER_DATA_DIR="$BBX_CALLER_USER_DATA_DIR"
    export BBX_USER_DATA_DIR
    # Adopt-by-port reads the same in the environment or in the saved config.
    [[ -z "${BBX_CALLER_ADOPT_CDP_PORT:-}" ]] || BBX_ADOPT_CDP_PORT="$BBX_CALLER_ADOPT_CDP_PORT"
    [[ -z "${BBX_ADOPT_CDP_PORT:-}" ]] || export BBX_ADOPT_CDP_PORT
    # A caller-owned SOCKS endpoint (including the container destination guard)
    # must survive loading the saved setup/user configuration.
    [[ -z "${BBX_CALLER_TOR_PROXY:-}" ]] || TOR_PROXY="$BBX_CALLER_TOR_PROXY"
    export TOR_PROXY

    # Explicit overrides are authoritative, but ambient localhost does not 
    # downgrade a saved non-localhost hostname or route domain.
    if [[ -n "$env_hostname" ]]; then
        if [[ "$env_hostname" != "localhost" ]] || [[ -z "${BBX_HOSTNAME:-}" ]] || [[ "${BBX_HOSTNAME:-}" == "localhost" ]]; then
            BBX_HOSTNAME="$env_hostname"
        fi
    fi
    if [[ -n "$env_domain" ]]; then
        DOMAIN="$env_domain"
        BBX_HOSTNAME="$env_domain"
    fi

    # SSLCERTS_DIR in test.env is absolute and user-specific — it may reference
    # a different user's home (e.g. root's path from a build step). Always
    # reset to the current user's default unless BBX_SSLCERTS_DIR overrides.
    if [[ -n "${BBX_SSLCERTS_DIR:-}" ]]; then
        SSLCERTS_DIR="$BBX_SSLCERTS_DIR"
    else
        SSLCERTS_DIR="${HOME}/sslcerts"
    fi
}

load_config
# Trap EXIT signal to save config on script termination
trap save_config EXIT


save_config() {
  # Administrative re-entry stores deployment/Fleet state through its own
  # typed writers. Never persist an operator's license or identity in root's
  # personal config, where a later operator could inherit it.
  if [[ "$EUID" -eq 0 && "${BBX_ADMIN_BOUNDARY:-}" == 1 ]]; then
    return 0
  fi
  mkdir -p "$BB_CONFIG_DIR"
  chmod 700 "$BB_CONFIG_DIR"  # Restrict to owner only

  # Grab existing values from config (without sourcing / polluting env)
  local existing_key="" existing_email="" existing_hostname=""
  if [ -f "$CONFIG_FILE" ]; then
    existing_key=$(grep -E '^LICENSE_KEY=' "$CONFIG_FILE" | head -n1 | sed -E 's/^LICENSE_KEY="?([^"]*)"?$/\1/')
    existing_email=$(grep -E '^EMAIL=' "$CONFIG_FILE" | head -n1 | sed -E 's/^EMAIL="?([^"]*)"?$/\1/')
    existing_hostname=$(grep -E '^BBX_HOSTNAME=' "$CONFIG_FILE" | head -n1 | sed -E 's/^BBX_HOSTNAME="?([^"]*)"?$/\1/')
  fi

  # Decide what key to write:
  # - Prefer the current in-memory value if non-empty/valid
  # - Else keep the existing on-disk value
  # - Else write empty
  local _LIC_TO_WRITE=""
  if [[ -n "$LICENSE_KEY" && "$LICENSE_KEY" =~ ^[A-Z0-9]{4}(-[A-Z0-9]{4}){7}$ ]]; then
    _LIC_TO_WRITE="$LICENSE_KEY"
  elif [[ -n "$existing_key" && "$existing_key" =~ ^[A-Z0-9]{4}(-[A-Z0-9]{4}){7}$ ]]; then
    _LIC_TO_WRITE="$existing_key"
  else
    _LIC_TO_WRITE=""
  fi

  # Prefer in-memory EMAIL, fall back to on-disk
  local _EMAIL_TO_WRITE="${EMAIL:-$existing_email}"

  # Prefer in-memory BBX_HOSTNAME, fall back to on-disk
  local _HOST_TO_WRITE="${BBX_HOSTNAME:-$existing_hostname}"

  # Only save persistent, user-level data to the main config file.
  # Runtime data like PORT and TOKEN live in test.env.
  cat > "$CONFIG_FILE" <<EOF
EMAIL="${_EMAIL_TO_WRITE}"
LICENSE_KEY="${_LIC_TO_WRITE}"
BBX_HOSTNAME="${_HOST_TO_WRITE}"
EOF
  chmod 600 "$CONFIG_FILE"
}

ensure_nvm() {
    if [ -f "$HOME/.nvm/nvm.sh" ]; then
        source "$HOME/.nvm/nvm.sh" || { printf "${RED}Failed to source nvm.sh${NC}\n"; exit 1; }
    else
        printf "${RED}nvm not found at $HOME/.nvm/nvm.sh. Install it first.${NC}\n"
        exit 1
    fi
}

# Validate product key with server, loop until valid
validate_license_key() {
  local force_prompt="${1:-false}"  # Only force prompt if explicitly requested
  load_config

  # If no key exists or we're forcing a new one, prompt
  if [ -z "$LICENSE_KEY" ] || [ "$force_prompt" = "true" ]; then
    # Hard-fail in non-interactive contexts instead of blocking on read
    if [[ "${BBX_NONINTERACTIVE:-}" == "true" ]] || ! [[ -t 0 ]]; then
      printf "${RED}ERROR: LICENSE_KEY is empty and stdin is not a terminal.${NC}\n" >&2
      printf "${YELLOW}Set LICENSE_KEY in env or run 'bbx certify' interactively.${NC}\n" >&2
      return 1
    fi
    while true; do
      read -r -p "Enter License Key (e.g., U0TZ-GNMD-S889-RETG-YMCH-EAMR-ZOKU-2KRO): " LICENSE_KEY
      if [ -z "$LICENSE_KEY" ]; then
        printf "${RED}ERROR: License key cannot be empty. Try again.${NC}\n"
        continue
      fi
      if [[ "$LICENSE_KEY" =~ ^[A-Z0-9]{4}(-[A-Z0-9]{4}){7}$ ]]; then
        export LICENSE_KEY
        certout="$(bash -c "export LICENSE_KEY=\"$LICENSE_KEY\"; bbcertify --force-license --no-reservation 2>&1")"
        if [[ "$?" -eq 0 ]]; then
          printf "${GREEN}License key validated with server.${NC}\n"
          save_config
          return 0
        else
          printf "${RED}ERROR: License key invalid or server unreachable. Try again.${NC}\n"
          echo "Certification output: $certout"
          LICENSE_KEY=""
        fi
      else
        printf "${RED}ERROR: Invalid format. Must be 8 groups of 4 uppercase A-Z0-9 characters, separated by hyphens.${NC}\n"
        LICENSE_KEY=""
      fi
    done
  else
    # Validate existing key
    export LICENSE_KEY
    certout="$(bash -c "export LICENSE_KEY=\"$LICENSE_KEY\"; bbcertify --force-license --no-reservation 2>&1")"
    if [[ "$?" -eq 0 ]]; then
      printf "${GREEN}Existing product key is valid.${NC}\n"
      return 0
    else
      printf "${RED}Current product key ($LICENSE_KEY) is invalid. Run 'bbx certify' to update it.${NC}\n"
      echo "Certification output: $certout"
      return 1
    fi
  fi
}

# Box drawing helper function
draw_box() {
    local text="$1"
    if [[ -n "$BBX_DEBUG" ]]; then
      echo "Skipping draw box for debug, just outputting message..." >&2
      echo "$text"
      return 0
    fi
    local padding_left=1  # Left padding space
    local padding_right=1 # Right padding space
    local line text_width=0
    while IFS= read -r line; do
        if (( ${#line} > text_width )); then
            text_width=${#line}
        fi
    done <<< "$text"
    local inner_width=$((text_width + padding_left + padding_right)) # Space inside borders

    # Start with a newline to separate from previous output
    printf "\n"
    # Draw top border
    printf "  %s" "$top_left"
    for i in $(seq 1 "$inner_width"); do
        printf "%s" "$horizontal"
    done
    printf "%s\n" "$top_right"
    # Draw each text line with the same padding and width.
    while IFS= read -r line; do
        printf "  %s" "$vertical"
        printf "%${padding_left}s" " "
        printf "%-${text_width}s" "$line"
        printf "%${padding_right}s" " "
        printf "%s\n" "$vertical"
    done <<< "$text"
    # Draw bottom border
    printf "  %s" "$bottom_left"
    for i in $(seq 1 "$inner_width"); do
        printf "%s" "$horizontal"
    done
    printf "%s\n" "$bottom_right"
    # End with a newline for clean separation
    printf "\n"
}

# Get system hostname
get_system_hostname() {
    # Try HOSTNAME env var, then uname -n, then /proc/sys/kernel/hostname, then fallback
    local host="${HOSTNAME}"
    if [ -z "$host" ] && command -v uname &>/dev/null; then
        host=$(uname -n)
    fi
    if [ -z "$host" ] && [ -f /proc/sys/kernel/hostname ]; then
        host=$(cat /proc/sys/kernel/hostname)
    fi
    echo "${host:-unknown}"
}

# Normalize hostnames for local/direct use paths.
# Wildcard hostnames are not valid literal host entries or local links.
normalize_hostname_for_local_use() {
  local hostname="$1"
  if [[ "$hostname" == *"*"* ]]; then
    printf 'localhost\n'
    return 0
  fi
  printf '%s\n' "$hostname"
}

# Wrapper for getent-like functionality without installing getent
getent_hosts() {
  local hostname="$1"
  # If on macOS, etc, manually search /etc/hosts
  if ! command -v getent &>/dev/null; then
    awk -v h="$hostname" '
      /^[[:space:]]*#/ { next }
      {
        for (i = 2; i <= NF; i++) {
          if ($i == h) {
            print
            break
          }
        }
      }
    ' /etc/hosts || echo ""
  else
    getent hosts "$hostname" || echo ""
  fi
}

# Check if hostname is local
is_ip_literal() {
  local hostname="$1"
  # IPv4
  if [[ "$hostname" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
    return 0
  fi
  # IPv6
  if [[ "$hostname" == *:* ]]; then
    return 0
  fi
  return 1
}

# Returns 0 if the given IP address is private/loopback/link-local, 1 if public.
is_private_ip() {
  local ip="$1"
  # IPv4 private ranges
  if [[ "$ip" =~ ^(127\.|10\.|192\.168\.|172\.(1[6-9]|2[0-9]|3[0-1])\.|169\.254\.|0\.) ]]; then
    return 0
  fi
  # IPv6 loopback and link-local
  if [[ "$ip" == "::1" ]] || [[ "$ip" =~ ^[Ff][Ee]80: ]] || [[ "$ip" =~ ^[Ff][CcDd] ]]; then
    return 0
  fi
  return 1
}

is_special_local_hostname() {
  local hostname="$1"
  # These identities are local by contract, not by failed public DNS lookup.
  # Keep this check ahead of every resolver call: .test in particular is the
  # default BrowserBox development identity and must never stall startup on
  # A/AAAA queries.
  case "$hostname" in
    localhost|*.localhost|*.local|*.lan|*.home|*.internal|*.test|*.example|*.invalid|*.onion|*.home.arpa) return 0 ;;
    *.*) return 1 ;;
    *) return 0 ;; # Unqualified machine names are local identities.
  esac
}

is_local_hostname() {
  local hostname="$1"
  local resolved_ips ip
  local has_valid_result=0

  # IP literals: public IPs get LE via acme.sh (shortlived), private → mkcert
  if is_ip_literal "$hostname"; then
    if is_private_ip "$hostname"; then
      return 0  # local → mkcert
    fi
    return 1    # public IP → handled specially in tls script
  fi

  is_special_local_hostname "$hostname" && return 0

  # Use the host's configured resolver so internal and split-horizon names work.
  if command -v getent >/dev/null 2>&1; then
    resolved_ips="$(getent ahosts "$hostname" 2>/dev/null | awk '{print $1}' | sort -u || true)"
  elif command -v dig >/dev/null 2>&1; then
    resolved_ips="$({ dig +short A "$hostname"; dig +short AAAA "$hostname"; } 2>/dev/null | grep -E '^[0-9a-fA-F:.]+$' | sort -u || true)"
  elif command -v host >/dev/null 2>&1; then
    resolved_ips="$(host "$hostname" 2>/dev/null | awk '/has (IPv6 )?address/{print $NF}' | sort -u || true)"
  else
    resolved_ips="$(getent_hosts "$hostname" | awk '{print $1}' | sort -u || true)"
  fi
  if [[ -n "$resolved_ips" ]]; then
    has_valid_result=1
    while IFS= read -r ip; do
      ip="${ip%.}"
      if ! is_private_ip "$ip"; then
        return 1 # At least one public address requires public TLS handling.
      fi
    done <<< "$resolved_ips"
  fi

  # If all results were private or none resolved, treat as local
  if [[ "$has_valid_result" -eq 1 ]]; then
    return 0 # All IPs private => local
  fi

  # Fallback: check /etc/hosts (or similar)
  ip=$(getent_hosts "$hostname" | awk '{print $1}' | head -n1)
  ip="${ip%.}"
  if [[ -z "$ip" ]]; then
    return 0 # Unresolvable => local
  fi
  if [[ "$ip" =~ ^(127\.|10\.|192\.168\.|172\.(1[6-9]|2[0-9]|3[0-1])\.|::1$|fe80:) ]]; then
    return 0 # Local
  fi

  return 1 # Public
}

# Ensure hostname is in /etc/hosts, allowing whitespace but not comments
hosts_entry_exists() {
  local ip="$1"
  local hostname="$2"
  awk -v ip="$ip" -v h="$hostname" '
    /^[[:space:]]*#/ { next }
    $1 == ip {
      for (i = 2; i <= NF; i++) {
        if ($i == h) {
          found = 1
          exit
        }
      }
    }
    END { exit(found ? 0 : 1) }
  ' /etc/hosts
}

ensure_hosts_entry() {
  local h="$1"
  local need_v4="" need_v6=""
  hosts_entry_exists "127.0.0.1" "$h" || need_v4=true
  hosts_entry_exists "::1" "$h" || need_v6=true
  [[ -n "$need_v4$need_v6" ]] || return 0

  _bbx_bbxdo hosts.ensure "$h" || {
    printf "${RED}Error: adding %s to /etc/hosts requires an authorized operator.${NC}\n" "$h" >&2
    return 1
  }
}

# Load the shared dependency boundary only when a command needs it.
ensure_deps() {
    local bin_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
    local helper="$bin_dir/bbx-dependencies"
    [[ -f "$helper" ]] || helper="$bin_dir/deploy-scripts/_dependencies.sh"
    source "$helper"
    local -a deps=("curl" "rsync"
      "debian:netcat-openbsd,redhat:nmap-ncat,darwin:netcat/nc"
      "debian:ncat,redhat:nmap/ncat,darwin:nmap/ncat" "at" "unzip"
      "debian:dnsutils,redhat:bind-utils,darwin:bind/dig" "git" "openssl"
      "darwin:coreutils/timeout")
    # sg is a Linux-only convenience for entering the tor group without a new
    # login. macOS has no sg executable and the Tor path already runs directly
    # there, so requiring it makes an otherwise healthy setup impossible.
    [[ "$(uname -s)" == Darwin ]] || deps+=("debian:login,redhat:util-linux/sg")
    local dep parsed tool_name missing=""
    for dep in "${deps[@]}"; do
      parsed="$(parse_dep "$dep")" || return 1
      tool_name="${parsed#*:}"
      if ! command -v "$tool_name" >/dev/null 2>&1; then
        # Package managers execute maintainer scripts and therefore cannot be
        # made meaningfully safe through a command-name sudoers allowlist.
        # Authenticate the invoking operator only when repair is actually
        # needed; a sudoless image must have provisioned the dependency first.
        missing="$tool_name"
        break
      fi
    done
    [[ -n "$missing" ]] || return 0
    if [[ "${BBX_SUDOLESS:-false}" == true ]]; then
      printf "${RED}Error: missing dependency %s; BBX_SUDOLESS=true requires it to be pre-provisioned.${NC}\n" "$missing" >&2
      return 1
    fi
    if [[ "$(uname -s)" == Darwin ]]; then
      # Homebrew is operator-owned and refuses root. This is not a privileged
      # helper path; every Linux host mutation goes through bbxdo below.
      ensure_named_deps "${deps[@]}" || return $?
    else
      _bbx_bbxdo host.ensure core || return $?
    fi
    for dep in "${deps[@]}"; do
      parsed="$(parse_dep "$dep")" || return 1
      tool_name="${parsed#*:}"
      command -v "$tool_name" >/dev/null 2>&1 || {
        printf "${RED}Error: dependency repair completed without required tool %s.${NC}\n" "$tool_name" >&2
        return 1
      }
    done
}

# Chrome refuses these ports (ERR_UNSAFE_PORT); the 1024+ entries of
# Chromium's net/base/port_util.cc kRestrictedPorts.
BBX_CHROME_UNSAFE_PORTS=" 1719 1720 1723 2049 3659 4045 5060 5061 6000 6566 6665 6666 6667 6668 6669 6697 10080 "

# Print the ports of a main port's block (port-2..port+2, port-3000) that Chrome
# refuses; prints nothing when the whole block is safe.
_port_block_unsafe() {
  local port="$1" candidate
  for candidate in $((port-2)) $((port-1)) "$port" $((port+1)) $((port+2)) $((port-3000)); do
    [[ "$BBX_CHROME_UNSAFE_PORTS" == *" $candidate "* ]] && printf '%s ' "$candidate"
  done
  return 0
}

# A main port is usable when its 5-port block (port-2..port+2) and its CDP
# endpoint (port-3000, at least 1024) are all ports Chrome accepts and none
# has a listener on loopback.
_port_block_free() {
  local port="$1"
  local cdp_port=$((port-3000))
  [ "$cdp_port" -lt 1024 ] && return 1
  [ -n "$(_port_block_unsafe "$port")" ] && return 1
  local i
  for ((i=-2; i<=2; i++)); do
    bash -c "exec 6<>/dev/tcp/127.0.0.1/$((port+i))" 2>/dev/null && return 1
  done
  ! bash -c "exec 6<>/dev/tcp/127.0.0.1/$cdp_port" 2>/dev/null
}

# find_free_port_block [random]: the first free block scanning up from 4026, or
# with "random" a randomly placed one (falling back to the scan if none is
# found). Random blocks stay below the ephemeral ranges (Linux 32768+, macOS
# and Windows 49152+) so outgoing connections cannot claim them later.
find_free_port_block() {
  local start_port=4024
  local end_port=65533
  local port attempt
  if [[ "${1:-}" == random ]]; then
    for ((attempt=0; attempt<200; attempt++)); do
      port=$(( 10026 + (RANDOM * 32768 + RANDOM) % (32765 - 10026 + 1) ))
      if _port_block_free "$port"; then
        echo "$port"
        return 0
      fi
    done
  fi
  for ((port=start_port+2; port<=end_port-2; port++)); do
    if _port_block_free "$port"; then
      echo "$port"
      return 0
    fi
  done
  printf "${RED}No free 5-port block + CDP endpoint (port-3000) found between 4024-65533.${NC}\n"
  exit 1
}

# --free-port for a launch that also takes --port: the random block setup
# picks, announced on stderr, and never both. $1 is non-empty when --port was given.
_bbx_free_port_choice() {
  if [[ -n "${1:-}" ]]; then
    printf "${RED}Error: use either --port or --free-port, not both${NC}\n"
    return 1
  fi
  local chosen
  chosen="$(find_free_port_block random)" || { printf "%s\n" "$chosen"; return 1; }
  printf "${GREEN}Using free port block %s-%s (Chrome %s)${NC}\n" "$((chosen-2))" "$((chosen+2))" "$((chosen-3000))" >&2
  printf "%s\n" "$chosen"
}

# Test port accessibility via firewall
test_port_access() {
    local port="$1"
    printf "${YELLOW}Testing port $port accessibility...${NC}\n"

    # Start ncat in the background
    pkill ncat &>/dev/null
    (echo -e "HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nOK" | ncat -l "$port" >/dev/null 2>&1) &
    local pid=$!
    # Ensure ncat is killed on exit
    trap "kill $pid &>/dev/null" RETURN

    # Wait for the port to become available, with a timeout
    local attempts=0
    local max_attempts=10 # 5 seconds max wait (10 * 0.5s)
    while ! curl --noproxy '*' -s --max-time 2 "http://localhost:$port" | grep -q "OK"; do
        kill $pid &>/dev/null
        ((attempts++))
        if [ "$attempts" -ge "$max_attempts" ]; then
            printf "${RED}Port $port did not become available in time.${NC}\n"
            return 1
        fi
        sleep 0.5
        printf "${YELLOW}Testing port $port accessibility...${NC}\n"
        (echo -e "HTTP/1.1 200 OK\r\nContent-Length: 2\r\n\r\nOK" | ncat -l "$port" >/dev/null 2>&1) &
        pid=$!
    done

    kill $pid &>/dev/null

    printf "${GREEN}Port $port is accessible.${NC}\n"
    return 0
}

# Wait for BrowserBox to be ready on a local port.
# Usage: wait_for_local_ready <port> <http|https> [max_wait_seconds]
wait_for_local_ready() {
  local port="$1"
  local scheme="${2:-https}"
  local max_wait="${3:-90}"
  local interval=2
  local elapsed=0
  local curl_args=(--noproxy '*' -s -o /dev/null --connect-timeout 2 --max-time 3 --head)
  [[ "$scheme" == "https" ]] && curl_args+=(-k)

  printf "${YELLOW}Waiting for BrowserBox to be ready on port ${port} (${scheme})...${NC}\n"
  _bbx_progress ready-wait

  while [ $elapsed -lt $max_wait ]; do
    if curl "${curl_args[@]}" "${scheme}://127.0.0.1:${port}/" 2>/dev/null; then
      printf "${GREEN}BrowserBox is ready on port ${port} (${elapsed}s)${NC}\n"
      _bbx_progress ready
      return 0
    fi
    sleep "$interval"
    elapsed=$((elapsed + interval))
  done

  printf "${RED}BrowserBox did not become ready on port ${port} within ${max_wait}s${NC}\n"
  _bbx_failure ready-timeout
  return 1
}

# Ensure setup_tor is run for the user (assume global, check Tor service)
ensure_setup_tor() {
    local user="$1"
    local tor_is_running=false
    if [[ "$(uname -s)" == "Darwin" ]]; then
        command -v tor >/dev/null || brew install tor || return 1
        command -v gtimeout >/dev/null || brew install coreutils || return 1
        source "$(dirname "$(command -v torbb)")/_tor_macos.sh" || return 1
        macos_tor_ensure_version
        return $?
    else
        # Ubuntu's tor.service stays "active" once the package has started Tor, so a
        # Tor that never opened the control port is not "running" for our purposes.
        if systemctl is-active tor >/dev/null 2>&1 &&
           (exec 3<>/dev/tcp/127.0.0.1/"${TOR_CONTROL_PORT:-9051}") 2>/dev/null; then
            tor_is_running=true
        fi
    fi
    if ! $tor_is_running || ! command -v tor >/dev/null 2>&1; then
        printf "${YELLOW}Setting up Tor for user $user...${NC}\n"
        PATH="/opt/homebrew/bin:/usr/local/bin:$PATH" setup_tor "$user" || {
          printf "${RED}Failed to setup Tor for %s${NC}\n" "$user"
          exit 1
        }
    fi
}

# Ensure cloudflared is installed
ensure_cloudflared() {
    if command -v cloudflared >/dev/null 2>&1; then
        return 0
    fi

    printf "${YELLOW}cloudflared not found. Installing...${NC}\n" >&2
    _bbx_progress cloudflared-install >&2

    if [[ "$(uname -s)" == "Darwin" ]]; then
        if command -v brew >/dev/null 2>&1; then
            brew install cloudflared || {
                printf "${RED}Failed to install cloudflared via Homebrew${NC}\n" >&2
                return 1
            }
        else
            printf "${RED}Homebrew not found. Please install cloudflared manually from:${NC}\n" >&2
            printf "https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/install-and-setup/installation/\n" >&2
            return 1
        fi

    else
        _bbx_bbxdo tool.ensure cloudflared || return $?
        hash -r
    fi

    if ! command -v cloudflared >/dev/null 2>&1; then
        printf "${RED}cloudflared installation failed validation${NC}\n" >&2
        return 1
    fi

    printf "${GREEN}cloudflared installed successfully (%s)${NC}\n" "$(cloudflared --version 2>&1 | head -1)" >&2
    _bbx_progress cloudflared-installed >&2
    return 0
}

install_bbx() {
    has_browser_dep() {
        # Respect explicit CHROME_PATH if set and executable
        if [[ -n "${CHROME_PATH:-}" && -x "${CHROME_PATH}" ]]; then
            return 0
        fi
        local candidates=(
            google-chrome-stable
            google-chrome
            chromium-browser
            chromium
            /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome
        )
        for c in "${candidates[@]}"; do
            if command -v "$c" >/dev/null 2>&1; then
                return 0
            fi
        done
        return 1
    }

    has_cert_dep() {
        command -v mkcert >/dev/null 2>&1 && return 0
        command -v certbot >/dev/null 2>&1 && return 0
        return 1
    }

    local pending_note="${HOME}/.config/dosaygo/bbpro/.full-install-pending"
    needs_full_install() {
        # A full install that did not finish leaves a note: do it again.
        # Installs from older versions have no note and take the update path.
        if [[ -f "$pending_note" && ! -L "$pending_note" ]]; then
            return 0
        fi
        # If browserbox binary missing, or core deps missing, we must do full install.
        if ! command -v browserbox >/dev/null 2>&1; then
            return 0
        fi
        if ! has_browser_dep; then
            return 0
        fi
        if ! has_cert_dep; then
            return 0
        fi
        return 1
    }

    # 1. Loop Protection
    if [[ -n "$BBX_INSTALL_GUARD" ]]; then
        return 0
    fi
    export BBX_INSTALL_GUARD="true"

    # 2. Path Detection
    local is_update=false
    if needs_full_install; then
        is_update=false
    else
        is_update=true
    fi

    banner
    check_agreement
    pre_install || return 0
    load_config
    ensure_deps || return $?
    ensure_installation_id

  printf "${GREEN}Installing BrowserBox CLI (bbx)...${NC}\n"

  local platform
  platform=$(detect_platform)
  local tag="${BBX_RELEASE_TAG:-}"
  if [[ -z "$tag" ]]; then
    if [[ -n "${BBX_NO_UPDATE:-}" ]]; then
      echo -e "${RED}BBX_NO_UPDATE is set; provide BBX_RELEASE_TAG to install without hitting release APIs.${NC}" >&2
      return 1
    fi
    tag=$(get_latest_release "$PUBLIC_REPO")
  fi

    # 3. Idempotency & Download
    local current_ver
    current_ver=$(get_binary_version)
    local norm_tag="${tag#v}"
    local norm_curr="${current_ver#v}"

    local exe_to_run=""

    if [[ "$norm_curr" == "$norm_tag" ]] && binary_exists; then
         printf "${GREEN}BrowserBox binary $tag is already installed.${NC}\n"
         exe_to_run="$BINARY_PATH"
    else
         exe_to_run=$(download_binary "$platform" "$tag")
         exit_status=$?

         # Sanitize: output should be a single line path
         exe_to_run=$(echo "$exe_to_run" | tail -n1 | tr -d '[:space:]')

         if [[ $exit_status -ne 0 ]] || [[ -z "$exe_to_run" ]] || [[ ! -f "$exe_to_run" ]]; then
             printf "${RED}Download failed.${NC}\n"
             if [[ -n "$BBX_DEBUG" ]]; then echo "Debug: Download output was: $exe_to_run" >&2; fi
             exit 1
         fi

          # Download and install release manifest for integrity verification
          printf "${YELLOW}Downloading release manifest...${NC}\n"
          local temp_manifest_dir
          temp_manifest_dir="$(mktemp -d)"
          if ! download_release_manifest "$tag" "$temp_manifest_dir"; then
            printf "${RED}Failed to download the signed release manifest.${NC}\n"
            rm -rf "$temp_manifest_dir"
            rm -f "$exe_to_run"
            return 1
          fi
          local artifact_key
          case "$platform" in
            macos) artifact_key="darwin-arm64" ;;
            linux) artifact_key="linux-$(linux_release_arch)" ;;
            *) printf "${RED}Unsupported install platform: %s${NC}\n" "$platform"; rm -rf "$temp_manifest_dir"; rm -f "$exe_to_run"; return 1 ;;
          esac
          if ! verify_release_bundle "${temp_manifest_dir}/release.manifest.json" "${temp_manifest_dir}/release.manifest.json.sig" "$exe_to_run" "$artifact_key"; then
            # A checksum/signature failure on a mirrored artifact is treated as
            # a mirror problem, not a release problem: retry once from GitHub
            # before refusing. A genuine bad release fails both times.
            if asset_retry_on_github; then
              printf "${YELLOW}Mirror artifact failed verification; retrying from GitHub...${NC}\n" >&2
              rm -rf "$temp_manifest_dir"
              rm -f "$exe_to_run"
              temp_manifest_dir="$(mktemp -d)"
              exe_to_run=$(download_binary "$platform" "$tag")
              exe_to_run=$(echo "$exe_to_run" | tail -n1 | tr -d '[:space:]')
            fi
            if [[ -z "$exe_to_run" ]] || [[ ! -f "$exe_to_run" ]] \
               || ! download_release_manifest "$tag" "$temp_manifest_dir" \
               || ! verify_release_bundle "${temp_manifest_dir}/release.manifest.json" "${temp_manifest_dir}/release.manifest.json.sig" "$exe_to_run" "$artifact_key"; then
              printf "${RED}Downloaded BrowserBox failed integrity verification; refusing to install.${NC}\n"
              rm -rf "$temp_manifest_dir"
              rm -f "$exe_to_run"
              return 1
            fi
          fi
          if ! install_release_manifest_from_dir "$temp_manifest_dir"; then
            printf "${RED}Failed to install the verified release manifest.${NC}\n"
            rm -rf "$temp_manifest_dir"
            rm -f "$exe_to_run"
            return 1
          fi
          rm -rf "$temp_manifest_dir"
    fi

    # 4. Config inputs
    local install_hostname="${BBX_INSTALL_HOSTNAME:-${BBX_HOSTNAME:-}}"
    local install_email="${BBX_INSTALL_EMAIL:-${BBX_EMAIL:-${EMAIL:-}}}"
    local default_hostname
    default_hostname=$(get_system_hostname)
    if [ -z "$install_hostname" ]; then
      if [[ -n "$BBX_TEST_AGREEMENT" ]]; then
        install_hostname="localhost"
      else
        read -r -p "Enter hostname (default: $default_hostname): " install_hostname
      fi
    fi
    install_hostname="${install_hostname:-$default_hostname}"

    if is_local_hostname "$install_hostname"; then
        ensure_hosts_entry "$install_hostname" || return $?
    fi

    if [ -z "$install_email" ]; then
      read -r -p "Enter your email for Let's Encrypt and BrowserBox terms agreement (required): " install_email
    fi
    if [[ -z "$install_email" ]]; then
      echo "An email is required for terms agreement and Let's Encrypt." >&2
      exit 1
    fi
    if [[ ! "$install_email" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]]; then
      echo "Error: '$install_email' is not a valid email address." >&2
      exit 1
    fi

    BBX_INSTALL_HOSTNAME="$install_hostname"
    BBX_HOSTNAME="$install_hostname"
    BBX_INSTALL_EMAIL="$install_email"
    BBX_EMAIL="$install_email"
    EMAIL="$install_email"

    # 5. Execute
    if [[ "$is_update" == "true" ]]; then
        printf "${YELLOW}BrowserBox detected in PATH. Running update setup (--install)...${NC}\n"
        "$exe_to_run" --install
    else
        printf "${YELLOW}BrowserBox not found in PATH. Running full setup (--full-install)...${NC}\n"
        mkdir -p "${pending_note%/*}" && : > "$pending_note" || true
        yes yes 2>/dev/null | BBX_INSTALL_HOSTNAME="$install_hostname" BBX_HOSTNAME="$install_hostname" BBX_INSTALL_EMAIL="$install_email" BBX_EMAIL="$install_email" EMAIL="$install_email" "$exe_to_run" --full-install "$install_hostname" "$install_email"
    fi
    local install_exit=$?

    # Cleanup temp file
    if [[ "$exe_to_run" != "$BINARY_PATH" && -f "$exe_to_run" ]]; then
        rm -f "$exe_to_run"
    fi

    [ $install_exit -eq 0 ] || { printf "${RED}Installation failed${NC}\n"; exit 1; }
    rm -f "$pending_note"

    if [[ -z "$BBX_TEST_AGREEMENT" && ! -x "$BBX_BIN" ]]; then
      printf "${RED}Verified native installation did not publish the global bbx command at %s.${NC}\n" "$BBX_BIN" >&2
      return 1
    fi

    save_config

    # FIX: Re-read the version from the newly installed binary for the success message
    local final_ver
    if command -v bbpro >/dev/null 2>&1; then
       final_ver=$(browserbox --version 2>/dev/null | grep -oE '[0-9]+(\.[0-9]+)+' | head -n1)
    fi
    # Fallback to tag if binary check fails
    final_ver="${final_ver:-$tag}"

    printf "${GREEN}bbx $final_ver installed successfully! Run 'bbx --help' for usage.${NC}\n"
}

configure_setup_hostname_transport() {
  local setup_hostname="$1"
  local backend_scheme="$2"

  if [[ -n "${BBX_CLOUD_RUN:-}" ]] || [[ "${BBX_FLY:-}" == "true" ]]; then
    printf "${YELLOW}Cloud/Fly detected; skipping /etc/hosts and TLS setup.${NC}\n"
    return 0
  fi
  if [[ "$backend_scheme" == "http" ]]; then
    if is_local_hostname "$setup_hostname"; then
      ensure_hosts_entry "$setup_hostname" || return $?
    fi
    printf "${YELLOW}HTTP backend selected; external edge owns DNS routing and TLS for %s.${NC}\n" "$setup_hostname"
    return 0
  fi
  if ! is_local_hostname "$setup_hostname"; then
    printf "${BLUE}DNS Note:${NC} Ensure an A/AAAA record points from $setup_hostname to this machine's IP.\n"
    wait_for_hostname "$setup_hostname" || {
      printf "${RED}Hostname $setup_hostname not resolving${NC}\n"
      return 1
    }
  else
    ensure_hosts_entry "$setup_hostname" || return $?
  fi
  EMAIL="${EMAIL}" BB_USER_EMAIL="${EMAIL}" tls "$setup_hostname" || {
    printf "${RED}Hostname $setup_hostname certificate not acquired${NC}\n"
    return 1
  }
}

setup() {
  if _bbx_for_active; then
    _for_setup "$@"
    return $?
  fi

  load_config
  # `bbx setup` typed by the caller saves the overrides the caller gave, and
  # drops saved ones the caller no longer gives. A setup made by start or
  # restart keeps what the saved config holds.
  if [[ -n "${_bbx_setup_explicit:-}" ]]; then
    _bbx_setup_explicit=""
    BBX_USER_DATA_DIR="$BBX_CALLER_USER_DATA_DIR"
    BBX_ADOPT_CDP_PORT="$BBX_CALLER_ADOPT_CDP_PORT"; export BBX_ADOPT_CDP_PORT
  fi
  # Initialize local variables from config or defaults
  local port="${PORT:-$(find_free_port_block)}"
  local hostname="${BBX_HOSTNAME:-$(get_system_hostname)}"
  local token=""
  local zeta_mode=""
  local backend_scheme="" # Will be 'http' or 'https'
  local flipbook_record_dir=""
  local flipbook_description=""
  local free_port=""
  local port_explicit=""

  # Capture original arguments to pass to run() later
  local original_args=("$@")

  while [ $# -gt 0 ]; do
    case "$1" in
      --port|-p)
        if [ -z "$2" ]; then
          printf "${RED}Error: Option $1 requires an argument${NC}\n"
          printf "Usage: bbx setup [--port <p> | --free-port] [--hostname <h>] [--token <t>] [--zeta] [--backend <http|https>]${NC}\n"
          exit 1
        fi
        port="$2"
        port_explicit="true"
        shift 2
        ;;
      --free-port)
        free_port="true"
        shift
        ;;
      --hostname|-h)
        if [ -z "$2" ]; then
          printf "${RED}Error: Option $1 requires an argument${NC}\n"
          printf "Usage: bbx setup [--port <p> | --free-port] [--hostname <h>] [--token <t>] [--zeta] [--backend <http|https>]${NC}\n"
          exit 1
        fi
        hostname="$2"
        shift 2
        ;;
      --token|-t)
        if [ -z "$2" ]; then
          printf "${RED}Error: Option $1 requires an argument${NC}\n"
          printf "Usage: bbx setup [--port <p> | --free-port] [--hostname <h>] [--token <t>] [--zeta] [--backend <http|https>]${NC}\n"
          exit 1
        fi
        token="$2"
        shift 2
        ;;
      --zeta|-z)
        zeta_mode="true"
        shift
        ;;
      --http-only|-o) # Kept for backward compatibility
        backend_scheme="http"
        shift
        ;;
      --backend)
        if [[ "$2" != "http" && "$2" != "https" ]]; then
            printf "${RED}Error: --backend value must be 'http' or 'https'${NC}\n"
            exit 1
        fi
        backend_scheme="$2"
        shift 2
        ;;
      --flipbook-record)
        if [ -z "$2" ]; then
          printf "${RED}Error: --flipbook-record requires a directory path${NC}\n"
          exit 1
        fi
        flipbook_record_dir="$2"
        shift 2
        ;;
      --flipbook-description)
        if [ -z "$2" ]; then
          printf "${RED}Error: --flipbook-description requires a text argument${NC}\n"
          exit 1
        fi
        flipbook_description="$2"
        shift 2
        ;;
      *)
        printf "${RED}Unknown option: $1${NC}\n"
        printf "Usage: bbx setup [--port <p> | --free-port] [--hostname <h>] [--token <t>] [--zeta] [--backend <http|https>]${NC}\n"
        exit 1
        ;;
    esac
  done

  if [[ -n "$free_port" ]]; then
    if [[ -n "$port_explicit" ]]; then
      printf "${RED}Error: use either --port or --free-port, not both${NC}\n"
      exit 1
    fi
    port="$(find_free_port_block random)" || { printf "%s\n" "$port"; exit 1; }
    printf "${GREEN}Using free port block %s-%s (Chrome %s)${NC}\n" "$((port-2))" "$((port+2))" "$((port-3000))" >&2
  fi

  if ! [[ "$port" =~ ^[0-9]+$ ]] || [ "$port" -lt 1024 ] || [ "$port" -gt 65535 ]; then
    printf "${RED}Invalid port: $port. Must be between 1024 and 65535.${NC}\n"
    exit 1
  fi
  local unsafe_ports
  unsafe_ports="$(_port_block_unsafe "$port")"
  if [[ -n "$unsafe_ports" ]]; then
    printf "${RED}Port $port uses ports Chrome refuses to connect to (ERR_UNSAFE_PORT): ${unsafe_ports% }. Choose another port or use --free-port.${NC}\n"
    exit 1
  fi

  local normalized_hostname
  normalized_hostname="$(normalize_hostname_for_local_use "$hostname")"
  if [[ "$hostname" != "$normalized_hostname" ]]; then
    printf "${YELLOW}Wildcard hostname '%s' is not valid for setup; using 'localhost' instead.${NC}\n" "$hostname"
  fi
  hostname="$normalized_hostname"

  # Argument and address validation is deliberately complete before the first
  # dependency repair or local state mutation. A typo must not install host
  # packages, create an installation identity, or disturb a running session.
  if (( ${#hostname} < 1 || ${#hostname} > 253 )) ||
      [[ ! "$hostname" =~ ^[A-Za-z0-9._:-]+$ ]] || [[ "$hostname" == -* ]]; then
    printf "${RED}Invalid hostname: %s${NC}\n" "$hostname" >&2
    return 1
  fi
  ensure_deps || return $?
  ensure_installation_id

  # Cleanse stale stop sentinel only after the requested replacement has
  # passed its pure grammar/range checks.
  rm -f "$STOP_SENTINEL"

  # These are now local to setup; they will be written to test.env
  local setup_port="$port"
  local setup_hostname="$hostname"
  local setup_token="${token:-$(openssl rand -hex 16)}"

  if [[ -z "$setup_token" ]]; then
    setup_token="$(openssl rand -hex 16)"
  fi

  printf "${YELLOW}Setting up BrowserBox on $setup_hostname:$setup_port...${NC}\n"
  _bbx_progress setup-begin
  if [[ -n "$zeta_mode" ]] && [[ "$setup_hostname" == "localhost" ]]; then
    printf "${YELLOW}localhost is incompatible with zeta mode due to widespread conventions against *.localhost subdomains. Changing hostname to bbx.test\n"
    setup_hostname="bbx.test"
  fi
  if [[ "$setup_hostname" == *".local" ]] && [[ "$(uname -s)" == "Darwin" ]]; then
    printf "${YELLOW}On macOS .local domains are incompatible as they are reserved for Apple's Bonjour mDNS service.\n"
    read -r -p "Enter a new hostname: " new_hostname
    if [[ "$new_hostname" == *".local" ]]; then 
      new_hostname="${new_hostname}.test"
    fi
    setup_hostname="${new_hostname}"
  fi
  # The direct-IP container starts immediately after setup. Issue its public
  # certificate during start, alongside the required license certification.
  if [[ "${BBX_CONTAINER:-}" != "true" || "${BBX_CLOUD_AGENT:-}" != "true" || "${BBX_CLOUD_ACCESS:-}" != "direct-ip" ]] &&
      [[ "${BBX_SETUP_PREFLIGHTED_TRANSPORT:-}" != "${setup_hostname}|${backend_scheme}" ]]; then
    configure_setup_hostname_transport "$setup_hostname" "$backend_scheme" || exit 1
  fi

  # Cloud workers immediately run the reservation-owning certification in
  # bbx start; avoid a second, non-reserving server round trip during setup.
  if [[ "${BBX_CLOUD_AGENT:-}" != "true" && "${BBX_SETUP_PREFLIGHTED_LICENSE:-false}" != true ]] && ! validate_license_key; then
    printf "${RED}License key invalid or missing. Run 'bbx activate' or go to dosaygo.com to get a valid key.${NC}\n"
  fi

  pkill ncat &>/dev/null;
  for i in {-2..2}; do
    test_port_access $((setup_port+i)) || { printf "${RED}Quit software using these ports, or adjust firewall to allow ports $((setup_port-2))-$((setup_port+2))/tcp${NC}\n"; exit 1; }
  done
  # An adopted browser already listens on its own port; BrowserBox launches none.
  if [[ -z "${BBX_ADOPT_CDP_PORT:-}" ]] || ! [[ "$BBX_ADOPT_CDP_PORT" =~ ^[0-9]{1,5}$ ]] ||
      ((10#$BBX_ADOPT_CDP_PORT < 1 || 10#$BBX_ADOPT_CDP_PORT > 65535)); then
    test_port_access $((setup_port-3000)) || { printf "${RED}CDP port $((setup_port-3000)) blocked${NC}\n"; exit 1; }
  fi

  # Persist hostname so save_config (EXIT trap) writes it to disk
  BBX_HOSTNAME="$setup_hostname"

  # Build the command arguments for setup_bbpro
  local setup_args=("--port" "$setup_port" "--token" "$setup_token")
  if [[ -n "$zeta_mode" ]]; then
    setup_args+=("--zeta")
  fi
  if [[ -n "$backend_scheme" ]]; then
    setup_args+=("--backend" "$backend_scheme")
  fi

  # Call setup_bbpro, which writes to test.env
  BBX_HOSTNAME="${BBX_HOSTNAME}" BBX_MINIMAL_MODE="${BBX_MINIMAL_MODE:-}" \
    BBX_DISABLE_DOCS="${BBX_DISABLE_DOCS:-}" BBX_DOC_SERVICE="${BBX_DOC_SERVICE:-}" BBX_SERVICES="${BBX_SERVICES:-}" \
    LICENSE_KEY="${LICENSE_KEY}" \
    BBX_USER_DATA_DIR="${BBX_USER_DATA_DIR:-}" BBX_ADOPT_CDP_PORT="${BBX_ADOPT_CDP_PORT:-}" \
    setup_bbpro "${setup_args[@]}" || { printf "${RED}Setup failed${NC}\n"; exit 1; }

  # Append flipbook recording env vars to test.env if requested
  if [[ -n "$flipbook_record_dir" ]]; then
    mkdir -p "$flipbook_record_dir" || { printf "${RED}Cannot create flipbook directory: %s${NC}\n" "$flipbook_record_dir"; exit 1; }
    flipbook_record_dir="$(cd "$flipbook_record_dir" && pwd)"
    printf '\nexport BBX_FLIPBOOK_DIR=%q\n' "$flipbook_record_dir" >> "${BB_CONFIG_DIR}/test.env"
    if [[ -n "$flipbook_description" ]]; then
      printf 'export BBX_FLIPBOOK_DESCRIPTION=%q\n' "$flipbook_description" >> "${BB_CONFIG_DIR}/test.env"
    fi
    printf "${GREEN}Flipbook recording enabled → %s${NC}\n" "$flipbook_record_dir"
  fi

  # This configuration belongs to whoever asked for it: an explicit `bbx setup`
  # owns the system configuration, while a run command that calls setup for its
  # own transport owns that transport's profile instead.
  _bbx_own_config "${BBX_CONFIG_OWNER_OVERRIDE:-setup}"

  # After setup_bbpro succeeds, reload config to get the new runtime values
  load_config

  printf "${GREEN}Setup complete.${NC}\n"
  _bbx_progress setup-complete
  draw_box "Login Link: $(cat "$BB_CONFIG_DIR/login.link" 2>/dev/null || echo "https://$setup_hostname:$setup_port/login?token=$setup_token")"
  if [[ -n "$zeta_mode" ]]; then
    printf "${PURPLE}[ZETA MODE]${NC}${BOLD} Your login link above WILL change. Await the run command for your correct login link.\n"
  fi
}

restart() {
  # Resolve the typed configuration before stop retires the current session.
  local owner launcher
  owner="$(_bbx_config_owner)"
  case "$owner" in
    setup) launcher=run ;;
    cf) launcher=cf_run ;;
    tor) launcher=tor_run ;;
    ng) launcher=ng_run ;;
    zt) launcher=zt_run ;;
    win9x) launcher=win9x_run ;;
    *)
      printf "Unknown configuration type '%s'; BrowserBox was not stopped. Run 'bbx setup' to select the system configuration.\n" "$owner" >&2
      return 1
      ;;
  esac
  printf "Restarting BrowserBox using the %s configuration.\n" "$owner"
  stop || return $?
  "$launcher" "$@"
}

# An explicit start address must configure the actual listener, not only the
# printed login link. Reuse setup as the sole writer of test.env and tls owner.
_bbx_prepare_run_address() {
  local hostname="$1" port="$2"
  [[ "$hostname" == "${DOMAIN:-${BBX_HOSTNAME:-}}" && "$port" == "${APP_PORT:-${PORT:-}}" ]] && return 0
  if ! [[ "$port" =~ ^[0-9]+$ ]] || (( port < 1024 || port > 65535 )); then
    printf 'Invalid start port: %s. Must be between 1024 and 65535.\n' "$port" >&2
    return 1
  fi
  if (( ${#hostname} < 1 || ${#hostname} > 253 )) ||
      [[ ! "$hostname" =~ ^[A-Za-z0-9._:-]+$ ]] || [[ "$hostname" == -* ]]; then
    printf 'Invalid start hostname: %s.\n' "$hostname" >&2
    return 1
  fi
  local unsafe_ports current_port backend_scheme=https
  unsafe_ports="$(_port_block_unsafe "$port")"
  if [[ -n "$unsafe_ports" ]]; then
    printf 'Start port %s includes Chrome-restricted ports: %s\n' "$port" "${unsafe_ports% }" >&2
    return 1
  fi
  ensure_deps || return $?
  current_port="${APP_PORT:-${PORT:-}}"
  if [[ "$port" != "$current_port" ]] && ! _port_block_free "$port"; then
    printf 'The requested port block for %s is unavailable; BrowserBox was not stopped.\n' "$port" >&2
    return 1
  fi
  [[ "${BBX_HTTP_ONLY:-}" == true ]] && backend_scheme=http

  # Provision and prove all fallible external prerequisites while the current
  # session is still healthy. setup receives exact receipts so it does not
  # repeat the network/authority transitions after stop.
  local preflight_rc=0
  configure_setup_hostname_transport "$hostname" "$backend_scheme" || {
    preflight_rc=$?
    printf 'The requested address could not be provisioned; BrowserBox was not stopped.\n' >&2
    return "$preflight_rc"
  }
  BBX_NONINTERACTIVE=true validate_license_key || {
    preflight_rc=$?
    printf 'The requested address was not applied because license validation failed; BrowserBox was not stopped.\n' >&2
    return "$preflight_rc"
  }
  local -a args=(--hostname "$hostname" --port "$port" --token "$TOKEN")
  [[ -n "${HOST_PER_SERVICE:-}" ]] && args+=(--zeta)
  if [[ "$backend_scheme" == http ]]; then args+=(--backend http); else args+=(--backend https); fi
  if [[ -n "${BBX_FLIPBOOK_DIR:-}" ]]; then
    args+=(--flipbook-record "$BBX_FLIPBOOK_DIR" --flipbook-description "${BBX_FLIPBOOK_DESCRIPTION:-}")
  fi
  printf 'Applying the requested start address: %s:%s\n' "$hostname" "$port"
  stop || return $?
  BBX_SETUP_PREFLIGHTED_TRANSPORT="${hostname}|${backend_scheme}" \
    BBX_SETUP_PREFLIGHTED_LICENSE=true setup "${args[@]}" || return $?
}

run() {
  banner

  if _bbx_for_active; then
    _for_run "$@"
    return $?
  fi

  # A plain start uses the system configuration, whatever a transport left
  # behind last time. A composing launcher (ng_run) retains its own type.
  _bbx_adopt_config "${BBX_CONFIG_OWNER_OVERRIDE:-setup}"
  load_config
  ensure_installation_id

  # Cleanse stale stop sentinel (e.g. from a crash during previous stop)
  rm -f "$STOP_SENTINEL"

  # Ensure setup has been run
  local first_setup=""
  if [ -z "$PORT" ] || [ -z "$BBX_HOSTNAME" ] || [[ ! -f "${BB_CONFIG_DIR}/test.env" ]] ; then
    printf "${YELLOW}BrowserBox not fully set up. Running 'bbx setup' first...${NC}\n"
    # Setup gets only the address options it shares with run; anything else is
    # a start argument it would refuse as unknown.
    local -a first_setup_args=()
    local first_setup_at
    for ((first_setup_at = 1; first_setup_at <= $#; first_setup_at++)); do
      case "${!first_setup_at}" in
        --port|-p|--hostname|-h)
          local first_setup_value=$((first_setup_at + 1))
          case "${!first_setup_at}" in
            --port|-p) first_setup_args+=(--port "${!first_setup_value:-}") ;;
            *) first_setup_args+=(--hostname "${!first_setup_value:-}") ;;
          esac
          first_setup_at=$first_setup_value ;;
        --free-port) first_setup_args+=(--free-port) ;;
      esac
    done
    setup "${first_setup_args[@]}" || return $?
    first_setup=true
    load_config
    # After setup, the values in test.env are the source of truth, so we don't need to re-parse args
    # But if setup calls run (like in ng_run), we need to avoid an infinite loop.
    # The setup function now handles this flow.
    if [[ "${FUNCNAME[1]}" != "main" && "${FUNCNAME[1]}" != "" ]]; then
      return 0
    fi
  fi

  local zeta_mode="${HOST_PER_SERVICE}"
  local http_only="${BBX_HTTP_ONLY}"

  if [[ -n "$zeta_mode" ]] && [[ ! -f "${BB_CONFIG_DIR}/hosts.env" ]]; then
    printf "${RED}No hosts file: --zeta mode requires a hosts.env file in your config directory (${BB_CONFIG_DIR}).${NC}\n"
    exit 1
  fi

  # Default values from loaded config
  local port="${PORT}"
  local hostname="${BBX_HOSTNAME}"
  local address_requested=false
  local port_explicit="" free_port=""
  local run_args=() # Store args to pass to bbpro

  # Explicit address changes update this launch type through setup.
  local temp_args=("$@")
  local clean_args=()
  for arg in "${temp_args[@]}"; do
      # This is a simple way to filter out --port from being passed to bbpro
      # A more robust solution would handle --port=value too
      if [[ "$arg" != "--port" && "$arg" != "-p" && ! "$arg" =~ ^[0-9]+$ ]]; then
          clean_args+=("$arg")
      fi
  done


  while [ $# -gt 0 ]; do
    case "$1" in
      --port|-p)
        if [ -z "$2" ]; then
          printf "${RED}Error: Option $1 requires an argument${NC}\n"
          printf "Usage: bbx run [--port|-p <port> | --free-port] [--hostname|-h <hostname>]\n"
          exit 1
        fi
        port="$2"
        port_explicit=true
        address_requested=true
        shift 2
        ;;
      --free-port)
        free_port=true
        shift
        ;;
      --hostname|-h)
        if [ -z "$2" ]; then
          printf "${RED}Error: Option $1 requires an argument${NC}\n"
          printf "Usage: bbx run [--port|-p <port> | --free-port] [--hostname|-h <hostname>]\n"
          exit 1
        fi
        hostname="$2"
        address_requested=true
        shift 2
        ;;
      *)
        # Pass unknown args to bbpro
        run_args+=("$1")
        shift
        ;;
    esac
  done

  hostname="$(normalize_hostname_for_local_use "$hostname")"

  # A first-time setup above already took --free-port and chose the block.
  if [[ -n "$free_port" && -z "$first_setup" ]]; then
    port="$(_bbx_free_port_choice "$port_explicit")" || { printf "%s\n" "$port"; exit 1; }
    address_requested=true
  fi

  if $address_requested; then
    _bbx_prepare_run_address "$hostname" "$port" || return $?
    hostname="${DOMAIN:-$hostname}"
    port="${APP_PORT:-$port}"
  fi

  # Use the determined port and hostname for this run
  PORT="$port"
  BBX_HOSTNAME="$hostname"

  if [[ -z "${LICENSE_KEY:-}" ]]; then
    printf "${RED}No LICENSE_KEY found for this shell/session.${NC}\n"
    printf "${YELLOW}Set LICENSE_KEY in env or run 'bbx certify' once to persist it in ${CONFIG_FILE}.${NC}\n"
    exit 1
  fi

  if [[ -n "$zeta_mode" ]]; then
    printf "${PURPLE}[ZETA MODE] BrowserBox is running with a tunnel or reverse-proxy.${NC}\n"
  fi
  printf "${YELLOW}Starting BrowserBox on $hostname:$port...${NC}\n"
  _bbx_progress start-begin

  # A restored run-type profile may need a different certificate even when
  # no form field changed. tls admits the existing pair for this hostname.
  local backend_scheme=https
  [[ -n "$http_only" ]] && backend_scheme=http
  export LICENSE_KEY
  local cert_log CERT_PID _cert_t0 transport_rc=0
  cert_log="$(rm -f /tmp/bbx-certify-XXXXXX.log 2>/dev/null; mktemp /tmp/bbx-certify-XXXXXX.log)"
  if [[ "${BBX_CONTAINER:-}" == "true" && "${BBX_CLOUD_AGENT:-}" == "true" && "${BBX_CLOUD_ACCESS:-}" == "direct-ip" && -z "$zeta_mode" ]]; then
    printf "${YELLOW}[startup] Certifying license...${NC}\n"
    _bbx_progress certify-begin
    env BBX_NONINTERACTIVE=true bbcertify > "$cert_log" 2>&1 &
    CERT_PID=$!
    _cert_t0=$SECONDS
  fi
  # ng-run owns admission for its generated service hostnames and wildcard.
  if [[ -z "$zeta_mode" ]]; then
    configure_setup_hostname_transport "$hostname" "$backend_scheme" || transport_rc=$?
  fi
  if (( transport_rc != 0 )) && [[ -z "$CERT_PID" ]]; then
    rm -f "$cert_log"
    return "$transport_rc"
  fi

  export HOST_PER_SERVICE BBX_HTTP_ONLY;
  # Use python3 for ms precision; fall back to seconds on systems without it
  _ms() { python3 -c 'import time; print(int(time.time()*1000))' 2>/dev/null || echo $(( $(date +%s) * 1000 )); }
  local _run_t0; _run_t0=$(_ms)

  # Certification owns ticket/reservation publication. Await its successful
  # completion before services can read files left by a previous invocation.
  if [[ -z "$CERT_PID" ]]; then
    printf "${YELLOW}[startup] Certifying license...${NC}\n"
    _bbx_progress certify-begin
    env BBX_NONINTERACTIVE=true bbcertify > "$cert_log" 2>&1 &
    CERT_PID=$!
    _cert_t0=$SECONDS
  fi

  # Wait for background certification to complete (bounded: 120s)
  printf "${YELLOW}[startup] Waiting for license certification...${NC}\n"
  _bbx_progress certify-wait
  local _cert_timeout=120
  while kill -0 "$CERT_PID" 2>/dev/null; do
    if (( SECONDS - _cert_t0 >= _cert_timeout )); then
      printf "${RED}License certification timed out after %ds.${NC}\n" "$_cert_timeout"
      _bbx_failure certify-timeout
      printf "${YELLOW}Cert log:${NC}\n"
      tail -20 "$cert_log"
      kill "$CERT_PID" 2>/dev/null
      rm -f "$cert_log"
      exit 1
    fi
    sleep 1
  done
  # Collect exit status
  if ! wait "$CERT_PID"; then
    printf "${RED}License check failed. Run 'bbx activate' or go to dosaygo.com.${NC}\n"
    _bbx_failure license-refused
    printf "${YELLOW}Cert log:${NC}\n"
    tail -20 "$cert_log"
    rm -f "$cert_log"
    exit 1
  fi
  rm -f "$cert_log"
  printf "${GREEN}[startup] License certified.${NC}\n"
  _bbx_progress certified
  if [[ -f "$CERT_META_FILE" ]]; then
    # shellcheck disable=SC1090
    source "$CERT_META_FILE"
    export BBX_RESERVATION_CODE BBX_RESERVED_SEAT_ID BBX_TICKET_ID BBX_TICKET_SLOT
  fi
  # Wait for certification even on a TLS failure, so the container's existing
  # exit owner can release any reservation that certification created.
  (( transport_rc == 0 )) || return "$transport_rc"

  _bbx_clear_stale_launch_locks
  # Start bbpro — keep stderr visible so failures aren't silent
  printf "${YELLOW}[startup] Starting BrowserBox services...${NC}\n"
  _bbx_progress services-begin
  local bbpro_log; bbpro_log="$(rm -f /tmp/bbx-bbpro-XXXXXX.log 2>/dev/null; mktemp /tmp/bbx-bbpro-XXXXXX.log)"
  local bbpro_rc
  if [[ -n ${BBX_DEBUG:-} ]]; then
    BBX_DEBUG="$BBX_DEBUG" env BBX_NONINTERACTIVE=true bbpro "${run_args[@]}" 2>&1 | tee "$bbpro_log"
    bbpro_rc=${PIPESTATUS[0]}
  else
    env BBX_NONINTERACTIVE=true bbpro "${run_args[@]}" > "$bbpro_log" 2>&1
    bbpro_rc=$?
  fi
  if [[ "$bbpro_rc" -ne 0 ]]; then
    printf "${RED}Failed to start BrowserBox (exit %d). Last output:${NC}\n" "$bbpro_rc"
    _bbx_failure services-failed
    tail -20 "$bbpro_log"
    rm -f "$bbpro_log"
    exit 1
  fi
  [[ -n "${BBX_DEBUG:-}" ]] || grep '^\[perf\] ' "$bbpro_log" >&2 || true
  rm -f "$bbpro_log"
  [[ -n "${BBX_DEBUG:-}" ]] && printf "${YELLOW}[startup] bbpro returned at $(( $(_ms) - _run_t0 ))ms${NC}\n"

  # Reload config to get the final token from the newly created test.env
  load_config
  BBX_HOSTNAME="$hostname"

  local login_link=""
  local login_scheme="https"
  if [[ -n "$http_only" ]]; then
    login_scheme="http"
  fi
  if [[ -n "$zeta_mode" ]]; then
    source "${BB_CONFIG_DIR}/hosts.env"
    local addr_var_name="ADDR_${PORT}"
    local zeta_host="${!addr_var_name}"

    if [[ -z "$zeta_host" ]]; then
      printf "${RED}Error: Could not find host for port ${PORT} in hosts.env file (variable ${addr_var_name}).${NC}\n" >&2
      exit 1
    fi
    login_link="${login_scheme}://${zeta_host}/login?token=${TOKEN}"
    _bbx_publish_login_link "$login_link" || return 1
  else
    # Always construct the local link from the current hostname/port.
    # Do NOT read login.link here — it may contain a stale CF/tor URL
    # from a previous cf-run or tor-run which would show a broken link.
    login_link="${login_scheme}://${hostname}:${port}/login?token=${TOKEN}"
    _bbx_publish_login_link "$login_link" || return 1
  fi

  draw_box "Login Link: ${login_link}"
  _bbx_audio_startup_warning
  if [[ -n "$zeta_mode" ]]; then
    printf "${PURPLE}[ZETA MODE] Your Zeta Mode Login Link is above.${NC}\n\n"
  fi
  if [[ -n "${BBX_FLIPBOOK_DIR:-}" ]]; then
    printf "${YELLOW}  ■ Flipbook recording to: ${BBX_FLIPBOOK_DIR}${NC}\n"
  fi
}

# Configuration memory: each run type remembers its own, and none of them
# pollute another.
#
# test.env is the system's configuration. `bbx setup` writes it, and the run
# commands are conveniences that configure-and-start, so each of them writes it
# too: cf needs an http backend, ng needs zeta, tor appends a proxy, zt points
# the hostname at the tunnel. But only setup writes test.env, and run() calls
# setup only when test.env is ABSENT - so without this a transport's
# configuration simply stayed. A tunnel run left every later direct start
# serving plain HTTP for real (src/common.js GO_SECURE), an nginx run left the
# install in zeta mode, a ZeroTier run left a rotated token.
#
# The rule: memory persists within a run type and does not cross between them.
# Every run type has a profile. At launch the live test.env is filed under
# whichever run type last wrote it, and the launching type's own profile is
# loaded. Nothing is rolled back and nothing is thrown away.
#
# That last part is the point. A rollback has to happen on stop, and stop is a
# path that may never run - a crash, a reboot, a tunnel that outlives the GUI
# that started it - and a rollback that does run is blind: it reverts changes it
# never knew about, including a deliberate `bbx setup` made mid-session. Filing
# by owner happens on launch, which is the path that always runs, and destroys
# nothing.
#
# `run`/`start` shares the `setup` profile: that is the system configuration and
# a plain start is the run type that uses it unmodified. user.env is the
# operator's own overrides and is never touched by any of this.

_bbx_config_profile() { printf '%s/test.env.profile.%s' "${BB_CONFIG_DIR}" "$1"; }

# Which run type wrote the live test.env.
#
# The marker is a COMMENT, not an `export`. test.env is sourced - by
# load_config, and by the run commands before they launch - so an exported
# marker would end up in the environment of every child process, bbpro and
# Chrome included. A bookkeeping note about which run type owns a file has no
# business in the browser's environment.
#
# An unmarked file predates this mechanism, or came from a fleet/target-user
# path, and counts as the system configuration - which is what it is.
_bbx_config_owner() {
  local live="${BB_CONFIG_DIR}/test.env" owner=""
  if [[ -f "$live" ]]; then
    owner="$(sed -n 's/^# bbx-config-owner: //p' "$live" | tail -n1)"
  fi
  printf '%s' "${owner:-setup}"
}

# Record that the live test.env belongs to <tag>, and remember it as that run
# type's profile. Idempotent: calling it twice in one launch is harmless.
_bbx_own_config() {
  local tag="$1" live="${BB_CONFIG_DIR}/test.env"
  [[ -f "$live" ]] || return 0
  local tmp="${live}.owner.$$"
  grep -v '^# bbx-config-owner:' "$live" > "$tmp" 2>/dev/null || : > "$tmp"
  printf '\n# bbx-config-owner: %s\n' "$tag" >> "$tmp"
  mv -- "$tmp" "$live" || { rm -f -- "$tmp"; return 1; }
  cp -- "$live" "$(_bbx_config_profile "$tag")" 2>/dev/null || true
}

# At the head of a run command: file the live configuration under its owner,
# then load this run type's own. Call it before load_config.
_bbx_adopt_config() {
  local tag="$1" live="${BB_CONFIG_DIR}/test.env"
  # Retire anything left by the earlier rollback-on-stop mechanism. Nothing is
  # restored from it; the profiles are the record now, and a blind restore is
  # exactly what this replaces.
  rm -f -- "${live}".pre-* 2>/dev/null
  [[ -f "$live" ]] || return 0
  local owner; owner="$(_bbx_config_owner)"
  cp -- "$live" "$(_bbx_config_profile "$owner")" 2>/dev/null || true
  [[ "$owner" == "$tag" ]] && return 0
  local mine; mine="$(_bbx_config_profile "$tag")"
  if [[ -f "$mine" ]]; then
    cp -- "$mine" "$live" 2>/dev/null || return 0
    printf "${YELLOW}Loaded the %s configuration; %s had it last.${NC}\n" "$tag" "$owner"
  fi
}

_bbx_tor_print_login() {
  local login_link="$1" anonymize="$2" onion="$3"
  printf "${GREEN}BrowserBox with Tor started.${NC}\n"
  draw_box "Login Link: $login_link"
  # Being reached as an onion site and loading pages through Tor are
  # independent; say which of the two this session has.
  {
    if [[ "$onion" == true ]]; then
      printf "${PURPLE}Onion site:${NC}   on  - this BrowserBox is reachable at its .onion login link\n"
    else
      printf "${PURPLE}Onion site:${NC}   off - this BrowserBox is reached at its ordinary address (--no-onion)\n"
    fi
    if [[ "$anonymize" == true ]]; then
      printf "${PURPLE}Tor browsing:${NC} on  - pages you open load through Tor, including .onion sites\n"
      if [[ -n "${BBX_ADOPT_CDP_PORT:-}" ]]; then
        printf "${YELLOW}The browser on port %s (BBX_ADOPT_CDP_PORT) is not used: it was not started with Tor routing. BrowserBox started its own browser.${NC}\n" "$BBX_ADOPT_CDP_PORT"
      fi
    else
      printf "${PURPLE}Tor browsing:${NC} off - pages you open load directly, not through Tor (--no-darkweb)\n"
    fi
  } >&2
  {
    printf '%b' "$PURPLE"
    draw_box "Tor Browser + local mkcert certificates
Use 'trust certificate' beside 'toggle audio' in
BrowserBox's status line to download this server's CA.
On another device, install and trust that CA first.
On macOS / Windows, open Tor Browser's about:config:
  security.enterprise_roots.enabled = true
Fully quit and restart Tor Browser before reconnecting.
This trusts OS-installed CAs; reset to false to undo."
    printf '%b' "$NC"
  } >&2

}

tor_run() {
  banner
  _bbx_adopt_config tor
  load_config
  ensure_deps || return $?

  local anonymize=true onion=true
  local tor_port="" tor_free_port=""
  while [ $# -gt 0 ]; do
    case "$1" in
      --anonymize) anonymize=true; shift ;;
      --clearnet-only) anonymize=false; shift ;;
      --no-darkweb) anonymize=false; shift ;;
      --no-anonymize) anonymize=false; shift ;;
      --onion) onion=true; shift ;;
      --no-onion) onion=false; shift ;;
      --port|-p)
        [[ $# -ge 2 ]] || { printf 'Tor --port requires a value.\n' >&2; return 1; }
        tor_port="$2"; shift 2 ;;
      --free-port) tor_free_port=true; shift ;;
      *) printf "${RED}Unknown option: $1${NC}\n"; exit 1 ;;
    esac
  done
  if ! $anonymize && ! $onion; then
    printf "${RED}ERROR: At least one of --anonymize or --onion must be enabled.${NC}\n"
    exit 1
  fi

  # Trigger setup if not fully configured
  if [ -z "$PORT" ] || [ -z "$BBX_HOSTNAME" ] || [[ ! -f "${BB_CONFIG_DIR}/test.env" ]] ; then
    printf "${YELLOW}BrowserBox not fully set up. Running 'bbx setup' first...${NC}\n"
    setup || return $?
    load_config
  fi

  # Each OS user gets its own block: --port names one, otherwise a random free
  # one is chosen (--free-port says so explicitly), on every platform.
  if [[ -n "$tor_port" && -n "$tor_free_port" ]]; then
    printf 'Use either --port or --free-port, not both.\n' >&2; return 1
  fi
  if [[ -n "$tor_port" ]]; then
    if ! [[ "$tor_port" =~ ^[1-9][0-9]{3,4}$ ]] || (( tor_port < 4024 || tor_port > 65533 )); then
      printf 'Tor main port must be between 4024 and 65533.\n' >&2; return 1
    fi
    _port_block_free "$tor_port" || { printf 'The requested port block is unavailable or unsafe.\n' >&2; return 1; }
    PORT="$tor_port"
  else
    PORT="$(find_free_port_block random)" || return 1
  fi
  printf "${GREEN}Using free port block %s-%s (Chrome %s)${NC}\n" "$((PORT-2))" "$((PORT+2))" "$((PORT-3000))" >&2

  [ -n "$TOKEN" ] || TOKEN=$(openssl rand -hex 16)
  printf "${YELLOW}Starting BrowserBox with ${NC}${PURPLE}Tor${NC}${YELLOW}...${NC}\n"
  _bbx_progress tor-begin
  ensure_setup_tor "$(whoami)" || return 1

  local TOR_CONTROL_PORT=9051 TOR_SOCKS_PORT=9050
  local in_tor_group=false
  if [[ "$(uname -s)" == Darwin ]]; then
    # The private job has not started yet. No shared cookie or group discovery.
    in_tor_group=true
  else
    COOKIE_AUTH_FILE=$(find_tor_cookie)
    if [[ -z "$COOKIE_AUTH_FILE" ]]; then
      TORDIR="/var/lib/tor"
      COOKIE_AUTH_FILE="$TORDIR/control_auth_cookie"
    else
      TORDIR="$(dirname "$COOKIE_AUTH_FILE")"
    fi
    TOR_GROUP=$(ls -ld "$TORDIR" 2>/dev/null | awk '{print $4}')
    if [[ -z "$TOR_GROUP" || "$TOR_GROUP" == root ]]; then
      TOR_GROUP=$(getent group | grep -E '^(tor|debian-tor|toranon):' | cut -d: -f1 | head -n1)
    fi
    TOR_GROUP="${TOR_GROUP:-debian-tor}"
    if id -nG | grep -qw "$TOR_GROUP"; then
      in_tor_group=true
    fi
  fi


  # For --no-onion mode: use a plain setup so existing TLS certs and DOMAIN are
  # preserved. TOR_PROXY is injected into test.env after setup.
  # For full --onion mode: pass --ontor so setup_bbpro configures tor-sslcerts;
  # torbb will override SSLCERTS_DIR per-onion address via torbb.env.
  local setup_cmd="setup_bbpro --port $PORT --token $TOKEN"
  if $anonymize && $onion; then
      setup_cmd="$setup_cmd --ontor"
  fi
  if ! $onion && ! is_local_hostname "$BBX_HOSTNAME"; then
      wait_for_hostname "$BBX_HOSTNAME" || { printf "${RED}Hostname $BBX_HOSTNAME not resolving${NC}\n"; exit 1; }
  elif ! $onion; then
      ensure_hosts_entry "$BBX_HOSTNAME" || return $?
  fi
  BBX_MINIMAL_MODE="${BBX_MINIMAL_MODE:-}" BBX_DISABLE_DOCS="${BBX_DISABLE_DOCS:-}" \
    BBX_DOC_SERVICE="${BBX_DOC_SERVICE:-}" BBX_SERVICES="${BBX_SERVICES:-}" \
    LICENSE_KEY="${LICENSE_KEY}" $setup_cmd || { printf "${RED}Setup failed${NC}\n"; exit 1; }
  _bbx_own_config tor
  _bbx_remember_launch tor anonymize "$anonymize"
  _bbx_remember_launch tor no-anonymize "$([[ "$anonymize" == false ]] && printf true || printf false)"
  _bbx_remember_launch tor onion "$onion"
  _bbx_remember_launch tor no-onion "$([[ "$onion" == false ]] && printf true || printf false)"

  # Inject TOR_PROXY for --no-onion+anonymize (regular setup leaves it empty).
  if $anonymize && ! $onion && [[ "$(uname -s)" != Darwin ]]; then
    local _tor_proxy_url
    _tor_proxy_url="$(_bbx_tor_socks_url)"
    if grep -q "^export TOR_PROXY=" "${BB_CONFIG_DIR}/test.env"; then
      _bbx_sed_inplace "s|^export TOR_PROXY=.*|export TOR_PROXY=\"${_tor_proxy_url}\"|" "${BB_CONFIG_DIR}/test.env"
    else
      printf '\nexport TOR_PROXY="%s"\n' "${_tor_proxy_url}" >> "${BB_CONFIG_DIR}/test.env"
    fi
    export TOR_PROXY="$_tor_proxy_url"
    printf "${GREEN}TOR_PROXY → ${_tor_proxy_url}${NC}\n"
    _bbx_own_config tor
  fi

  if $anonymize; then
    if grep -q '^export BBX_TOR_MODE=' "${BB_CONFIG_DIR}/test.env"; then
      _bbx_sed_inplace 's|^export BBX_TOR_MODE=.*|export BBX_TOR_MODE="true"|' "${BB_CONFIG_DIR}/test.env" || return 1
    else
      printf '\nexport BBX_TOR_MODE="true"\n' >> "${BB_CONFIG_DIR}/test.env" || return 1
    fi
    _bbx_own_config tor
  fi
  source "${BB_CONFIG_DIR}/test.env" && PORT="${APP_PORT:-$PORT}" && TOKEN="${LOGIN_TOKEN:-$TOKEN}" || { printf "${YELLOW}Warning: test.env not found${NC}\n"; }
  # Validate existing product key
  export LICENSE_KEY;
  certout="$(bash -c "export LICENSE_KEY=\"$LICENSE_KEY\"; bbcertify 2>&1")"
  if [[ "$?" -ne 0 ]]; then
    printf "${RED}License key invalid or missing. Run 'bbx activate' or go to dosaygo.com to get a valid key.${NC}\n"
    echo "Certification output: $certout"
    exit 1
  else
    printf "${GREEN}Certification complete.${NC}\n"
    _bbx_progress certified
    if [[ -f "$CERT_META_FILE" ]]; then
      # shellcheck disable=SC1090
      source "$CERT_META_FILE"
      export BBX_RESERVATION_CODE BBX_RESERVED_SEAT_ID BBX_TICKET_ID BBX_TICKET_SLOT
    fi
  fi

  local login_link=""
  local _tor_max_retries=3
  [[ "$(uname -s)" != Darwin ]] || _tor_max_retries=1
  local _tor_attempt=0
  local _tor_success=false

  if $onion; then
    # Step 1: Start torbb (retry loop for setup/startup only)
    while [ $_tor_attempt -lt $_tor_max_retries ]; do
      _tor_attempt=$((_tor_attempt + 1))
      if [ $_tor_attempt -gt 1 ]; then
        printf "${YELLOW}Tor-run attempt ${_tor_attempt}/${_tor_max_retries}...${NC}\n"
        # Clean stop before retry
        run_quietly stop_bbpro || true
        sleep 3
      fi

      printf "${YELLOW}Running as onion site...${NC}\n"
      _bbx_progress onion-publish
      login_link=""
      if $in_tor_group; then
          login_link="$(torbb)" || true
      elif command -v sg >/dev/null 2>&1; then
          export BB_CONFIG_DIR BBX_DEBUG BBX_RESERVATION_CODE BBX_RESERVED_SEAT_ID
          export BBX_TICKET_ID BBX_TICKET_SLOT
          login_link="$(sg "$TOR_GROUP" -c /usr/local/bin/torbb)" || true
      else
          login_link="$(torbb)" || true
      fi

      if [ -z "$login_link" ]; then
        printf "${RED}torbb failed (attempt ${_tor_attempt}/${_tor_max_retries})${NC}\n"
        [ -f "${BB_CONFIG_DIR}/torbb_errors.txt" ] && tail -n 5 "${BB_CONFIG_DIR}/torbb_errors.txt"
        continue
      fi

      TEMP_HOSTNAME=$(echo "$login_link" | sed 's|https://\([^/]*\)/login?token=.*|\1|')
      _tor_success=true
      break
    done

    if ! $_tor_success; then
      printf "${RED}Failed to start Tor onion service after ${_tor_max_retries} attempts${NC}\n"
      _bbx_failure onion-failed
      exit 1
    fi
  else
      pkill ncat &>/dev/null
      for i in {-2..2}; do
          test_port_access $((PORT+i)) || { printf "${RED}Quit software using these ports, or adjust firewall for ports $((PORT-2))-$((PORT+2))/tcp${NC}\n"; exit 1; }
      done
      test_port_access $((PORT-3000)) || { printf "${RED}CDP port $((PORT-3000)) blocked${NC}\n"; exit 1; }
      if [[ "$(uname -s)" == Darwin ]]; then
        source "$(dirname "$(command -v torbb)")/_tor_macos.sh" || return 1
        macos_tor_start "$BB_CONFIG_DIR" || return 1
        macos_tor_wait_ready || { run_quietly stop_bbpro; return 1; }
        export TOR_PROXY="socks5h://127.0.0.1:$TOR_SOCKS_PORT"
        _bbx_sed_inplace "s|^export TOR_PROXY=.*|export TOR_PROXY=\"$TOR_PROXY\"|" "$BB_CONFIG_DIR/test.env" || {
          run_quietly stop_bbpro; return 1;
        }
        _bbx_own_config tor
      fi
      bbpro || { run_quietly stop_bbpro; printf "${RED}Failed to start${NC}\n"; exit 1; }
      login_link="https://${BBX_HOSTNAME}:${PORT}/login?token=${TOKEN}"
      _bbx_publish_login_link "$login_link" || { run_quietly stop_bbpro; return 1; }
  fi

  if [[ "$(uname -s)" == Darwin ]]; then
    source "$(dirname "$(command -v torbb)")/_tor_macos.sh" || return 1
    macos_tor_load "$BB_CONFIG_DIR" || { run_quietly stop_bbpro; return 1; }
  fi

  # Gate: ensure BrowserBox is listening before continuing (both onion and clearnet paths)
  wait_for_local_ready "$PORT" https 300 || {
    printf "${RED}BrowserBox never became ready on port ${PORT}${NC}\n"
    _bbx_failure ready-timeout
    run_quietly stop_bbpro || true
    exit 1
  }

  if [[ "$(uname -s)" == Darwin ]]; then
    if $onion; then
      _bbx_progress onion-verify
      macos_tor_verify_onion "$login_link" || {
        _bbx_failure onion-failed
        run_quietly stop_bbpro
        return 1
      }
      _bbx_progress onion-verified
    fi
    _bbx_tor_print_login "$login_link" "$anonymize" "$onion"
    save_config
    return 0
  fi

  # Preserve the existing status flow on other platforms.
  _bbx_tor_print_login "$login_link" "$anonymize" "$onion"
  save_config

  # Tor status display functions
  get_tor_status() {
      local cookie_hex=""
      if [ -r "$COOKIE_AUTH_FILE" ]; then
          cookie_hex=$(xxd -u -p -c32 "$COOKIE_AUTH_FILE" | tr -d '\n')
      elif [[ "${BBX_SUDOLESS:-false}" != true ]]; then
          cookie_hex="$(_bbx_bbxdo network.tor.cookie "$(id -un)" 2>/dev/null || true)"
      fi
      if [ -z "$cookie_hex" ]; then
          printf "${YELLOW}Warning: Failed to read Tor cookie${NC}\n" >&2
          return 1
      fi

      local cmd=$(printf 'AUTHENTICATE %s\r\nGETINFO status/bootstrap-phase\r\nQUIT\r\n' "$cookie_hex")
      local response=$(echo -e "$cmd" | nc -w 5 127.0.0.1 "${TOR_CONTROL_PORT:-9051}" 2>/dev/null)

      if [ -z "$response" ]; then
          printf "${YELLOW}Warning: Tor control port not responding${NC}\n" >&2
          return 1
      fi

      local status_line=$(echo "$response" | grep "250-status/bootstrap-phase=")
      if [ -z "$status_line" ]; then
          printf "${YELLOW}Warning: Invalid response from Tor control port${NC}\n" >&2
          return 1
      fi

      if echo "$status_line" | grep -q "SUMMARY=\"Done\""; then
          echo "100"
      else
          local progress=$(echo "$status_line" | grep -o "PROGRESS=[0-9]*" | cut -d'=' -f2)
          [ -n "$progress" ] && echo "$progress" || echo "0"
      fi
  }

  draw_progress_bar() {
      local percent=$1
      local bar_width=30
      local filled=$((percent * bar_width / 100))
      local empty=$((bar_width - filled))

      printf "\rTor Progress: [${GREEN}"
      for ((i = 0; i < filled; i++)); do printf "█"; done
      printf "${NC}"
      for ((i = 0; i < empty; i++)); do printf " "; done
      printf "] %3d%%" "$percent"
  }

  show_tor_status() {
      local deadline=$((SECONDS + 120))
      local poll_interval=10  # Check every 5 seconds (10 * 0.5s)
      local spinner_chars="|/-\|"
      local attempts=0
      local counter=0
      local spinner_idx=0
      local percent=0

      printf "${YELLOW}Checking Tor connection status...${NC}\n" >&2
      while (( SECONDS < deadline )); do
          if [ $((counter % 2)) -eq 0 ]; then
              spinner_idx=$(( (spinner_idx + 1) % 4 ))
              local spinner="${spinner_chars:$spinner_idx:1}"
          fi

          if [ $((counter % poll_interval)) -eq 0 ]; then
              percent=$(get_tor_status) || percent=0
              attempts=$((attempts + 1))
              if [ "$percent" -eq 100 ]; then
                  draw_progress_bar 100
                  printf "\n${GREEN}Tor is fully connected and ready.${NC}\n" >&2
                  _bbx_progress tor-connected >&2
                  return 0
              fi
          fi

          draw_progress_bar "$percent"
          sleep 0.5
          counter=$((counter + 1))
      done

      draw_progress_bar "$percent"
      printf "\n${YELLOW}Warning: Tor not fully connected after 120 seconds (progress at $percent%%).${NC}\n" >&2
      printf "${YELLOW}BrowserBox may still work, but Tor connectivity might be incomplete.${NC}\n" >&2
      return 1
  }

  # Step 3: Tor bootstrap connectivity check
  if ! [ -r "$COOKIE_AUTH_FILE" ] &&
      { [[ "${BBX_SUDOLESS:-false}" == true ]] || ! _bbx_bbxdo network.tor.cookie "$(id -un)" >/dev/null 2>&1; }; then
      printf "${YELLOW}Warning: Tor cookie file ($COOKIE_AUTH_FILE) not accessible. Skipping status check.${NC}\n"
  else
      show_tor_status
  fi

  # Step 4: Verify onion service is reachable via Tor SOCKS proxy
  if $onion && [ -n "$login_link" ]; then
    printf "${YELLOW}Verifying onion service reachability...${NC}\n"
    _bbx_progress onion-verify
    local _tor_verify_ok=false
    local _tor_verify_elapsed=0
    local _tor_verify_max=180
    local _tor_verify_interval=5
    local _tor_probe_count=0
    local _tor_total_probes=$((_tor_verify_max / _tor_verify_interval))
    local _tor_verify_started
    local _tor_verify_now
    _tor_verify_started="$(date +%s)"
    while true; do
      _tor_verify_now="$(date +%s)"
      _tor_verify_elapsed=$((_tor_verify_now - _tor_verify_started))
      if [ $_tor_verify_elapsed -ge $_tor_verify_max ]; then
        break
      fi
      _tor_probe_count=$((_tor_probe_count + 1))
      local _pct=$((_tor_verify_elapsed * 100 / _tor_verify_max))
      local _bar_w=30
      local _filled=$((_pct * _bar_w / 100))
      local _empty=$((_bar_w - _filled))
      printf "\r${YELLOW}Onion reachability: [${GREEN}"
      for ((i = 0; i < _filled; i++)); do printf "█"; done
      printf "${NC}"
      for ((i = 0; i < _empty; i++)); do printf " "; done
      printf "${NC}] %3d%% (probe %d, %ds/${_tor_verify_max}s)" "$_pct" "$_tor_probe_count" "$_tor_verify_elapsed"
      local _tor_http_code
      _tor_http_code="$(curl -s -k -L \
        --connect-timeout 15 --max-time 25 \
        --output /dev/null -w '%{http_code}' \
        --proxy "socks5h://127.0.0.1:${TOR_SOCKS_PORT:-9050}" "$login_link" 2>/dev/null)" || true
      if [[ "$_tor_http_code" =~ ^(200|302)$ ]]; then
        printf "\r${YELLOW}Onion reachability: [${GREEN}"
        for ((i = 0; i < _bar_w; i++)); do printf "█"; done
        printf "${NC}] 100%%                              \n"
        printf "${GREEN}Onion service reachable (HTTP %s)${NC}\n" "$_tor_http_code"
        _bbx_progress onion-verified
        _tor_verify_ok=true
        break
      fi
      sleep "$_tor_verify_interval"
    done
    if ! $_tor_verify_ok; then
      printf "\n${YELLOW}Warning: Onion service not reachable after ${_tor_verify_max}s. It may still be propagating.${NC}\n"
    fi
  fi
}

zt_run() {
    banner
    _bbx_adopt_config zt
    load_config
    ensure_deps || return $?
    printf "${BLUE}Starting BrowserBox with ZeroTier SSH tunnel...${NC}\n"
    _bbx_progress zt-begin

    local zt_network_id=""
    local zt_args=()
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --network-id)
                [[ $# -ge 2 ]] || { printf "${RED}--network-id requires a value.${NC}\n" >&2; return 2; }
                zt_network_id="$2"; shift 2 ;;
            --network-id=*)
                zt_network_id="${1#*=}"; shift ;;
            *)
                zt_args+=("$1"); shift ;;
        esac
    done
    set -- "${zt_args[@]}"

    # 1. Ensure BBX is set up; run `setup` if needed.
    if [[ -z "$PORT" || -z "$BBX_HOSTNAME" || ! -f "${BB_CONFIG_DIR}/test.env" ]]; then
        printf "${YELLOW}BrowserBox not fully set up. Running 'bbx setup' first...${NC}\n"
        # Pass only port and hostname args to setup, filter others
        local setup_args=()
        for i in "$@"; do
            [[ "$i" == -p* || "$i" == --port* ]] && setup_args+=("$i")
        done
        setup "${setup_args[@]}" || return $?
        load_config # Reload config after setup
    fi

    # 2. Get ZeroTier Network ID from user
    if [[ -z "$zt_network_id" ]]; then
        if [[ -t 0 ]]; then
            read -r -p "Enter your ZeroTier Network ID: " zt_network_id
        else
            printf "${RED}ZeroTier Network ID is required. Pass --network-id <16 hex characters>.${NC}\n" >&2
            return 2
        fi
    fi
    if [[ ! "$zt_network_id" =~ ^[a-fA-F0-9]{16}$ ]]; then
        printf "${RED}Invalid ZeroTier Network ID format.${NC}\n"
        exit 1
    fi

    # 3. Server-side ZeroTier setup
    printf "${YELLOW}Preparing server with ZeroTier...${NC}\n"
    if ! command -v setup_zerotier &>/dev/null; then
        printf "${RED}Setup script setup_zerotier not found. Your installation may be corrupt.${NC}\n"
        exit 1
    fi
    # The setup_zerotier script now only handles ZT installation and basic SSH server checks.
    setup_zerotier "$(whoami)" "none" || {
        printf "${RED}Server-side ZeroTier setup failed.${NC}\n"
        exit 1
    }

    # 4. Join the network and get the IP
    printf "${YELLOW}Joining ZeroTier network: $zt_network_id...${NC}\n"
    if [[ "${BBX_SUDOLESS:-false}" == true ]]; then
      zerotier-cli join "$zt_network_id"
    else
      _bbx_bbxdo network.zerotier.join "$zt_network_id"
    fi || {
        printf "${RED}Failed to join ZeroTier network.${NC}\n"
        exit 1
    }

    local zt_ip=""
    local zt_network_id_lc=""
    local zt_status_json=""
    zt_network_id_lc="$(printf '%s' "$zt_network_id" | tr '[:upper:]' '[:lower:]')"
    printf "${YELLOW}Waiting for IP address on ZeroTier network... (You may need to authorize this machine in ZeroTier Central)${NC}\n"
    _bbx_progress zt-address-wait
    for i in {1..60}; do
        if [[ "${BBX_SUDOLESS:-false}" == true ]]; then
          zt_status_json="$(zerotier-cli -j listnetworks 2>/dev/null || true)"
        else
          zt_status_json="$(_bbx_bbxdo network.zerotier.status 2>/dev/null || true)"
        fi
        zt_ip="$(printf '%s' "$zt_status_json" |
          jq -r --arg netid "$zt_network_id_lc" '.[] | select(.nwid==$netid) | .assignedAddresses[]?' |
          grep -E '^[0-9.]+' | cut -d'/' -f1 | head -n1)"
        if [[ -n "$zt_ip" ]]; then
            printf "${GREEN}Got ZeroTier IP: $zt_ip${NC}\n"
            break
        fi
        sleep 2
    done
    if [[ -z "$zt_ip" ]]; then
        printf "${RED}Failed to get an IP address from ZeroTier network. Please authorize this machine in your ZeroTier Central dashboard.${NC}\n"
        exit 1
    fi

    # 6. Generate SSH key pair for secure connection
    local ssh_key_dir="${HOME}/.bbx_zt_ssh"
    local ssh_key_file="${ssh_key_dir}/bbx_zt_key"
    mkdir -p "$ssh_key_dir"
    chmod 700 "$ssh_key_dir"

    printf "${YELLOW}Generating SSH key pair for secure connection...${NC}\n"
    _bbx_progress zt-keys
    rm -f "$ssh_key_file" "$ssh_key_file.pub"
    ssh-keygen -t ed25519 -f "$ssh_key_file" -N "" -q -C "browserbox-zerotier-tunnel"

    # Add the public key to authorized_keys
    mkdir -p "${HOME}/.ssh"
    chmod 700 "${HOME}/.ssh"
    cat "${ssh_key_file}.pub" >> "${HOME}/.ssh/authorized_keys"
    chmod 600 "${HOME}/.ssh/authorized_keys"

    # 7. Create SSL cert directory
    mkdir -p "${HOME}/sslcerts"
    chmod 700 "${HOME}/sslcerts"

    # 8. Setup BrowserBox with correct hostname
    local tunnel_hostname="bbx.zerotier.test"
    local p_main="${PORT:-8080}" # Use configured port or default

    BBX_CONFIG_OWNER_OVERRIDE=zt bbx setup --port $p_main --hostname "$tunnel_hostname" || return $?
    _bbx_remember_launch zt network-id "$zt_network_id"

    # Validate LICENSE_KEY via bbcertify
    export LICENSE_KEY
    certout="$(bash -c "export LICENSE_KEY=\"$LICENSE_KEY\"; bbcertify 2>&1")"
    if [[ "$?" -ne 0 ]]; then
      printf "${RED}License key invalid or missing. Run 'bbx activate' or go to dosaygo.com to get a valid key.${NC}\n"
      echo "Certification output: $certout"
      exit 1
    else
      printf "${GREEN}Certification complete.${NC}\n"
      _bbx_progress certified
    fi

    # 9. Construct and save the "single shot" script for the user
    local user_at_host="$(whoami)@$zt_ip"
    local connect_script_path="$HOME/connect_bbx_zt.sh"
    local ssh_host_key_type="" ssh_host_key_body="" ssh_host_key_extra=""
    local ssh_host_key_line=""
    if [[ "${BBX_SUDOLESS:-false}" == true ]]; then
      ssh_host_key_line="$(awk 'NR == 1 { print $1, $2 }' /etc/ssh/ssh_host_ed25519_key.pub 2>/dev/null || true)"
    else
      ssh_host_key_line="$(_bbx_bbxdo network.ssh.host-key 2>/dev/null || true)"
    fi
    if ! read -r ssh_host_key_type ssh_host_key_body ssh_host_key_extra <<< "$ssh_host_key_line" ||
        [[ "$ssh_host_key_type" != "ssh-ed25519" || ! "$ssh_host_key_body" =~ ^[A-Za-z0-9+/]+={0,2}$ || -n "$ssh_host_key_extra" ]]; then
        printf "${RED}Cannot bind the connection capability to this server's Ed25519 SSH host key.${NC}\n" >&2
        exit 1
    fi
    local encoded_known_host
    encoded_known_host="$(printf '%s %s %s\n' "$zt_ip" "$ssh_host_key_type" "$ssh_host_key_body" | base64 | tr -d '\r\n')"

    # Using a HEREDOC to create the script content
    read -r -d '' connect_script <<EOF
#!/usr/bin/env bash
# This script connects you to your remote BrowserBox via a ZeroTier SSH tunnel.

set -e
export tunnel_host="$tunnel_hostname"
export remote_user_at_host="$user_at_host"
export remote_port="$p_main"
export remote_zt_network_id="$zt_network_id"
export remote_known_host_b64="$encoded_known_host"
readonly BBXDO_PATH=/usr/local/libexec/browserbox/bbxdo

bbxdo_call() {
    if [[ "\${BBX_SUDOLESS:-false}" == true ]]; then
        echo "BBX_SUDOLESS=true forbids host mutation; pre-provision the requested host state." >&2
        return 1
    fi
    [[ -x "\$BBXDO_PATH" ]] || {
        echo "BrowserBox's root helper is not installed; install BrowserBox globally first." >&2
        return 1
    }
    if (( EUID == 0 )); then
        "\$BBXDO_PATH" "\$@"
    elif command -v sudo >/dev/null 2>&1 && sudo -n -- "\$BBXDO_PATH" version >/dev/null 2>&1; then
        sudo -n -- "\$BBXDO_PATH" "\$@"
    else
        command -v sudo >/dev/null 2>&1 || return 1
        sudo -v && sudo -n -- "\$BBXDO_PATH" "\$@"
    fi
}

# ANSI color codes
RED='\033[0;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

# Function to check if a local port is in use
is_port_in_use() {
    local port=\$1
    if lsof -i :"\$port" >/dev/null 2>&1 || netstat -an | grep -q "[\.:]\$port "; then
        return 0 # In use
    else
        return 1 # Not in use
    fi
}

cleanup() {
    echo -e "\n\${YELLOW}Cleaning up...${NC}"
    # Kill the SSH tunnel process
    if [ -n "\$tunnel_pid" ]; then
        kill \$tunnel_pid 2>/dev/null || true
        echo "SSH tunnel process killed."
    fi
    # The reserved .test hostname is stable profile configuration. Keep both
    # loopback mappings so another transport consumer never inherits half of it.
    # Remove temp files
    if [ -n "\$cert_dir" ]; then
        rm -rf "\$cert_dir"
    fi
    if [ -n "\${known_hosts_file:-}" ]; then
        rm -f "\$known_hosts_file"
    fi
    echo -e "\${GREEN}Cleanup complete.${NC}"
}

# Trap to run cleanup on exit
trap cleanup EXIT INT TERM

known_hosts_file=\$(mktemp)
chmod 600 "\$known_hosts_file"
if ! printf '%s' "\$remote_known_host_b64" | openssl base64 -d -A > "\$known_hosts_file" 2>/dev/null; then
    echo -e "\${RED}Could not decode the pinned SSH host key.${NC}" >&2
    exit 1
fi
ssh_authority=(-o StrictHostKeyChecking=yes -o UserKnownHostsFile="\$known_hosts_file" -o GlobalKnownHostsFile=/dev/null)

# Check for local dependencies (ZT, mkcert)
if ! command -v zerotier-cli >/dev/null; then
    echo -e "\${YELLOW}Installing ZeroTier on your local machine...${NC}"
    if [[ "\$(uname -s)" == "Darwin" ]] && command -v brew >/dev/null; then
        brew install zerotier
    else
        echo -e "\${RED}ZeroTier is required but is not installed.${NC}"
        echo -e "Install it through your authenticated OS package/repository process, then retry."
        exit 1
    fi
fi
if ! command -v mkcert >/dev/null; then
    echo -e "\${YELLOW}Installing mkcert on your local machine...${NC}"
    if [[ "\$(uname -s)" == "Darwin" ]] && command -v brew >/dev/null; then
        brew install mkcert && brew install nss
    else
        echo -e "\${RED}Please install mkcert from https://mkcert.dev\${NC}"
        exit 1
    fi
fi

# Check for available ports
for p in "\$remote_port" "\$((remote_port - 2))" "\$((remote_port - 1))" "\$((remote_port + 1))"; do
    if is_port_in_use "\$p"; then
        echo -e "\${RED}Error: Local port \$p is already in use. Please free it up and re-run the command.\${NC}"
        exit 1
    fi
done
echo -e "\${GREEN}Required local ports are free.\${NC}"

# Create temporary directory for certificates
cert_dir=\$(mktemp -d)

# Generate certificates
echo -e "\${YELLOW}Generating SSL certificates for \$tunnel_host...${NC}"
cd "\$cert_dir"
mkcert -install
mkcert -cert-file fullchain.pem -key-file privkey.pem "\$tunnel_host" localhost 127.0.0.1
echo -e "\${GREEN}Certificates generated.${NC}"

# Keep the stable tunnel hostname usable regardless of address-family order.
echo -e "\${YELLOW}Ensuring dual-stack loopback mappings for '\$tunnel_host'...${NC}"
if [[ "\${BBX_SUDOLESS:-false}" == true ]]; then
    grep -Eq "^[[:space:]]*127[.]0[.]0[.]1[[:space:]].*\${tunnel_host}" /etc/hosts &&
      grep -Eq "^[[:space:]]*::1[[:space:]].*\${tunnel_host}" /etc/hosts || {
        echo "Pre-provision both loopback mappings when BBX_SUDOLESS=true." >&2
        exit 1
      }
else
    bbxdo_call hosts.ensure "\$tunnel_host"
fi

# Join the ZeroTier network
echo -e "\${YELLOW}Joining ZeroTier network...${NC}"
if [[ "\${BBX_SUDOLESS:-false}" == true ]]; then
    zt_status_json="\$(zerotier-cli -j listnetworks)"
else
    zt_status_json="\$(bbxdo_call network.zerotier.status)"
fi
if ! printf '%s' "\$zt_status_json" | grep -q "\$remote_zt_network_id"; then
    if [[ "\${BBX_SUDOLESS:-false}" == true ]]; then
        zerotier-cli join "\$remote_zt_network_id"
    else
        bbxdo_call network.zerotier.join "\$remote_zt_network_id"
    fi
    echo "Waiting for local machine to join network... (You may need to authorize it in ZeroTier Central)"
    sleep 5
fi

# Copy certificates to server
echo -e "\${YELLOW}Copying SSL certificates to server...${NC}"
ssh "\${ssh_authority[@]}" "\$remote_user_at_host" "mkdir -p ~/sslcerts && chmod 700 ~/sslcerts"
scp "\${ssh_authority[@]}" "\$cert_dir/fullchain.pem" "\$cert_dir/privkey.pem" "\$remote_user_at_host:~/sslcerts/"
ssh "\${ssh_authority[@]}" "\$remote_user_at_host" "chmod 600 ~/sslcerts/fullchain.pem ~/sslcerts/privkey.pem"

# Start remote BrowserBox and the SSH tunnel in the background
echo -e "\${YELLOW}Starting remote BrowserBox and SSH tunnel...${NC}"
ssh -T "\${ssh_authority[@]}" \\
    -L "\${remote_port}:127.0.0.1:\${remote_port}" \\
    -L "\$((remote_port - 2)):127.0.0.1:\$((remote_port - 2))" \\
    -L "\$((remote_port - 1)):127.0.0.1:\$((remote_port - 1))" \\
    -L "\$((remote_port + 1)):127.0.0.1:\$((remote_port + 1))" \\
    "\$remote_user_at_host" \\
    "bbx run; sleep 30000" &

tunnel_pid=\$!
echo "SSH tunnel process started with PID: \$tunnel_pid"

sleep 8
echo -e "\${GREEN}Tunnel established!${NC}"
loginLink="\$(ssh -T "\${ssh_authority[@]}" "\$remote_user_at_host" "cat ~/.config/dosaygo/bbpro/login.link")"
printf "\nAccess BrowserBox at: \${GREEN}\${loginLink}\${NC}\n\n"
echo -e "This script will keep the tunnel alive. Press \${YELLOW}Ctrl+C\${NC} to stop."

# Wait for the tunnel process to exit
wait "\$tunnel_pid"

EOF

    # Save the script to the file on the remote server
    echo "$connect_script" > "$connect_script_path"
    chmod +x "$connect_script_path"
    printf "${GREEN}Connection script saved to '$connect_script_path' on this server.${NC}\n"

    # 10. Encode one bounded bootstrap. The private key and the independently
    # pinned host identity are both short-lived connection capabilities.
    local encoded_key bootstrap_payload encoded_bootstrap
    encoded_key="$(base64 < "$ssh_key_file" | tr -d '\r\n')"
    read -r -d '' bootstrap_payload <<EOF || true
set -euo pipefail
temp_dir=\$(mktemp -d)
trap 'rm -rf "\$temp_dir"' EXIT INT TERM
printf '%s' '$encoded_key' | openssl base64 -d -A > "\$temp_dir/key"
printf '%s' '$encoded_known_host' | openssl base64 -d -A > "\$temp_dir/known_hosts"
chmod 600 "\$temp_dir/key" "\$temp_dir/known_hosts"
bash <(ssh -i "\$temp_dir/key" -o IdentitiesOnly=yes -o StrictHostKeyChecking=yes -o UserKnownHostsFile="\$temp_dir/known_hosts" -o GlobalKnownHostsFile=/dev/null ${user_at_host} 'cat ${connect_script_path}')
EOF
    encoded_bootstrap="$(printf '%s' "$bootstrap_payload" | base64 | tr -d '\r\n')"

    # 11. Display the one-liner for the user
    printf "\n"
    draw_box "Your ZeroTier tunnel is ready! Run this on your LOCAL machine:"

    # The one-liner decodes only the locally generated bootstrap and refuses a
    # server whose SSH identity differs from the key printed by this process.
    local one_liner="printf '%s' '$encoded_bootstrap' | openssl base64 -d -A | bash"

    # Print the command inside a visually distinct block
    printf "${YELLOW}--- Copy and paste the command below into your local terminal ---${NC}\n\n"
    printf "${one_liner}\n\n"

    # Keep the script running so the server stays up
    printf "\n${CYAN}Server is waiting for connection. Press Ctrl+C here to shut down the server process and the tunnel.${NC}\n"
    _bbx_progress zt-ready
    tail -f /dev/null &
    wait $!
}

# Publish one complete connection capability. Readers never see a partial URL.
_bbx_publish_login_link() {
  local link="$1" tmp
  tmp="$(umask 077; mktemp "${BB_CONFIG_DIR}/.login.link.XXXXXX")" || return 1
  if printf '%s\n' "$link" > "$tmp" && mv -f "$tmp" "${BB_CONFIG_DIR}/login.link"; then
    return 0
  fi
  rm -f "$tmp"
  return 1
}

_bbx_retire_login_link() {
  local link="$1"
  if [[ -n "$link" && "$(cat "${BB_CONFIG_DIR}/login.link" 2>/dev/null)" == "$link" ]]; then
    rm -f "${BB_CONFIG_DIR}/login.link"
  fi
}

# Reuse a configured direct session only after its authenticated login answers.
# The tunnel remains a separate owner; ending it must not stop this browser.
_bbx_cf_existing_origin() {
  local requested_port="$1" scheme=https
  [[ -n "${PORT:-}" && -n "${TOKEN:-}" && -f "${BB_CONFIG_DIR}/test.env" ]] || return 1
  [[ -z "$requested_port" || "$requested_port" == "$PORT" ]] || return 1
  [[ "$(_bbx_config_owner)" == setup && -z "${HOST_PER_SERVICE:-}" ]] || return 1
  [[ "${BBX_HTTP_ONLY:-}" == true ]] && scheme=http
  # Like the Windows cf-start path, TLS verification is relaxed only for this
  # loopback origin's machine-local certificate, never the public tunnel.
  if curl --noproxy '*' -ksfL --connect-timeout 2 --max-time 3 \
      "${scheme}://127.0.0.1:${PORT}/login?token=${TOKEN}" 2>/dev/null | grep 'bb-view\|voodoo' >/dev/null; then
    printf '%s' "$scheme"
  else
    return 1
  fi
}

cf_run() {
  banner
  load_config
  ensure_deps || return $?
  ensure_cloudflared || { printf "${RED}Failed to install cloudflared${NC}\n"; exit 1; }

  printf "${CYAN}Starting BrowserBox with Cloudflare Quick Tunnel...${NC}\n"
  _bbx_progress cf-begin

  # Parse arguments
  local port=""
  local background_mode=""
  local free_port=""
  while [ $# -gt 0 ]; do
    case "$1" in
      --port|-p)
        if [ -z "$2" ]; then
          printf "${RED}Error: Option $1 requires an argument${NC}\n"
          printf "Usage: bbx cf-run [--port|-p <port> | --free-port] [--background|-d]\n"
          exit 1
        fi
        port="$2"
        shift 2
        ;;
      --free-port)
        free_port=true
        shift
        ;;
      --background|-d)
        background_mode="true"
        shift
        ;;
      *)
        printf "${RED}Unknown option: $1${NC}\n"
        printf "Usage: bbx cf-run [--port|-p <port> | --free-port] [--background|-d]\n"
        exit 1
        ;;
    esac
  done
  if [[ -n "$free_port" ]]; then
    port="$(_bbx_free_port_choice "$port")" || { printf "%s\n" "$port"; exit 1; }
  fi

  local cf_origin_scheme="" cf_owns_browser=false
  cf_origin_scheme="$(_bbx_cf_existing_origin "$port")" || cf_origin_scheme=""
  if [[ -z "$cf_origin_scheme" ]]; then
    _bbx_adopt_config cf
    load_config
    cf_origin_scheme=http
    cf_owns_browser=true
  fi

  # Kill any existing CF tunnel started by bbx before starting a new one
  kill_cf_tunnel

  # Default to find_free_port_block or loaded PORT if no port specified
  if [ -z "$port" ]; then
    port="${PORT:-$(find_free_port_block)}"
  fi

  if [[ "$cf_owns_browser" == true ]]; then
    # Ensure a fresh token
    [ -n "$TOKEN" ] || TOKEN=$(openssl rand -hex 16)

    # Test the 5-port block and CDP port
    printf "${YELLOW}Testing port block ${port}...${NC}\n"
    for i in {-2..2}; do
      test_port_access $((port+i)) || {
        printf "${RED}Port $((port+i)) is not accessible. Quit software using these ports, or adjust firewall for ports $((port-2))-$((port+2))/tcp${NC}\n"
        exit 1
      }
    done
    test_port_access $((port-3000)) || {
      printf "${RED}CDP port $((port-3000)) blocked${NC}\n"
      exit 1
    }

    # Run minimal setup using setup_bbpro with HTTP backend. Cloudflare terminates
    # TLS at the edge and speaks plain HTTP to the origin, so this is correct while
    # the tunnel is up - and must not outlive it.
    printf "${YELLOW}Setting up BrowserBox on port ${port} with HTTP backend...${NC}\n"
    BBX_MINIMAL_MODE="${BBX_MINIMAL_MODE:-}" BBX_DISABLE_DOCS="${BBX_DISABLE_DOCS:-}" \
      BBX_DOC_SERVICE="${BBX_DOC_SERVICE:-}" BBX_SERVICES="${BBX_SERVICES:-}" \
      LICENSE_KEY="${LICENSE_KEY}" setup_bbpro --port "$port" --token "$TOKEN" --backend http || {
      printf "${RED}Setup failed${NC}\n"
      exit 1
    }
    _bbx_own_config cf
    _bbx_remember_launch cf background "${background_mode:-false}"

    # Reload config to get PORT and TOKEN from test.env
    source "${BB_CONFIG_DIR}/test.env" && PORT="${APP_PORT:-$port}" && TOKEN="${LOGIN_TOKEN:-$TOKEN}" || {
      printf "${YELLOW}Warning: test.env not found${NC}\n"
    }

    # Validate LICENSE_KEY via bbcertify
    export LICENSE_KEY
    certout="$(bash -c "export LICENSE_KEY=\"$LICENSE_KEY\"; bbcertify 2>&1")"
    if [[ "$?" -ne 0 ]]; then
      printf "${RED}License key invalid or missing. Run 'bbx activate' or go to dosaygo.com to get a valid key.${NC}\n"
      echo "Certification output: $certout"
      exit 1
    else
      printf "${GREEN}Certification complete.${NC}\n"
      _bbx_progress certified
      if [[ -f "$CERT_META_FILE" ]]; then
        # shellcheck disable=SC1090
        source "$CERT_META_FILE"
        export BBX_RESERVATION_CODE BBX_RESERVED_SEAT_ID BBX_TICKET_ID BBX_TICKET_SLOT
      fi
    fi

    # Start BrowserBox — keep stderr visible so failures aren't silent
    printf "${YELLOW}Starting BrowserBox on 127.0.0.1:${PORT}...${NC}\n"
    _bbx_progress start-begin
    local _cf_start_max_attempts=3
    local _cf_start_attempt=1
    local _cf_start_wait=30
    local _cf_retry_sleep=30
    local _cf_ready=false
    local _cf_startup_log="${BB_CONFIG_DIR}/cf-run-startup.log"
    local _cf_service_log_dir="${BB_CONFIG_DIR}/service_logs"

    while [[ "$_cf_start_attempt" -le "$_cf_start_max_attempts" ]]; do
      local _cf_bbpro_log
      _cf_bbpro_log="$(rm -f /tmp/bbx-bbpro-XXXXXX.log 2>/dev/null; mktemp /tmp/bbx-bbpro-XXXXXX.log)"
      local _cf_bbpro_rc
      local _cf_attempt_log="${BB_CONFIG_DIR}/cf-run-startup-attempt-${_cf_start_attempt}.log"

      printf "${YELLOW}Launching BrowserBox startup attempt %d/%d...${NC}\n" "$_cf_start_attempt" "$_cf_start_max_attempts" >&2
      _bbx_progress services-begin >&2

      if [[ -n ${BBX_DEBUG:-} ]]; then
        BBX_DEBUG="$BBX_DEBUG" env BBX_NONINTERACTIVE=true bbpro 2>&1 | tee "$_cf_bbpro_log"
        _cf_bbpro_rc=${PIPESTATUS[0]}
      else
        env BBX_NONINTERACTIVE=true bbpro > "$_cf_bbpro_log" 2>&1
        _cf_bbpro_rc=$?
      fi

      cp "$_cf_bbpro_log" "$_cf_startup_log" 2>/dev/null || true
      cp "$_cf_bbpro_log" "$_cf_attempt_log" 2>/dev/null || true

      if [[ "$_cf_bbpro_rc" -eq 0 ]] && wait_for_local_ready "$PORT" http "$_cf_start_wait"; then
        _cf_ready=true
        [[ -n "${BBX_DEBUG:-}" ]] || grep '^\[perf\] ' "$_cf_bbpro_log" >&2 || true
        rm -f "$_cf_bbpro_log"
        break
      fi

      if [[ "$_cf_bbpro_rc" -ne 0 ]]; then
        printf "${RED}BrowserBox startup attempt %d/%d failed immediately (exit %d).${NC}\n" \
          "$_cf_start_attempt" "$_cf_start_max_attempts" "$_cf_bbpro_rc" >&2
        printf "${YELLOW}Saved startup log to %s${NC}\n" "$_cf_attempt_log" >&2
        tail -20 "$_cf_bbpro_log" >&2
      else
        printf "${RED}BrowserBox did not become ready during startup attempt %d/%d.${NC}\n" \
          "$_cf_start_attempt" "$_cf_start_max_attempts" >&2
        printf "${YELLOW}Saved startup log to %s${NC}\n" "$_cf_attempt_log" >&2
        if [[ -f "${_cf_service_log_dir}/bb-main-out.log" ]]; then
          printf "${YELLOW}===== bb-main-out.log (last 40 lines) =====${NC}\n" >&2
          tail -40 "${_cf_service_log_dir}/bb-main-out.log" >&2
        fi
        if [[ -f "${_cf_service_log_dir}/bb-main-err.log" ]]; then
          printf "${YELLOW}===== bb-main-err.log (last 40 lines) =====${NC}\n" >&2
          tail -40 "${_cf_service_log_dir}/bb-main-err.log" >&2
        fi
        browserbox pm2 list >&2 || true
      fi

      rm -f "$_cf_bbpro_log"

      if [[ "$_cf_start_attempt" -ge "$_cf_start_max_attempts" ]]; then
        break
      fi

      printf "${YELLOW}Retrying Cloudflare startup in %ds...${NC}\n" "$_cf_retry_sleep" >&2
      run_quietly stop_bbpro || true
      sleep "$_cf_retry_sleep"
      _cf_start_attempt=$((_cf_start_attempt + 1))
    done

    if [[ "$_cf_ready" != "true" ]]; then
      printf "${RED}BrowserBox never became ready on port ${PORT}. Aborting tunnel.${NC}\n"
      _bbx_failure ready-timeout
      run_quietly stop_bbpro || true
      exit 1
    fi

    # Reload config to capture final token
    load_config
  else
    printf 'Adding a Cloudflare tunnel to the running BrowserBox on port %s (%s).\n' "$PORT" "$cf_origin_scheme"
    _bbx_own_config cf
    _bbx_remember_launch cf background "${background_mode:-false}"
  fi

  # Cloudflared log and PID files
  local cf_log_file="${BB_CONFIG_DIR}/cloudflared.log"

  # Build cloudflared args with optional edge IP version.
  # Default behavior:
  # - inside Docker: use IPv4 edges (less flaky than IPv6 in CI)
  # - outside Docker: do not pin edge IP version (cloudflared default)
  # Override: set BBX_CF_EDGE_IP_VERSION=4 or 6.
  local cf_edge_args=()
  local cf_edge_ip_version=""
  if [[ -n "${BBX_CF_EDGE_IP_VERSION:-}" ]]; then
    cf_edge_ip_version="${BBX_CF_EDGE_IP_VERSION}"
  elif [[ -f "/.dockerenv" ]]; then
    cf_edge_ip_version="4"
  fi
  if [[ -n "$cf_edge_ip_version" ]]; then
    if [[ "$cf_edge_ip_version" != "4" && "$cf_edge_ip_version" != "6" ]]; then
      printf "${YELLOW}Warning: BBX_CF_EDGE_IP_VERSION must be 4 or 6 (got: %s); ignoring${NC}\n" "$cf_edge_ip_version"
      cf_edge_ip_version=""
    fi
  fi
  if [[ -n "$cf_edge_ip_version" ]]; then
    cf_edge_args+=(--edge-ip-version "${cf_edge_ip_version}")
    printf "${YELLOW}Using edge IP version: ${cf_edge_ip_version}${NC}\n"
    _bbx_progress cf-tunnel-open
  fi

  # Function to start cloudflared and return its PID
  start_cloudflared() {
    : > "$cf_log_file"  # Clear log file
    local origin_args=(--url "${cf_origin_scheme}://127.0.0.1:${PORT}")
    [[ "$cf_origin_scheme" == https ]] && origin_args+=(--no-tls-verify)
    cloudflared tunnel --no-autoupdate "${cf_edge_args[@]}" "${origin_args[@]}" >> "$cf_log_file" 2>&1 &
    echo $!
  }

  # Function to extract tunnel URL from log with retries
  extract_tunnel_url() {
    local max_wait="${1:-90}"  # Default 90 seconds
    local attempts=0
    local max_attempts=$((max_wait * 2))  # Check every 0.5s
    local tunnel_url=""

    while [ $attempts -lt $max_attempts ]; do
      if [ -f "$cf_log_file" ]; then
        # Look for successful tunnel URL
        tunnel_url=$(grep -oE 'https://[a-zA-Z0-9-]+\.trycloudflare\.com' "$cf_log_file" 2>/dev/null | head -1)
        if [ -n "$tunnel_url" ]; then
          echo "$tunnel_url"
          return 0
        fi
        # Check for fatal errors (rate limit, auth failure) — stop waiting early
        if grep -qE '(429 Too Many Requests|failed to unmarshal quick Tunnel)' "$cf_log_file" 2>/dev/null; then
          printf "${RED}Cloudflare API error (likely rate-limited)${NC}\n" >&2
          return 1
        fi
      fi
      # If cloudflared process has exited, stop waiting
      if [ -n "$cf_pid" ] && ! kill -0 "$cf_pid" 2>/dev/null; then
        printf "${RED}cloudflared exited before producing a tunnel URL${NC}\n" >&2
        return 1
      fi
      sleep 0.5
      attempts=$((attempts + 1))
    done
    return 1
  }

  # Resolve a tunnel hostname, falling back to parent domain or Cloudflare DNS
  resolve_tunnel_host() {
    local host="$1"
    local ip=""
    # Try system DNS for exact host
    ip="$(dig +short "$host" A 2>/dev/null | head -1)"
    if [[ -z "$ip" || "$ip" == *";"* ]]; then
      # Try Cloudflare DNS for exact host
      ip="$(dig +short @1.1.1.1 "$host" A 2>/dev/null | head -1)"
    fi
    if [[ -z "$ip" || "$ip" == *";"* ]]; then
      # For trycloudflare.com subdomains, all resolve to the same Anycast IPs.
      # New subdomains may not have propagated yet, so resolve the parent domain.
      local parent="${host#*.}"
      if [[ "$parent" == "trycloudflare.com" ]]; then
        ip="$(dig +short @1.1.1.1 "$parent" A 2>/dev/null | head -1)"
      fi
    fi
    [[ -n "$ip" && "$ip" != *";"* ]] && echo "$ip"
  }

  run_dns_refresh_cmd() {
    if "$@" >/dev/null 2>&1; then
      return 0
    fi
    if [[ -n "${SUDO:-}" ]]; then
      $SUDO "$@" >/dev/null 2>&1 && return 0
    fi
    return 1
  }

  refresh_local_dns_cache() {
    local host="$1"
    local attempted=0
    local succeeded=0

    printf "${YELLOW}System DNS miss for %s; attempting local DNS cache refresh...${NC}\n" "$host"

    if command -v dscacheutil >/dev/null 2>&1; then
      attempted=1
      if run_dns_refresh_cmd dscacheutil -flushcache; then
        succeeded=1
        printf "${CYAN}Flushed local DNS cache via dscacheutil${NC}\n"
      fi
    fi

    if command -v killall >/dev/null 2>&1; then
      attempted=1
      if run_dns_refresh_cmd killall -HUP mDNSResponder; then
        succeeded=1
        printf "${CYAN}Signaled mDNSResponder to reload DNS state${NC}\n"
      fi
    fi

    if command -v resolvectl >/dev/null 2>&1; then
      attempted=1
      if run_dns_refresh_cmd resolvectl flush-caches; then
        succeeded=1
        printf "${CYAN}Flushed local DNS cache via resolvectl${NC}\n"
      fi
    elif command -v systemd-resolve >/dev/null 2>&1; then
      attempted=1
      if run_dns_refresh_cmd systemd-resolve --flush-caches; then
        succeeded=1
        printf "${CYAN}Flushed local DNS cache via systemd-resolve${NC}\n"
      fi
    fi

    if command -v nscd >/dev/null 2>&1; then
      attempted=1
      if run_dns_refresh_cmd nscd -i hosts; then
        succeeded=1
        printf "${CYAN}Invalidated hosts cache via nscd${NC}\n"
      fi
    fi

    if [[ "$attempted" -eq 0 ]]; then
      printf "${YELLOW}No supported local DNS cache refresh capability detected; continuing with direct IP fallback if needed${NC}\n"
      return 1
    fi

    if [[ "$succeeded" -eq 0 ]]; then
      printf "${YELLOW}Local DNS cache refresh commands were available but did not succeed; continuing with direct IP fallback if needed${NC}\n"
      return 1
    fi

    return 0
  }

  # Verify that the tunnel actually serves BrowserBox (readiness gate)
  verify_cf_tunnel() {
    local url="$1"
    local max_wait="${2:-60}"
    local interval=3
    local elapsed=0
    local host resolve_args

    # Extract hostname for DNS fallback (bash builtins — portable across BSD/GNU)
    host="${url#*://}"
    host="${host%%/*}"
    resolve_args=()

    printf "${YELLOW}Verifying tunnel serves BrowserBox at ${url}...${NC}\n"

    # Pre-check: if system DNS can't resolve the host, set up --resolve immediately
    local pre_ip
    pre_ip="$(resolve_tunnel_host "$host")"
    if [[ -n "$pre_ip" ]]; then
      # Verify system DNS works for this host
      local sys_test
      sys_test="$(curl -s -k --max-time 5 -o /dev/null -w '%{http_code}' "https://${host}/" 2>/dev/null)" || true
      if [[ "$sys_test" == "000" ]]; then
        if refresh_local_dns_cache "$host"; then
          printf "${YELLOW}Waiting 3 seconds for local DNS cache refresh to settle...${NC}\n"
          sleep 3
          sys_test="$(curl -s -k --max-time 5 -o /dev/null -w '%{http_code}' "https://${host}/" 2>/dev/null)" || true
        fi
        if [[ "$sys_test" == "000" ]]; then
          resolve_args=(--resolve "${host}:443:${pre_ip}")
          printf "${YELLOW}System DNS still can't resolve ${host}, using direct IP (${pre_ip})${NC}\n"
        else
          printf "${GREEN}System DNS resolved ${host} after local cache refresh${NC}\n"
        fi
      fi
    fi

    while [ $elapsed -lt $max_wait ]; do
      local http_code
      http_code="$(curl -s -k -L --max-time 10 "${resolve_args[@]}" --output /dev/null -w '%{http_code}' "${url}/login?token=${TOKEN}" 2>/dev/null)" || true
      if [[ "$http_code" =~ ^(200|302)$ ]]; then
        local page_body
        page_body="$(curl -s -k -L --max-time 10 "${resolve_args[@]}" "${url}/login?token=${TOKEN}" 2>/dev/null)" || true
        if echo "$page_body" | grep -q "bb-view\|browserbox\|voodoo" 2>/dev/null; then
          printf "${GREEN}Tunnel readiness verified (HTTP %s, app content confirmed)${NC}\n" "$http_code"
          return 0
        fi
        printf "${YELLOW}Tunnel responds (HTTP %s) but app not ready yet...${NC}\n" "$http_code"
      fi
      sleep "$interval"
      elapsed=$((elapsed + interval))
    done
    printf "${RED}Tunnel readiness check failed after ${max_wait}s${NC}\n"
    return 1
  }

  # Start cloudflared with auto-restart on failure
  printf "${YELLOW}Starting Cloudflare tunnel to ${cf_origin_scheme}://127.0.0.1:${PORT}...${NC}\n"

  local cf_pid=""
  local tunnel_url=""
  local max_restarts=3
  local restart_count=0
  local cf_run_stopping="false"
  local login_link=""

  # Own cleanup before verification, so cancellation also retires candidates.
  cleanup_cf_run() {
    if [[ "$cf_run_stopping" == "true" ]]; then
      return
    fi
    cf_run_stopping="true"
    _bbx_retire_login_link "$login_link"
    trap - EXIT INT TERM
    printf "\n${YELLOW}Stopping Cloudflare tunnel...${NC}\n"
    kill "$cf_pid" 2>/dev/null || true
    rm -f "$CF_PID_FILE"
    if [[ "$cf_owns_browser" == true ]]; then run_quietly stop_bbpro || true; fi
    printf "${GREEN}Cleanup complete.${NC}\n"
  }

  handle_cf_run_signal() {
    cleanup_cf_run
    exit 130
  }

  trap cleanup_cf_run EXIT
  trap handle_cf_run_signal INT TERM


  while [ $restart_count -lt $max_restarts ]; do
    cf_pid=$(start_cloudflared)
    echo "$cf_pid" > "$CF_PID_FILE"

    # Wait for tunnel URL
    tunnel_url=$(extract_tunnel_url 90)

    if [ -n "$tunnel_url" ]; then
      # Publish the actual public address as soon as it is issued. Readiness is
      # a separate observation; never present the temporary localhost backend.
      login_link="${tunnel_url}/login?token=${TOKEN}"
      _bbx_publish_login_link "$login_link" || return 1
      # Tunnel URL extracted — verify it actually serves the app
      if verify_cf_tunnel "$tunnel_url" 60; then
        break
      fi
      # Readiness gate failed — treat as a retriable failure
      printf "${YELLOW}Tunnel URL obtained but readiness check failed${NC}\n"
    fi

    # Retire only this attempt's link, never another command's replacement.
    _bbx_retire_login_link "${tunnel_url}/login?token=${TOKEN}"
    # Kill the failed/stalled cloudflared before retrying
    kill "$cf_pid" 2>/dev/null || true
    wait "$cf_pid" 2>/dev/null || true
    tunnel_url=""
    restart_count=$((restart_count + 1))

    if [ $restart_count -lt $max_restarts ]; then
      local backoff=$((2 + restart_count * 3))
      printf "${YELLOW}Cloudflare tunnel attempt failed, retrying in ${backoff}s (attempt $((restart_count + 1))/$max_restarts)...${NC}\n"
      sleep "$backoff"
    fi
  done

  if [ -z "$tunnel_url" ]; then
    printf "${RED}Failed to establish Cloudflare tunnel after $max_restarts attempts${NC}\n"
    printf "${YELLOW}Last 30 lines of cloudflared log:${NC}\n"
    tail -n 30 "$cf_log_file"
    kill "$cf_pid" 2>/dev/null || true
    rm -f "$CF_PID_FILE"
    if [[ "$cf_owns_browser" == true ]]; then run_quietly stop_bbpro || true; fi
    exit 1
  fi

  printf "${GREEN}Cloudflare tunnel established and verified!${NC}\n"

  # Build login link and save to login.link
  login_link="${tunnel_url}/login?token=${TOKEN}"
  _bbx_publish_login_link "$login_link" || return 1

  draw_box "Login Link: ${login_link}"

  # Background mode: detach and exit
  if [[ "$background_mode" == "true" ]]; then
    printf "\n${GREEN}Running in background mode.${NC}\n"
    printf "${CYAN}Tunnel PID: ${cf_pid} (saved to ${CF_PID_FILE})${NC}\n"
    printf "${CYAN}Stop with: bbx stop${NC}\n\n"

    # Spawn a background monitor that restarts cloudflared if it dies
    (
      while true; do
        sleep 10
        if ! kill -0 "$cf_pid" 2>/dev/null; then
          # cloudflared died, check if we should restart
          if [[ -f "$CF_PID_FILE" ]]; then
            # PID file exists, meaning user hasn't called stop - restart
            _bbx_retire_login_link "$login_link"
            cf_pid=$(start_cloudflared)
            echo "$cf_pid" > "$CF_PID_FILE"
            local next_url
            next_url=$(extract_tunnel_url 60)
            if [[ -n "$next_url" ]]; then
              login_link="${next_url}/login?token=${TOKEN}"
              _bbx_publish_login_link "$login_link" || exit 1
            fi
          else
            # PID file removed by stop command - exit monitor
            break
          fi
        fi
      done
    ) &
    disown
    trap - EXIT INT TERM
    exit 0
  fi

  printf "\n${CYAN}Tunnel is active. Press Ctrl+C to stop.${NC}\n\n"
  _bbx_progress cf-tunnel-active

  # Monitor cloudflared and auto-restart if it crashes (foreground mode)
  while [[ "$cf_run_stopping" != "true" ]]; do
    if ! kill -0 "$cf_pid" 2>/dev/null; then
      if [[ "$cf_run_stopping" == "true" ]]; then
        break
      fi
      printf "${YELLOW}Cloudflare tunnel died, restarting...${NC}\n"
      _bbx_retire_login_link "$login_link"
      cf_pid=$(start_cloudflared)
      echo "$cf_pid" > "$CF_PID_FILE"

      # Wait for new URL
      local new_url
      new_url=$(extract_tunnel_url 60)
      if [ -n "$new_url" ]; then
        tunnel_url="$new_url"
        login_link="${tunnel_url}/login?token=${TOKEN}"
        _bbx_publish_login_link "$login_link" || return 1
        printf "${GREEN}New tunnel URL: ${login_link}${NC}\n"
      fi
    fi
    sleep 5
  done
}

docker_run() {
  # Docker runner retained for possible future re-enable — do not remove.
  # It is intentionally unreachable from the public bbx command dispatch
  # while BrowserBox ships as a binary-first distribution.
  # The entire function body is commented out below.
  printf "${RED}Docker commands are currently disabled.${NC}\n"
  exit 1
: <<'DOCKER_RUN_DISABLED'
  banner
  load_config

  local nickname=""
  local port="${PORT:-$(find_free_port_block)}"
  local hostname="${BBX_HOSTNAME:-$(get_system_hostname)}"
  hostname="$(normalize_hostname_for_local_use "$hostname")"
  local email="${EMAIL:-$USER@$hostname}"

  while [ $# -gt 0 ]; do
    case "$1" in
      --port|-p)
        if [ -z "$2" ]; then
          printf "${RED}Error: Option $1 requires an argument${NC}\n"
          printf "Usage: bbx docker-run [nickname] [--port|-p <port>]${NC}\n"
          exit 1
        fi
        port="$2"
        shift 2
        ;;
      *)
        if [ -z "$nickname" ]; then
          nickname="$1"
        else
          printf "${RED}Unknown or extra argument: $1${NC}\n"
          printf "Usage: bbx docker-run [nickname] [--port|-p <port>]${NC}\n"
          exit 1
        fi
        shift
        ;;
    esac
  done

  if [ -z "$nickname" ]; then
    nickname=$(head -c8 /dev/urandom | base64 | tr -dc 'a-zA-Z0-9' | head -c6)
    printf "${YELLOW}No nickname provided. Generated: $nickname${NC}\n"
  fi

  [[ "$nickname" =~ ^[a-zA-Z0-9_-]+$ ]] || {
    printf "${RED}Invalid nickname: Must be alphanumeric with dashes or underscores${NC}\n"
    exit 1
  }

  local drun_file="$BB_CONFIG_DIR/docker-${nickname}"

  if ! [[ "$port" =~ ^[0-9]+$ ]] || [ "$port" -lt 4024 ] || [ "$port" -gt 65533 ]; then
    printf "${RED}Invalid port: $port. Must be between 4024 and 65533.${NC}\n"
    exit 1
  fi

  # Trigger setup if not fully configured
  if [ -z "$PORT" ] || [ -z "$BBX_HOSTNAME" ] || [[ ! -f "$BB_CONFIG_DIR/test.env" ]] ; then
    printf "${YELLOW}BrowserBox not fully set up. Running 'bbx setup' first...${NC}\n"
    setup || return $?
    load_config
  fi

  PORT="$port"  # Override PORT if specified
  BBX_HOSTNAME="$hostname"

  # Ensure Docker is available
  if ! command -v docker >/dev/null 2>&1; then
    printf "${YELLOW}Installing Docker...${NC}\n"
    if [ -f /etc/debian_version ]; then
      $SUDO apt-get update && $SUDO apt-get install -y docker.io
      $SUDO systemctl start docker
      $SUDO systemctl enable docker
      $SUDO usermod -aG docker "${USER:-$(id -un)}"
      printf "${BLUE}Docker installed. Please re-run your previous command, or log out and back in for group changes to take effect.${NC}\n"
      newgrp docker <<EOF
echo "${GREEN}Docker group applied to this session. Please re-run: bbx docker-run $nickname${NC}"
EOF
      exit 0
    elif [ -f /etc/redhat-release ]; then
      $SUDO yum install -y docker || $SUDO dnf install -y docker
      $SUDO systemctl start docker
      $SUDO systemctl enable docker
      $SUDO usermod -aG docker "${USER:-$(id -un)}"
      printf "${BLUE}Docker installed. Please re-run your previous command, or log out and back in for group changes to take effect.${NC}\n"
      newgrp docker <<EOF
echo "${GREEN}Docker group applied to this session. Please re-run: bbx docker-run $nickname${NC}"
EOF
      exit 0
    elif [ "$(uname -s)" = "Darwin" ]; then
      printf "${RED}Please install Docker Desktop manually on macOS: https://docs.docker.com/desktop/mac/install/${NC}\n"
      exit 1
    else
      printf "${RED}Unsupported OS. Install Docker manually: https://docs.docker.com/get-docker/${NC}\n"
      exit 1
    fi
    command -v docker >/dev/null 2>&1 || { printf "${RED}Docker installation failed${NC}\n"; exit 1; }
  fi

  # Validate existing product key
  if ! validate_license_key; then
    printf "${RED}License key invalid. Run 'bbx certify' to update it.${NC}\n"
    exit 1
  fi

  local run_docker_script="$BBX_HOME/BrowserBox/deploy-scripts/run_docker.sh"
  if [ ! -f "$run_docker_script" ]; then
    printf "${YELLOW}Fetching run_docker.sh script...${NC}\n"
    mkdir -p "$BBX_HOME/BrowserBox/deploy-scripts"
    curl --connect-timeout 8 -sL "$REPO_URL/raw/${branch}/deploy-scripts/run_docker.sh" -o "$run_docker_script" || {
      printf "${RED}Failed to download run_docker.sh script${NC}\n"
      exit 1
    }
    chmod +x "$run_docker_script"
  fi

  if [ ! -d "$BBX_HOME/BrowserBox" ]; then
    printf "${RED}BrowserBox directory not found. Run 'bbx install' first.${NC}\n"
    exit 1
  fi

  printf "${YELLOW}Starting Dockerized BrowserBox on $hostname:$port...${NC}\n"
  if ! is_local_hostname "$hostname"; then
    printf "${BLUE}DNS Note:${NC} Ensure an A/AAAA record points from $hostname to this machine's IP.\n"
  else
    ensure_hosts_entry "$hostname" || return $?
  fi

  printf "${YELLOW}Running run_docker.sh...${NC}\n"

  export BBX_DEBUG BBX_BRANCH
  local docker_output="$(bash -c "env LICENSE_KEY='$LICENSE_KEY' BBX_HOME='$BBX_HOME' drun_file='$drun_file' port='$port' hostname='$hostname' email='$email' bash" << 'EOF'
  if [[ -n "$BBX_DEBUG" ]]; then
    set -x
  fi
  cd "$BBX_HOME/BrowserBox" || { echo "Failed to cd to $BBX_HOME/BrowserBox"; exit 1; }
  if yes yes | ./deploy-scripts/run_docker.sh "$port" "$hostname" "$email" 2>&1; then
    echo "success" > "$drun_file"
  else
    :
  fi
EOF
  )"
  if [[ ! -f "$drun_file" ]] || [[ "$(cat "$drun_file")" != "success" ]]; then
    printf "${RED}Docker run failed${NC}\n"
    echo "Docker run output:"
    echo ""
    echo "$docker_output"
    echo ""
    exit 1
  fi
  rm -f "$drun_file"

  local container_id=$(echo "$docker_output" | grep "Container ID:" | awk '{print $NF}' | tail -n1)
  local login_link=$(echo "$docker_output" | grep "Login Link:" | sed 's/Login Link: //' | tail -n1)

  [ -n "$container_id" ] || {
    printf "${RED}Failed to get container ID${NC}\n"
    exit 1
  }
  [ -n "$login_link" ] || login_link="https://$hostname:$port/login?token=<check_logs>"

  local tmp_file=$(mktemp)
  jq --arg nick "$nickname" --arg cid "$container_id" --arg port "$port" \
     '.[$nick] = {"container_id": $cid, "port": $port}' "$DOCKER_CONTAINERS_FILE" > "$tmp_file" && \
     mv "$tmp_file" "$DOCKER_CONTAINERS_FILE"

  printf "${CYAN}Dockerized BrowserBox started.${NC}\n"
  draw_box "Login Link: $login_link"
  draw_box "Nickname: $nickname"
  draw_box "Stop Command: bbx docker-stop $nickname"
  if [[ -n "$BBX_DEBUG" ]]; then
    echo "Docker debug:"
    echo "$docker_output"
  fi
  save_config
DOCKER_RUN_DISABLED
}

docker_stop() {
  # Docker runner retained for possible future re-enable — do not remove.
  # It is intentionally unreachable from the public bbx command dispatch
  # while BrowserBox ships as a binary-first distribution.
  # The entire function body is commented out below.
  printf "${RED}Docker commands are currently disabled.${NC}\n"
  exit 1
: <<'DOCKER_STOP_DISABLED'
  banner
  load_config

  local nickname="$1"
  if [ -z "$nickname" ]; then
    printf "${RED}Usage: bbx docker-stop <nickname>${NC}\n"
    exit 1
  fi

  local container_id=$(jq -r --arg nick "$nickname" '.[$nick].container_id // ""' "$DOCKER_CONTAINERS_FILE")
  local port=$(jq -r --arg nick "$nickname" '.[$nick].port // ""' "$DOCKER_CONTAINERS_FILE")
  if [ -z "$container_id" ]; then
    printf "${RED}No container found with nickname: $nickname${NC}\n"
    printf "${YELLOW}If you used a raw container ID, run: docker stop <container_id>${NC}\n"
    exit 1
  fi

  if ! docker ps -q --filter "id=$container_id" | grep -q . && ! $SUDO docker ps -q --filter "id=$container_id" | grep -q .; then
    printf "${YELLOW}Container $nickname ($container_id) is not running.${NC}\n"
    local tmp_file=$(mktemp)
    jq --arg nick "$nickname" 'del(.[$nick])' "$DOCKER_CONTAINERS_FILE" > "$tmp_file" && \
      mv "$tmp_file" "$DOCKER_CONTAINERS_FILE"
    printf "${GREEN}Removed $nickname from tracking.${NC}\n"
    exit 0
  fi

  printf "${YELLOW}Stopping BrowserBox for $nickname ($container_id)...${NC}\n"
  docker exec "$container_id" bash -c "stop_bbpro" ||
  $SUDO docker exec "$container_id" bash -c "stop_bbpro" || {
    printf "${RED}Warning: Failed to run stop_bbpro in container${NC}\n"
  }
  printf "${YELLOW}Waiting 1 second for license release...${NC}\n"
  sleep 1

  docker stop --timeout 3 "$container_id" &>/dev/null || docker stop --time 3 "$container_id" &>/dev/null ||
  $SUDO docker stop --timeout 3 "$container_id" || $SUDO docker stop --time 3 "$container_id" || {
    printf "${RED}Failed to stop container $container_id${NC}\n"
    exit 1
  }

  local tmp_file=$(mktemp)
  jq --arg nick "$nickname" 'del(.[$nick])' "$DOCKER_CONTAINERS_FILE" > "$tmp_file" && \
    mv "$tmp_file" "$DOCKER_CONTAINERS_FILE"

  printf "${GREEN}Dockerized BrowserBox ($nickname) stopped and removed from tracking.${NC}\n"
  draw_box "Nickname: $nickname"
  draw_box "Container ID: $container_id"
  draw_box "Port: $port"
DOCKER_STOP_DISABLED
}


# Helper: create the unprivileged BrowserBox runtime user.
create_master_user() {
    local user="$1"
    if [ "$(uname -s)" = "Darwin" ]; then
        $SUDO sysadminctl -deleteUser "$user" -secure 2>/dev/null
        local pw=$(openssl rand -base64 12)
        $SUDO sysadminctl -addUser "$user" -fullName "BrowserBox Master User" -password "$pw" -home "/Users/$user" -shell /bin/bash
        $SUDO dseditgroup -o edit -a "$user" -t user staff
        $SUDO createhomedir -c -u "$user" >/dev/null
        $SUDO -u "$user" bash -c 'echo "export PATH=$PATH:/usr/local/bin" >> ~/.bash_profile'
        $SUDO -u "$user" bash -c 'echo "export PATH=$PATH:/usr/local/bin" >> ~/.bashrc'
        $SUDO -u "$user" security create-keychain -p "$pw" "${user}.keychain"
        $SUDO -u "$user" security default-keychain -s "${user}.keychain"
        $SUDO -u "$user" security login-keychain -s "${user}.keychain"
        $SUDO -u "$user" security set-keychain-settings "${user}.keychain"
        $SUDO -u "$user" security unlock-keychain -p "$pw" "${user}.keychain"
    else
        $SUDO groupdel -f "$user" 2>/dev/null
        if [ -f /etc/redhat-release ]; then
            $SUDO useradd -m -s /bin/bash -c "BrowserBox Master User" "$user"
        else
            $SUDO adduser --disabled-password --gecos "BrowserBox Master User" "$user" >/dev/null 2>&1
        fi
        # Add BrowserBox-specific groups
        for group in browsers renice; do
            if ! getent group "$group" >/dev/null; then
                $SUDO groupadd "$group" 2>/dev/null
            fi
            $SUDO usermod -aG "$group" "$user" 2>/dev/null
        done
        # Enable lingering for systemd (Linux only)
        if command -v loginctl >/dev/null 2>&1; then
            $SUDO loginctl enable-linger "$user" 2>/dev/null
        fi
    fi
    id "$user" >/dev/null 2>&1 || { printf "${RED}Failed to create master user $user${NC}\n"; exit 1; }
    printf "${GREEN}Created unprivileged BrowserBox runtime user: $user${NC}\n"
}

create_temporary_installer_sudo() {
    printf "${RED}ERROR: The legacy temporary installer sudo path is retired.${NC}\n" >&2
    printf 'Use the signed standalone installer; it publishes only the digest-bound bbxdo helper.\n' >&2
    return 64
}

remove_temporary_installer_sudo() {
    :
}

# Pre-install function to ensure proper setup
pre_install() {
    # Check if we're running as root
    if [ "$(id -u)" -eq 0 ]; then
        printf "${RED}ERROR: The legacy in-process root installer is retired.${NC}\n" >&2
        printf 'Use the signed standalone installer with BBX_INSTALL_USER set to an existing operator.\n' >&2
        return 64
        # Historical root handoff remains below only until the dead install_bbx
        # function is removed; this unconditional refusal makes it unreachable.
        echo "Warning: Do not install as root."

        if [ "$(uname -s)" = "Darwin" ]; then
          echo "Re-run bbx install from a regular operator account with sudo capabilities."
          echo "For example, see: https://web.archive.org/web/20241210214342/https://jefftriplett.com/2022/enable-sudo-without-a-password-on-macos/"
          exit 1
        fi

        # Prompt for a non-root user to run the install as
        if [ -z "$BBX_INSTALL_USER" ]; then
          # Check if we're in non-interactive mode (CI/CD)
          if [[ -n "$BBX_TEST_AGREEMENT" ]] || [ ! -t 0 ]; then
            printf "${RED}ERROR: Running as root in non-interactive mode requires BBX_INSTALL_USER environment variable${NC}\n"
            printf "${BLUE}Please set BBX_INSTALL_USER to a non-root username (e.g., export BBX_INSTALL_USER=bbxuser)${NC}\n"
            printf "${YELLOW}Example: export BBX_INSTALL_USER=bbxuser && ./bbx.sh install${NC}\n"
            exit 1
          fi
          # Interactive mode - prompt for username
          read -p "Enter a regular user to run the installation: " install_user
          if [ -z "$install_user" ]; then
              printf "${RED}ERROR: A username is required${NC}\n"
              exit 1
          fi
        else
          install_user="${BBX_INSTALL_USER}"
        fi

        mkdir -p "$BB_CONFIG_DIR"
        echo "$install_user" > "$BB_CONFIG_DIR"/.install_user

        # Check if sudo is installed first - we need it before modifying /etc/sudoers
        if ! command -v sudo &>/dev/null; then
            echo "Sudo not found, installing sudo..."
            if [ -f /etc/debian_version ]; then
                apt update && apt install -y sudo
            elif [ -f /etc/redhat-release ]; then
                yum install -y sudo
            else
                echo "Unsupported distribution."
                exit 1
            fi
        fi

        # Check if curl is installed, and install if missing
        if ! command -v curl &>/dev/null; then
            echo "Curl not found, installing curl..."
            if [ -f /etc/debian_version ]; then
                apt update && apt install -y curl
            elif [ -f /etc/redhat-release ]; then
                yum install -y curl
            else
                echo "Unsupported distribution for curl installation."
                exit 1
            fi
        fi
        if ! command -v adduser &>/dev/null; then
            echo "adduser not found, installing adduser..."
            if [ -f /etc/debian_version ]; then
                apt update && apt install -y adduser
            elif [ -f /etc/redhat-release ]; then
                yum install -y adduser
            else
                echo "Unsupported distribution for adduser installation."
                exit 1
            fi
        fi

        # Check if the user exists, offer to create if not. The runtime
        # account is deliberately not added to sudo/wheel.
        if id "$install_user" &>/dev/null; then
            echo "User $install_user found."
        else
            printf "${YELLOW}User $install_user does not exist. Creating...${NC}\n"
            create_master_user "$install_user"
        fi

        # The legacy wrapper still performs privileged installation steps as
        # the runtime principal. Grant exact-user sudo only while this
        # root-owned parent supervises that one install, then remove it on
        # every exit path. No Internet-facing service starts before cleanup.
        create_temporary_installer_sudo "$install_user" || exit 1
        trap 'remove_temporary_installer_sudo' EXIT
        trap 'remove_temporary_installer_sudo; exit 130' INT HUP TERM

        install_group="$(id -gn "$install_user")"
        local user_home
        user_home="$(getent passwd "$install_user" | cut -d: -f6)"

        # Fix ownership of any root-created files BEFORE switching to user
        if [[ -d "$BB_CONFIG_DIR" ]]; then
            chown -R "${install_user}:${install_group}" "$BB_CONFIG_DIR" 2>/dev/null || true
        fi

        cp -f "$0" /tmp/bbx.sh
        chmod +x /tmp/bbx.sh
        chown "${install_user}:${install_group}" /tmp/bbx.sh

        # Build a comprehensive env file to persist vars across the login shell.
        # Include all BBX-related vars plus PATH-related vars for nvm/node.
        local su_env_vars=(
          BBX_INSTALL_HOSTNAME BBX_INSTALL_EMAIL BBX_HOSTNAME BBX_EMAIL EMAIL
          LICENSE_KEY BBX_TEST_AGREEMENT STATUS_MODE
          INSTALL_DOC_VIEWER BBX_NO_UPDATE BBX_RELEASE_REPO BBX_RELEASE_TAG
          TARGET_RELEASE_REPO PRIVATE_TAG GH_TOKEN GITHUB_TOKEN BBX_INSTALL_USER
          BB_QUICK_EXIT NVM_DIR NODE_PATH
        )
        local env_file
        env_file="${user_home}/.bbx_env_restore.sh"
        # Start fresh
        : > "$env_file"
        local var val
        for var in "${su_env_vars[@]}"; do
          val="${!var-}"
          [[ -n "$val" ]] || continue
          printf 'export %s=%q\n' "$var" "$val" >> "$env_file"
        done
        # Preserve PATH separately (critical for finding nvm, node, etc.)
        if [[ -n "${PATH:-}" ]]; then
          printf 'export PATH=%q\n' "$PATH" >> "$env_file"
        fi
        chown "${install_user}:${install_group}" "$env_file" 2>/dev/null || true
        chmod 640 "$env_file" 2>/dev/null || true

        # Switch to the non-root user and run install
        echo "Switching to user $install_user..."
        local install_rc
        if su - "$install_user" -c "set -a; source $(printf '%q' "$env_file"); /tmp/bbx.sh install"; then
          install_rc=0
        else
          install_rc=$?
        fi
        remove_temporary_installer_sudo
        trap - EXIT INT HUP TERM

        if [[ -z "$BBX_TEST_AGREEMENT" ]] || [ -t 0 ]; then
          # Replace the root shell with the new user's shell
          exec su - "$install_user" -c "set -a; source $(printf '%q' "$env_file"); rm -f $(printf '%q' "$env_file"); bash -l"
        else
          # In CI/CD mode, keep env file for test script handoff and return install exit code
          # The test script will source this file when it hands off to the install user
          if [[ $install_rc -eq 0 ]]; then
            return 1  # Signal to caller that we've handled root->user switch
          else
            rm -f "$env_file"
            exit $install_rc
          fi
        fi
    else
        # If not running as root, continue with the normal install
        echo "Running as non-root user, proceeding with installation..."
        return 0
    fi
}

uninstall() {
    printf "${YELLOW}Uninstalling BrowserBox...${NC}\n"
    printf "${BLUE}This will remove all BrowserBox files, including config and installation directories.${NC}\n"
    read -r -p "Are you sure you want to proceed? (yes/no): " CONFIRM
    if [ "$CONFIRM" != "yes" ]; then
        printf "${RED}Uninstall cancelled.${NC}\n"
        exit 0
    fi
    if [ -d "$BB_CONFIG_DIR" ]; then
        printf "${YELLOW}Removing config directory: $BB_CONFIG_DIR...${NC}\n"
        printf "${RED}[WARNING!] This will clear all your BrowserBox website data, settings, cookies and history. Are you sure you want to delete this directory?${NC}\n"
        read -r -p "Confirm removal of $BB_CONFIG_DIR? (yes/no): " CONFIRM_CONFIG
        if [ "$CONFIRM_CONFIG" = "yes" ]; then
            rm -rf "$BB_CONFIG_DIR" && printf "${GREEN}Removed $BB_CONFIG_DIR${NC}\n" || printf "${RED}Failed to remove $BB_CONFIG_DIR${NC}\n"
        else
            printf "${YELLOW}Skipping $BB_CONFIG_DIR removal${NC}\n"
        fi
    fi
    if [ -d "$BBX_HOME" ]; then
        printf "${YELLOW}Removing .bbx directory: $BBX_HOME...${NC}\n"
        read -r -p "Confirm removal of $BBX_HOME? (yes/no): " CONFIRM_BBX
        if [ "$CONFIRM_BBX" = "yes" ]; then
            rm -rf "$BBX_HOME" && printf "${GREEN}Removed $BBX_HOME${NC}\n" || printf "${RED}Failed to remove $BBX_HOME${NC}\n"
        else
            printf "${YELLOW}Skipping $BBX_HOME removal${NC}\n"
        fi
    fi
    if [ -d "$BBX_SHARE" ]; then
        printf "${YELLOW}Removing system install directory: $BBX_SHARE...${NC}\n"
        read -r -p "Confirm removal of $BBX_SHARE? (yes/no): " CONFIRM_SYSTEM
        if [ "$CONFIRM_SYSTEM" = "yes" ]; then
            if _bbx_bbxdo release.uninstall data; then
                printf "${GREEN}Removed $BBX_SHARE${NC}\n"
            else
                printf "${RED}Failed to remove $BBX_SHARE${NC}\n" >&2
                return 1
            fi
        else
            printf "${YELLOW}Skipping $BBX_SHARE removal${NC}\n"
        fi
    fi
    if [[ -e "$BBXDO_PATH" || -e /usr/local/bin/bbx || -e /usr/local/bin/browserbox ]]; then
        printf "${YELLOW}Removing global BrowserBox commands...${NC}\n"
        read -r -p "Confirm removal of global BrowserBox commands? (yes/no): " CONFIRM_BIN
        if [ "$CONFIRM_BIN" = "yes" ]; then
            if ! _bbx_bbxdo release.uninstall commands; then
                printf "${RED}Failed to remove the global BrowserBox commands.${NC}\n" >&2
                return 1
            fi
        else
            printf "${YELLOW}Skipping global command removal${NC}\n"
        fi
    fi
    printf "${GREEN}Uninstall complete.${NC}\n"
    exit 0
}

certify() {
  load_config
  printf "${YELLOW}Certifying BrowserBox license...${NC}\n"

  # Check if a license key was provided as an argument
  if [ -n "$1" ]; then
    LICENSE_KEY="$1"
    if [[ "$LICENSE_KEY" =~ ^[A-Z0-9]{4}(-[A-Z0-9]{4}){7}$ ]]; then
      export LICENSE_KEY
      certout="$(bash -c "export LICENSE_KEY=\"$LICENSE_KEY\"; bbcertify --force-license --no-reservation 2>&1")"
      if [[ "$?" -eq 0 ]]; then
        printf "${GREEN}License key validated with server.${NC}\n"
        save_config
        printf "${GREEN}Certification complete.${NC}\n"
        return 0
      else
        printf "${RED}ERROR: License key invalid or server unreachable.${NC}\n"
        echo "Certification output: $certout"
        exit 1
      fi
    else
      printf "${RED}ERROR: Invalid format. Must be 8 groups of 4 uppercase A-Z0-9 characters, separated by hyphens.${NC}\n"
      exit 1
    fi
  fi

  # No argument provided, proceed with existing logic
  if [ -n "$LICENSE_KEY" ]; then
    printf "${BLUE}Current key: $LICENSE_KEY${NC}\n"
    if [[ -z "$BBX_TEST_AGREEMENT" ]]; then
      printf "Press Enter to validate it, or enter a new key to update: "
      read -r new_key
      if [ -z "$new_key" ]; then
        # Empty input: validate the current key
        if validate_license_key; then
          printf "${GREEN}License certified.${NC}\n"
        else
          printf "${YELLOW}Current key is invalid. Please enter a new one.${NC}\n"
          validate_license_key "true"  # Force prompt for a new key if validation fails
        fi
      else
        # Non-empty input: use it as the new key and validate
        LICENSE_KEY="$new_key"
        if [[ "$LICENSE_KEY" =~ ^[A-Z0-9]{4}(-[A-Z0-9]{4}){7}$ ]]; then
          export LICENSE_KEY
          certout="$(bash -c "export LICENSE_KEY=\"$LICENSE_KEY\"; bbcertify --force-license --no-reservation 2>&1")"
          if [[ "$?" -eq 0 ]]; then
            printf "${GREEN}License key validated with server.${NC}\n"
            save_config
          else
            printf "${RED}ERROR: License key invalid or server unreachable.${NC}\n"
            echo "Certification output: $certout"
            validate_license_key "true"  # Fall back to full prompt loop if invalid
          fi
        else
          printf "${RED}ERROR: Invalid format. Must be 8 groups of 4 uppercase A-Z0-9 characters, separated by hyphens.${NC}\n"
          validate_license_key "true"  # Fall back to full prompt loop if format is wrong
        fi
      fi
    else
      # BBX_TEST_AGREEMENT is set, skip interactive prompt and validate current key
      if validate_license_key; then
        printf "${GREEN}License certified.${NC}\n"
      else
        printf "${RED}Current key ($LICENSE_KEY) is invalid in test mode.${NC}\n"
        exit 1
      fi
    fi
  else
    printf "${BLUE}No product key found. Please enter one.${NC}\n"
    validate_license_key "true"  # Force prompt for initial setup
  fi
  printf "${GREEN}Certification complete.${NC}\n"
}

ng_run() {
  if _bbx_for_active; then
    _for_ng_run "$@"
    return $?
  fi

  banner
  _bbx_adopt_config ng
  load_config
  ensure_deps || return $?

  # Trigger setup if not fully configured
  if [ -z "$HOST_PER_SERVICE" ] || [ -z "$PORT" ] || [ -z "$BBX_HOSTNAME" ] || [[ ! -f "${BB_CONFIG_DIR}/test.env" ]] ; then
    printf "${YELLOW}BrowserBox not fully set up. Running 'bbx setup' first...${NC}\n"
    BBX_CONFIG_OWNER_OVERRIDE=ng setup -z "$@" || return $? # Pass any arguments like --port to setup
    load_config
  fi

  # Always run the globally installed, fixed-path setup_nginx for ng-run.
  printf "${YELLOW}Starting Nginx setup...${NC}\n"
  local setup_nginx_path=""
  setup_nginx_path="$(_bbx_fixed_global_command setup_nginx)" || return 1
  if [[ -x "$setup_nginx_path" ]]; then
    if ! DOMAIN="${BBX_CALLER_DOMAIN:-}" "$setup_nginx_path"; then
      printf "${RED}Nginx setup failed. Aborting.${NC}\n"
      exit 1
    fi
    printf "${GREEN}Nginx setup complete.${NC}\n"
  else
    printf "${YELLOW}Warning: setup_nginx command not found. Nginx setup skipped.${NC}\n"
    printf "${YELLOW}This command should have been installed during 'bbx install'. Try reinstalling.${NC}\n"
  fi

  # Now, call the main run command, passing all original arguments.
  # The run command will handle calling setup if it's the very first run.
  BBX_CONFIG_OWNER_OVERRIDE=ng run "$@"
}

ng_config() {
  load_config
  local setup_nginx_path=""
  setup_nginx_path="$(_bbx_fixed_global_command setup_nginx)" || return 1
  if [[ ! -x "$setup_nginx_path" ]]; then
    printf "${RED}ng-config unavailable: setup_nginx is not installed. Reinstall BrowserBox commands.${NC}\n" >&2
    return 1
  fi
  if (($# == 0)); then
    "$setup_nginx_path" --ng-config print
  else
    "$setup_nginx_path" --ng-config "$@"
  fi
}

flipbook_finalize() {
    # Thin launcher — all flipbook logic lives in `browserbox flipbook-finalize`.
    # It handles: frame validation, site generation, cleanup.
    # The process sets its own title so stop_bbpro's pkill won't kill it.
    local claimed_dir="${1:-}"
    printf "${YELLOW}Finalizing flipbook recording...${NC}\n"

    local fb_args=("$BBX_FLIPBOOK_DIR")
    if [[ -n "$claimed_dir" ]]; then
      fb_args+=("--recording-dir" "$claimed_dir")
    fi

    BBX_FLIPBOOK_DESCRIPTION="${BBX_FLIPBOOK_DESCRIPTION:-}" \
      browserbox flipbook-finalize "${fb_args[@]}"
    local rc=$?

    # Exit codes from browserbox flipbook-finalize:
    #   0  = success        10 = no recording
    #   11 = already claimed 12 = no frames
    #   1  = error
    case "$rc" in
      0)
        printf "%b\n" "${GREEN}Flipbook site generated: ${BBX_FLIPBOOK_DIR}/index.html${NC}" >&2
        printf "To publish the entire directory to Cloudflare Pages, run: bbx flipbook-deploy %q\n" "$BBX_FLIPBOOK_DIR" >&2
        if [[ "${2:-}" == 1 || "${BBX_FLIPBOOK_DEPLOY_CF:-}" == 1 ]]; then
          flipbook_deploy_cf_pages || true
        fi
        ;;
      10|11|12)
        # Benign — messages already printed by the Node process
        ;;
      *)
        printf "${RED}Flipbook site generation failed (exit ${rc})${NC}\n"
        ;;
    esac
    # Flipbook issues must never cause bbx stop to exit non-zero
    return 0
}

flipbook_deploy_cf_pages() {
    # Deploy the entire flipbook directory (index.html + all recording subdirs)
    if [[ ! -f "${BBX_FLIPBOOK_DIR}/index.html" ]]; then
      printf "${YELLOW}No flipbook index page found, skipping deploy${NC}\n"
      return 0
    fi

    if ! command -v wrangler &>/dev/null; then
      printf '%s\n' 'Wrangler is not installed; no deployment was made.' >&2
      printf '%s\n' 'Install it manually with: npm install -g wrangler' >&2
      printf 'Then authenticate with: wrangler login\n' >&2
      printf 'Deploy the entire directory with: bbx flipbook-deploy %q\n' "$BBX_FLIPBOOK_DIR" >&2
      return 0
    fi

    # Project name from directory basename (sanitize for CF Pages)
    local project_name="$(basename "${BBX_FLIPBOOK_DIR}")"
    project_name="$(echo "$project_name" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9-]/-/g' | sed 's/--*/-/g' | sed 's/^-//;s/-$//')"
    if [[ -z "$project_name" ]]; then
      project_name="browserbox-flipbook"
    fi

    printf "${YELLOW}Deploying flipbook to Cloudflare Pages (project: ${project_name})...${NC}\n"
    wrangler pages deploy "$BBX_FLIPBOOK_DIR" --project-name "$project_name" || {
      printf "${RED}Cloudflare Pages deploy failed.${NC}\n"
      printf "${YELLOW}You may need to run: wrangler login${NC}\n"
      printf "${GREEN}Your flipbook is at: ${BBX_FLIPBOOK_DIR}/index.html${NC}\n"
      return 1
    }

    printf "${GREEN}Flipbook deployed to Cloudflare Pages!${NC}\n"
}

stop() {
    local deploy_flipbook=0 arg
    for arg in "$@"; do
      [[ "$arg" == --deploy-flipbook ]] && deploy_flipbook=1
    done
    if _bbx_for_active; then
      if [[ "$deploy_flipbook" == 1 ]]; then
        printf '%s\n' 'Flipbook deployment is not supported with --for.' >&2
        return 1
      fi
      _for_stop "$@"
      return $?
    fi

    load_config

    _bbx_browser_adopted() {
      local mode="" port="" generation=""
      local record="${BROWSERBOX_PM2_HOME:-$BB_CONFIG_DIR}/pm2/bb-main/chrome-owner"
      [[ -r "$record" ]] && read -r mode port generation < "$record" || true
      [[ "$mode" == adopted ]]
    }
    local adopted_browser=0
    if _bbx_browser_adopted; then adopted_browser=1; fi

    printf "${YELLOW}Stopping BrowserBox (current user)...${NC}\n"
    # Also stop any Cloudflare tunnel started by bbx cf-run
    if [[ -z "${BBX_INSTANCE_NAME:-}" && "$adopted_browser" == 0 ]]; then kill_cf_tunnel quiet; fi
    # Clear login link so stale CF links aren't reused by next bbx run
    rm -f "${BB_CONFIG_DIR}/login.link"

    # Write the stop sentinel BEFORE killing services.
    # When dying services run their shutdown hooks (branch-bbx-stop.js),
    # the sentinel tells them "an external stop is already handling cleanup"
    # so they release their license but do NOT spawn a redundant `bbx stop`.
    printf '%s' "$$" > "$STOP_SENTINEL"

    # Reserve the flipbook recording dir BEFORE stop_bbpro kills the services.
    # The atomic mv ensures only one stop instance can claim the recording.
    # The actual flipbook logic (validation, generation, cleanup) is all in Node.
    local _fb_claimed=""
    if [[ -n "${BBX_FLIPBOOK_DIR:-}" ]]; then
      local _fb_rec="${BB_CONFIG_DIR}/flipbook_recording"
      if [[ -d "${_fb_rec}/pages" ]]; then
        _fb_claimed="${_fb_rec}.claim.$$"
        mv "${_fb_rec}" "${_fb_claimed}" 2>/dev/null || _fb_claimed=""
      fi
    fi

    # Ignore SIGTERM for the rest of stop(). stop_bbpro sends process-group
    # signals that can arrive asynchronously.
    trap '' TERM

    _bbx_clear_stale_launch_locks
    run_quietly stop_bbpro || {
      printf "${RED}Failed to stop. Check if BrowserBox is running.${NC}\n"
      rm -f "$STOP_SENTINEL"
      trap - TERM
      exit 1
    }
    printf "${GREEN}BrowserBox stopped.${NC}\n"

    # Reap stragglers (ENHANCEMENTS.md E2): helper workers have been observed
    # surviving stop (browserbox-sound et al leaked across restarts). Sweep the
    # current user's helper processes: TERM, brief grace, then KILL survivors.
    _bbx_reap_stragglers() {
      local pat='browserbox-(sound|devtools|microfilm)|(^|/)parec($| )'
      local pids
      # Helpers of a named instance are not the default stop's to reap.
      _bbx_load_default_pids
      pids=$(pgrep -u "$USER" -f "$pat" 2>/dev/null | bbx_default_pids || true)
      [[ -z "$pids" ]] && return 0
      kill $pids 2>/dev/null || true
      sleep 2
      pids=$(pgrep -u "$USER" -f "$pat" 2>/dev/null | bbx_default_pids || true)
      if [[ -n "$pids" ]]; then
        kill -9 $pids 2>/dev/null || true
        printf "${YELLOW}Reaped lingering helper processes.${NC}\n"
      fi
    }
    if [[ -z "${BBX_INSTANCE_NAME:-}" && "$adopted_browser" == 0 ]]; then _bbx_reap_stragglers; fi

    # Flipbook: finalize locally; deployment requires explicit opt-in.
    # All flipbook logic (claim, generation, cleanup) lives in the Node process.
    if [[ -n "${BBX_FLIPBOOK_DIR:-}" ]]; then
      flipbook_finalize "$_fb_claimed" "$deploy_flipbook"
    fi

    # Remove the sentinel — stop is complete.
    rm -f "$STOP_SENTINEL"
    trap - TERM
}

# Install this build's desktop GUI for the current user (the browserbox binary
# carries it and verifies it) and open it. The install path is printed to stderr
# so it can be pinned, added to a dock or given a desktop shortcut.
gui() {
  local reinstall=""
  case "${1:-}" in
    --reinstall) reinstall="--force" ;;
    "") ;;
    *) printf 'Usage: bbx gui [--reinstall]\n' >&2; return 2 ;;
  esac
  local binary
  binary="$(command -v browserbox 2>/dev/null || true)"
  if [[ -z "$binary" ]]; then
    printf '%b\n' "${RED}bbx gui: the browserbox binary is not installed. Run the BrowserBox installer first.${NC}" >&2
    return 1
  fi
  # A binary from before the GUI would treat --install-gui as "start".
  if ! "$binary" --help 2>/dev/null | grep -q -- '--install-gui'; then
    printf '%b\n' "${YELLOW}This BrowserBox build does not include the desktop GUI. Run bbx update to get a release that does.${NC}" >&2
    return 3
  fi
  local result status=0
  result="$("$binary" --install-gui ${reinstall:+"$reinstall"})" || status=$?
  if (( status != 0 )); then
    if (( status == 3 )); then
      printf '%b\n' "${YELLOW}This BrowserBox build does not include the desktop GUI. Run bbx update to get a release that does.${NC}" >&2
    fi
    return "$status"
  fi
  local app executable
  app="$(printf '%s' "$result" | sed -n 's/.*"path":"\([^"]*\)".*/\1/p' | sed 's/\\\\/\\/g')"
  executable="$(printf '%s' "$result" | sed -n 's/.*"executable":"\([^"]*\)".*/\1/p' | sed 's/\\\\/\\/g')"
  if [[ -z "$app" || -z "$executable" ]]; then
    printf 'bbx gui: the GUI installer returned no path: %s\n' "$result" >&2
    return 1
  fi
  printf 'BrowserBox GUI: %s\n' "$app" >&2

  # The GUI drives this bbx. Resolve it once so the window does not depend on
  # the desktop session's PATH.
  local self="$0"
  [[ "$self" == */* ]] || self="$(command -v "$self" 2>/dev/null || printf '%s' "$self")"
  self="$(cd "$(dirname "$self")" && pwd)/$(basename "$self")"

  if [[ "$(uname -s)" == "Darwin" ]]; then
    local open_args=(-n "$app") var
    for var in PATH BBX_NO_UPDATE BBX_BROWSER_PATH CHROME_PATH BBX_USER_DATA_DIR BBX_ADOPT_CDP_PORT BBX_MINIMAL_MODE \
      BBX_DISABLE_DOCS BBX_DOC_SERVICE BBX_SERVICES \
      BBX_DOCKER_IMAGE BBX_DOCKER_CONTEXT BBX_DOCKER_REPOSITORY BBX_DOCKER_HOME \
      BBX_SSLCERTS_DIR SSLCERTS_DIR XDG_CONFIG_HOME LICENSE_KEY; do
      if [[ -n "${!var:-}" ]]; then open_args+=(--env "${var}=${!var}"); fi
    done
    open "${open_args[@]}" --args "$self"
    return $?
  fi
  if [[ -z "${DISPLAY:-}" ]]; then
    printf '%b\n' "${YELLOW}No X11 display is available (DISPLAY is not set). Open the GUI from a desktop session: ${executable}${NC}" >&2
    return 1
  fi
  if command -v setsid >/dev/null 2>&1; then
    setsid "$executable" "$self" </dev/null >/dev/null 2>&1 &
  else
    nohup "$executable" "$self" </dev/null >/dev/null 2>&1 &
  fi
  return 0
}

logs() {
    printf "${YELLOW}Displaying BrowserBox logs...${NC}\n"
    browserbox pm2 list || printf "${YELLOW}browserbox pm2 list failed (services may not be running).${NC}\n"
    printf "${YELLOW}Tail a service log with:${NC} browserbox pm2 logs bb-main --lines 50\n"
}

# Helper function to convert epoch time to a timestamp format for touch -t
epoch_to_timestamp() {
  local epoch="$1"
  if [ "$(uname)" = "Darwin" ]; then
    # macOS uses date -r to convert epoch to a formatted string
    date -r "$epoch" +%Y%m%d%H%M.%S
  else
    # Linux uses date -d with @epoch
    date -d @"$epoch" +%Y%m%d%H%M.%S
  fi
}

is_lock_file_recent() {
  local lock_file="$1"
  # Check if the lock file exists
  if [ ! -f "$lock_file" ]; then
    return 1  # File doesn’t exist, so not recent
  fi

  # If lock_file points to a binary that no longer exists, treat it as stale
  if [ "$lock_file" = "$PREPARING_FILE" ]; then
    local prepared_path
    prepared_path=$(sed -n '2p' "$lock_file" 2>/dev/null)
    if [[ -n "$prepared_path" ]] && [[ ! -f "$prepared_path" ]]; then
      rm -f "$lock_file" 2>/dev/null || true
      return 1
    fi
  fi

  # Create a temporary file with a unique name based on process ID
  local temp_file="/tmp/lock_check_$$"
  touch "$temp_file" || return 1  # Create the temp file; fail if it can’t be created

  # Get current time in seconds since epoch
  local current_time=$(date +%s)
  # Calculate the time 37 minutes ago (2220 seconds) as updates should never take longer than that
  local one_hour_ago=$((current_time - 2220))
  # Convert to a timestamp format compatible with touch -t
  local timestamp=$(epoch_to_timestamp "$one_hour_ago")

  # Set the temp file’s modification time the max allowed update preparing time
  touch -t "$timestamp" "$temp_file"

  # Check if the lock file is newer than the temp file
  if [ "$lock_file" -nt "$temp_file" ]; then
    rm "$temp_file"
    return 0  # Lock file is less than 1 hour old
  else
    rm "$temp_file"
    rm -f "$lock_file"
    return 1  # Lock file is older than 1 hour update is error or timed out
  fi
}

# Prefer releases; roll back or forward to whatever /releases/latest says.
# Hand the requested command to the wrapper that was just installed.
#
# Phase two runs before the dispatcher, so nothing the user asked for has
# happened yet and a re-exec is free. Without it the rest of this run is the
# pre-update bbx.sh driving the post-update browserbox binary — one command's
# worth of version skew. BBX_REEXEC_AFTER_UPDATE makes it strictly once per
# command; the re-exec'd process skips the update check entirely.
_bbx_reexec_after_install() {
  [[ -n "${BBX_REEXEC_AFTER_UPDATE:-}" ]] && return 0
  [[ -x "$BBX_BIN" ]] || return 0
  printf "${GREEN}Update installed. Running your command on the new version...${NC}\n" >&2
  export BBX_REEXEC_AFTER_UPDATE=1
  exec "$BBX_BIN" "${BBX_ORIGINAL_ARGV[@]}"
}

check_and_prepare_update() {
  if [[ -n "$BBX_NO_UPDATE" ]]; then
    return 0
  fi
  # At most one update attempt per command: we are already the re-exec.
  if [[ -n "${BBX_REEXEC_AFTER_UPDATE:-}" ]]; then
    return 0
  fi
  # Skip update checks for these commands
  # (fleet: acquire/release are machine-to-machine fast paths)
  ([ "$1" = "uninstall" ] || [ "$1" = "update" ] || [ "$1" = "install" ] || [ "$1" = "update-background" ] || [ "$1" = "fleet" ]) && return 0

  load_config
  mkdir -p "$BB_CONFIG_DIR"
  chmod 700 "$BB_CONFIG_DIR"

  # Prepared downloads bypass the check interval, but still have to match
  # freshly resolved metadata before the foreground installs them below.

  # Define the last update check file and time constraints
  local last_update_check_file="${BB_CONFIG_DIR}/last_update_check"
  local current_time
  current_time=$(date +%s)
  local one_hour_ago=$((current_time - 3600))

  # Check if we should perform an update check
  if [ -f "$last_update_check_file" ] && [ ! -f "$PREPARED_FILE" ]; then
    local last_check_time
    last_check_time=$(cat "$last_update_check_file")
    if [[ "$last_check_time" -gt "$one_hour_ago" ]]; then
      # It's been less than an hour, so skip the check
      return 0
    fi
  fi

  printf "${YELLOW}Checking for BrowserBox updates...${NC}\n" >&2
  # Proceed with the update check and record the time
  echo "$current_time" > "$last_update_check_file"

  # Determine the live latest release BEFORE touching any prepared bits
  local repo_tag
  repo_tag="$(get_latest_repo_version stable)"
  if [[ "$repo_tag" == unknown* ]]; then
    printf "${YELLOW}Skipping update: could not determine latest release.${NC}\n" >&2
    return 0
  fi

  # If a prepared binary exists, only install it if it matches the live latest
  if [ -f "$PREPARED_FILE" ]; then
    local prepared_binary
    prepared_binary=$(sed -n '2p' "$PREPARED_FILE" 2>/dev/null)
    local prepared_tag
    prepared_tag=$(sed -n '3p' "$PREPARED_FILE" 2>/dev/null)
    
    if [[ -n "$prepared_binary" ]] && [[ -f "$prepared_binary" ]] && [[ "$prepared_tag" == "$repo_tag" ]]; then
      printf "${YELLOW}Prepared update (${prepared_tag}) matches latest. Installing...${NC}\n" >&2
      if check_prepare_and_install "$repo_tag"; then
        _bbx_reexec_after_install
        return 0
      fi
    else
      printf "${YELLOW}Prepared update (${prepared_tag}) is stale vs latest (${repo_tag}); removing it.${NC}\n" >&2
      rm -rf "$BBX_NEW_DIR" 2>/dev/null
      rm -f "$PREPARED_FILE" "$PREPARING_FILE" 2>/dev/null
    fi
  fi

  # Compare installed vs latest release (works for roll-forward or roll-back)
  local current_version
  current_version="$(get_canonical_bbx_version)"
  # Normalize for comparison (add 'v' prefix if missing)
  local current_tag="$current_version"
  if [[ "$current_tag" != "unknown" ]] && [[ "$current_tag" != v* ]]; then
    current_tag="v$current_tag"
  fi
  
  printf "${BLUE}Current: $current_tag${NC}\n" >&2
  printf "${BLUE}Latest: $repo_tag${NC}\n" >&2

  if [[ "$current_tag" == "$repo_tag" ]]; then
    printf "${GREEN}Already on the latest version (${repo_tag}).${NC}\n" >&2
    [ -d "$BBX_NEW_DIR" ] && rm -rf "$BBX_NEW_DIR" && printf "${YELLOW}Cleaned up $BBX_NEW_DIR${NC}\n"
    return 0
  fi

  # Prepare target version in background; installation will run after prep
  if [[ -n "$BBX_DEBUG" ]]; then
    printf "${GREEN}Background update starting to ${repo_tag}...${NC}\n" >&2
    update_background "$repo_tag"
  else
    update_background "$repo_tag" &
    printf "${GREEN}Background update started to ${repo_tag}. Check $LOG_FILE for progress.${NC}\n" >&2
  fi
  return 0
}

download_release_manifest() {
  local tag="$1"
  local dest_dir="$2"
  mkdir -p "$dest_dir" || return 1
  # Mirror first, GitHub as fallback. The manifest is signed, so a mirror that
  # serves a stale or altered manifest fails signature verification downstream.
  fetch_release_asset "$tag" "release.manifest.json" "${dest_dir}/release.manifest.json" --retry 3 --retry-all-errors || return 1
  fetch_release_asset "$tag" "release.manifest.json.sig" "${dest_dir}/release.manifest.json.sig" --retry 3 --retry-all-errors || return 1
  chmod 644 "${dest_dir}/release.manifest.json" "${dest_dir}/release.manifest.json.sig" 2>/dev/null || true
  return 0
}

release_integrity_public_key() {
  cat <<'KEY'
-----BEGIN PUBLIC KEY-----
MIICIjANBgkqhkiG9w0BAQEFAAOCAg8AMIICCgKCAgEAnqKI++Z5x+cHF1je6Ww9
r3hNRuefjZzlJGPD56IQTbVIDXZT45uGNHelg+BjlZezdGH86y29zKgx2g3pt8cC
Yp8KMSgg69uo9EVFlDw8HQ1Sf7rciiU89neb48lkm5GfzXtAyIFWQj83AHDblQUq
UJoXuu7YQLskHiRa0YPOkPf5KUHS8Yv1OJwXldsmd/+NGCrZki1o6xEt55B5qo3J
89jUiVnSafUhZXuQiwYfRT5MVoBBFl6TK/kg3qTF4oVBvz0r4HO/C1uAEytaDEI4
CFy2XO6i64DgSbkjzXCsomlHU0ywPbLxXPUst5AZwX62f/caGKGZs7IrZDBYNI2k
bBZ5fCAFhExwI0HUVIFC31YFpFRZB3UnVQdE0q8UuZyCstubPk7gdkEljnCXDnMB
bvgk5+5y8WgCrbu3mndlbb4K9NqxFq3tJppM8Gq8Rip94DghUBlRMXCBwaZ+EsBZ
ZwkpTdoWvsJcO+NwHscRvHNRcDRUrDwMrTpSs/cfCRMUo0ze0ZxpenCQuQpae7ei
Rs4+aW0rrwZBFo+o5GNWDOADAoD4JEPBNuSJyOw4mjdTgf8O9pIJfDF7HtX7pHr7
e8u3jamSWvZSZA+50fI6iL05JUDA4cQ529voRTxiLALgLkSnlGY2EQrDr9A8lH4/
hYdYq1pXWapoaFZTuPK4ln8CAwEAAQ==
-----END PUBLIC KEY-----
KEY
}

verify_release_bundle() {
  local manifest_path="$1"
  local signature_path="$2"
  local binary_path="$3"
  local artifact_key="$4"
  local work_dir
  work_dir="$(mktemp -d)" || return 1

  if ! command -v openssl >/dev/null 2>&1 || ! command -v jq >/dev/null 2>&1; then
    printf "${RED}openssl and jq are required to verify BrowserBox updates.${NC}\n" >&2
    rm -rf "$work_dir"
    return 1
  fi

  release_integrity_public_key > "$work_dir/key.pem"
  printf 'INTEGRITY/RELEASE_MANIFEST/v1\0' > "$work_dir/payload"
  cat "$manifest_path" >> "$work_dir/payload"

  if command -v xxd >/dev/null 2>&1; then
    xxd -r -p "$signature_path" > "$work_dir/signature.bin"
  elif command -v python3 >/dev/null 2>&1; then
    python3 - "$signature_path" "$work_dir/signature.bin" <<'PY'
import binascii
import pathlib
import sys
pathlib.Path(sys.argv[2]).write_bytes(binascii.unhexlify(pathlib.Path(sys.argv[1]).read_text().strip()))
PY
  else
    printf "${RED}xxd or python3 is required to verify the release signature.${NC}\n" >&2
    rm -rf "$work_dir"
    return 1
  fi

  if ! openssl dgst -sha256 -verify "$work_dir/key.pem" -signature "$work_dir/signature.bin" "$work_dir/payload" >/dev/null 2>&1; then
    printf "${RED}Release manifest signature verification failed.${NC}\n" >&2
    rm -rf "$work_dir"
    return 1
  fi

  local expected_sha actual_sha
  expected_sha="$(jq -er --arg key "$artifact_key" '.artifacts[$key].sha256 | select(test("^[0-9a-fA-F]{64}$"))' "$manifest_path" 2>/dev/null)" || {
    printf "${RED}Release manifest is missing a valid ${artifact_key} checksum.${NC}\n" >&2
    rm -rf "$work_dir"
    return 1
  }
  if command -v sha256sum >/dev/null 2>&1; then
    actual_sha="$(sha256sum "$binary_path" | awk '{print $1}')"
  else
    actual_sha="$(shasum -a 256 "$binary_path" | awk '{print $1}')"
  fi

  rm -rf "$work_dir"
  actual_sha="$(printf '%s' "$actual_sha" | tr '[:upper:]' '[:lower:]')"
  expected_sha="$(printf '%s' "$expected_sha" | tr '[:upper:]' '[:lower:]')"
  if [[ "$actual_sha" != "$expected_sha" ]]; then
    printf "${RED}Downloaded BrowserBox checksum mismatch for ${artifact_key}.${NC}\n" >&2
    printf "Expected: %s\nActual:   %s\n" "$expected_sha" "$actual_sha" >&2
    return 1
  fi
  printf "${GREEN}Verified signed release manifest and BrowserBox checksum.${NC}\n" >&2
}

install_release_manifest_from_dir() {
  local source_dir="$1"
  local source_manifest="${source_dir}/release.manifest.json"
  local source_signature="${source_dir}/release.manifest.json.sig"
  local user_manifest_dir="${HOME}/.config/dosaygo/bbpro"

  if [[ ! -f "$source_manifest" || ! -f "$source_signature" ]]; then
    printf "${RED}Release manifest files are missing from ${source_dir}${NC}\n" >&2
    return 1
  fi

  if [[ "${BBX_SUDOLESS:-false}" != true ]] &&
     _bbx_bbxdo release.manifest.install "$source_manifest" "$source_signature" >/dev/null; then
    printf "${GREEN}Release manifest installed through bbxdo${NC}\n"
    return 0
  fi

  mkdir -p "$user_manifest_dir"
  if cp "$source_manifest" "${user_manifest_dir}/release.manifest.json" && \
     cp "$source_signature" "${user_manifest_dir}/release.manifest.json.sig"; then
    chmod 644 "${user_manifest_dir}/release.manifest.json" "${user_manifest_dir}/release.manifest.json.sig" 2>/dev/null || true
    printf "${YELLOW}Release manifest installed to user config (no global write access)${NC}\n"
    return 0
  fi

  return 1
}

install_verified_release() {
  local candidate="$1" source_dir="$2" artifact_key="$3"
  local source_manifest="${source_dir}/release.manifest.json"
  local source_signature="${source_dir}/release.manifest.json.sig"
  if [[ "${BBX_SUDOLESS:-false}" == true ]]; then
    printf '%s\n' 'BrowserBox self-update is unavailable with BBX_SUDOLESS=true; bake the new global release into the image.' >&2
    return 77
  fi
  [[ -f "$source_manifest" && -f "$source_signature" ]] || {
    printf '%s\n' "Verified release manifest files are missing from ${source_dir}." >&2
    return 1
  }
  _bbx_bbxdo release.manifest.install "$source_manifest" "$source_signature" >/dev/null || return $?
  _bbx_bbxdo release.update "$candidate" "$artifact_key"
}

# True when a prepared update for exactly this tag is sitting on disk ready for
# phase two.
_bbx_prepared_matches() {
  local want="$1" prepared_binary prepared_tag
  [[ -f "$PREPARED_FILE" ]] || return 1
  prepared_binary="$(sed -n '2p' "$PREPARED_FILE" 2>/dev/null)"
  prepared_tag="$(sed -n '3p' "$PREPARED_FILE" 2>/dev/null)"
  [[ -n "$prepared_binary" ]] && [[ -x "$prepared_binary" ]] && [[ "$prepared_tag" == "$want" ]]
}

check_prepare_and_install() {
  if [[ -n "$BBX_NO_UPDATE" ]]; then
    return 0
  fi
  local repo_tag="$1"

  # Check if a prepared binary exists
  if [ -f "$PREPARED_FILE" ]; then
    local prepared_binary
    prepared_binary=$(sed -n '2p' "$PREPARED_FILE")
    
    # Verify the prepared binary exists and is executable
    if [ -f "$prepared_binary" ] && [ -x "$prepared_binary" ]; then
      local new_tag=""
      # Get tag from line 3 of PREPARED_FILE
      new_tag=$(sed -n '3p' "$PREPARED_FILE" 2>/dev/null)

      if [ "$new_tag" = "$repo_tag" ]; then
        printf "${YELLOW}Latest version prepared at $prepared_binary. Installing...${NC}\n"
        printf "${YELLOW}Latest version prepared at $prepared_binary. Installing...${NC}\n" >> "$LOG_FILE"

        # Install release manifest before binary (required for integrity verification)
        # Manifests go to data dirs only — never the binary location
        local prepared_dir
        prepared_dir="$(dirname "$prepared_binary")"
        local prepared_manifest="${prepared_dir}/release.manifest.json"
        local prepared_manifest_sig="${prepared_dir}/release.manifest.json.sig"
        if [[ ! -f "$prepared_manifest" || ! -f "$prepared_manifest_sig" ]]; then
          printf "${YELLOW}Prepared manifest files missing. Downloading fresh copy...${NC}\n" >> "$LOG_FILE"
          if ! download_release_manifest "$repo_tag" "$prepared_dir" >> "$LOG_FILE" 2>&1; then
            printf "${RED}Error: Prepared manifest files not found${NC}\n" >> "$LOG_FILE"
            printf "${RED}Error: Prepared manifest files not found${NC}\n"
            return 1
          fi
        fi

        local prepared_platform prepared_artifact_key
        prepared_platform="$(detect_platform)"
        case "$prepared_platform" in
          macos) prepared_artifact_key="darwin-arm64" ;;
          linux) prepared_artifact_key="linux-$(linux_release_arch)" ;;
          *) printf "${RED}Unsupported update platform: %s${NC}\n" "$prepared_platform"; return 1 ;;
        esac
        if ! verify_release_bundle "$prepared_manifest" "$prepared_manifest_sig" "$prepared_binary" "$prepared_artifact_key" >> "$LOG_FILE" 2>&1; then
          printf "${RED}Prepared update failed integrity verification; refusing to install.${NC}\n"
          return 1
        fi

        printf "${YELLOW}Installing verified release through bbxdo...${NC}\n" >> "$LOG_FILE"
        if ! install_verified_release "$prepared_binary" "$prepared_dir" "$prepared_artifact_key" >> "$LOG_FILE" 2>&1; then
          printf "${RED}Failed to install the verified prepared release.${NC}\n" >> "$LOG_FILE"
          printf "${RED}Failed to install the verified prepared release.${NC}\n"
          return 1
        fi
        ls -l "$BINARY_PATH" >> "$LOG_FILE" 2>&1

        # Post-install sanity: the prepared build is the one now installed.
        # bbxdo and release.install replace by rename, so there is no replacement
        # gap to poll through and nothing to recopy. The few retries only absorb
        # first-exec warm-up of a freshly written SEA binary.
        local expected_version installed_version tries
        expected_version="${repo_tag#v}"
        installed_version=""
        for (( tries = 0; tries < 5; tries++ )); do
          installed_version="$("$BINARY_PATH" --version 2>/dev/null | grep -oE '[0-9]+(\.[0-9]+)+')"
          [[ "$installed_version" == "$expected_version" ]] && break
          sleep 0.2
        done
        if [[ "$installed_version" != "$expected_version" ]]; then
          printf "${RED}Post-install version mismatch: got '%s', expected '%s'${NC}\n" "$installed_version" "$expected_version" >> "$LOG_FILE"
          return 1
        fi
        ls -l "$BINARY_PATH" >> "$LOG_FILE" 2>&1

        # Clean up prepared files
        rm -rf "$BBX_NEW_DIR" || printf "${YELLOW}Warning: Failed to remove $BBX_NEW_DIR${NC}\n" >> "$LOG_FILE"
        rm -f "$PREPARED_FILE" || printf "${YELLOW}Warning: Failed to remove $PREPARED_FILE${NC}\n" >> "$LOG_FILE"

        printf "${GREEN}Update to $repo_tag complete.${NC}\n" >> "$LOG_FILE"
        printf "${GREEN}Update to $repo_tag complete.${NC}\n"
        printf "If BrowserBox is running, it stays on the old version until you run: ${BOLD}bbx restart${NC}\n"
        return 0
      else
        printf "${YELLOW}Prepared version ($new_tag) does not match latest ($repo_tag). Cleaning up and retrying...${NC}\n" >> "$LOG_FILE"
        rm -rf "$BBX_NEW_DIR" || printf "${YELLOW}Warning: Failed to clean up $BBX_NEW_DIR${NC}\n" >> "$LOG_FILE"
        rm -f "$PREPARED_FILE" "$PREPARING_FILE" || printf "${YELLOW}Warning: Failed to clean up lock files${NC}\n" >> "$LOG_FILE"
      fi
    else
      # Prepared binary missing or not executable, clean up
      printf "${YELLOW}Prepared binary missing or not executable. Cleaning up...${NC}\n" >> "$LOG_FILE"
      rm -rf "$BBX_NEW_DIR" || printf "${YELLOW}Warning: Failed to clean up $BBX_NEW_DIR${NC}\n" >> "$LOG_FILE"
      rm -f "$PREPARED_FILE" "$PREPARING_FILE" || printf "${YELLOW}Warning: Failed to clean up lock files${NC}\n" >> "$LOG_FILE"
    fi
  fi
  return 1
}

update() {
  if [[ -n "$BBX_NO_UPDATE" ]]; then
    return 0
  fi

  load_config
  local arg="${1:-}"
  local repo_tag=""

  if [[ -z "$arg" ]]; then
    printf "${YELLOW}Updating BrowserBox to latest stable...${NC}\n"
    repo_tag="$(get_latest_release "$PUBLIC_REPO")"
  elif [[ "$arg" == "--latest-rc" ]]; then
    printf "${YELLOW}Updating BrowserBox to latest release candidate...${NC}\n"
    repo_tag="$(get_latest_release "$PUBLIC_REPO")"
  else
    local tag="$(normalize_tag "$arg")"
    if [[ -z "$tag" ]]; then
      printf "${RED}Invalid version: '%s'${NC}\n" "$arg"
      return 1
    fi
    repo_tag="$tag"
    printf "${YELLOW}Updating BrowserBox to %s...${NC}\n" "$repo_tag"
  fi

  if [[ "$repo_tag" == unknown* ]] || [[ -z "$repo_tag" ]]; then
    printf "${RED}Could not determine version to update to.${NC}\n"
    return 1
  fi

  # A plain `bbx update` on the latest release has nothing to do. Naming the
  # version still reinstalls it, which is how a damaged install is repaired.
  if [[ -z "$arg" ]]; then
    local current_version
    current_version="$(get_canonical_bbx_version)"
    if [[ "v${current_version#v}" == "$repo_tag" ]]; then
      printf "${GREEN}Already on the latest version (${repo_tag}).${NC}\n"
      return 0
    fi
  fi

  local platform
  platform=$(detect_platform)

  # Download
  local download_output
  download_output=$(download_binary "$platform" "$repo_tag")
  local exit_status=$?

  local temp_exe
  temp_exe=$(echo "$download_output" | tail -n1 | tr -d '[:space:]')

  if [[ $exit_status -ne 0 ]] || [[ -z "$temp_exe" ]] || [[ ! -f "$temp_exe" ]]; then
      printf "${RED}Download failed.${NC}\n"
      if [[ -n "$BBX_DEBUG" ]]; then echo "Debug: $download_output" >&2; fi
      return 1
  fi

  # Download manifest and signature
  # Manifests go to data dirs only — never the binary location
  local temp_manifest_dir
  temp_manifest_dir="$(mktemp -d)"
  
  # Download to temp first
  printf "${YELLOW}Downloading release manifest...${NC}\n"
  if ! download_release_manifest "$repo_tag" "$temp_manifest_dir"; then
    printf "${RED}Failed to download release manifest.${NC}\n"
    rm -rf "$temp_manifest_dir"
    return 1
  fi

  local artifact_key
  case "$platform" in
    macos) artifact_key="darwin-arm64" ;;
    linux) artifact_key="linux-$(linux_release_arch)" ;;
    *) printf "${RED}Unsupported update platform: %s${NC}\n" "$platform"; rm -rf "$temp_manifest_dir"; rm -f "$temp_exe"; return 1 ;;
  esac
  if ! verify_release_bundle "${temp_manifest_dir}/release.manifest.json" "${temp_manifest_dir}/release.manifest.json.sig" "$temp_exe" "$artifact_key"; then
    # Mirror artifact failed verification -- retry once from GitHub before
    # giving up, so a bad cache entry cannot block updates.
    if asset_retry_on_github; then
      printf "${YELLOW}Mirror artifact failed verification; retrying from GitHub...${NC}\n" >&2
      rm -rf "$temp_manifest_dir"
      rm -f "$temp_exe"
      temp_manifest_dir="$(mktemp -d)"
      temp_exe=$(download_binary "$platform" "$repo_tag")
      temp_exe=$(echo "$temp_exe" | tail -n1 | tr -d '[:space:]')
    fi
    if [[ -z "$temp_exe" ]] || [[ ! -f "$temp_exe" ]] \
       || ! download_release_manifest "$repo_tag" "$temp_manifest_dir" \
       || ! verify_release_bundle "${temp_manifest_dir}/release.manifest.json" "${temp_manifest_dir}/release.manifest.json.sig" "$temp_exe" "$artifact_key"; then
      printf "${RED}Downloaded update failed integrity verification; refusing to install.${NC}\n"
      rm -rf "$temp_manifest_dir"
      rm -f "$temp_exe"
      return 1
    fi
  fi

  printf "${YELLOW}Installing verified release through bbxdo...${NC}\n"
  local install_exit=0
  install_verified_release "$temp_exe" "$temp_manifest_dir" "$artifact_key" || install_exit=$?
  rm -rf "$temp_manifest_dir"

  rm -f "$temp_exe"

  if [ $install_exit -eq 0 ]; then
    printf "${GREEN}BrowserBox updated to ${repo_tag}${NC}\n"
    printf "If BrowserBox is running, it stays on the old version until you run: ${BOLD}bbx restart${NC}\n"
    return 0
  else
    printf "${RED}Post-update installation failed${NC}\n"
    return 1
  fi
}

update_background() {
  if [[ -n "$BBX_NO_UPDATE" ]]; then
    return 0
  fi

  load_config
  local requested_tag="${1:-}"
  local repo_tag
  if [[ -n "$requested_tag" ]]; then
    repo_tag="$requested_tag"
  else
    # default channel = stable
    repo_tag="$(get_latest_repo_version stable)"
  fi
  printf "${YELLOW}Checking update lock...${NC}\n" >> "$LOG_FILE"
  # Check lock files
  if is_lock_file_recent "$PREPARING_FILE"; then
    printf "${YELLOW}Another update is being prepared. Skipping...${NC}\n"
    return 0
  fi

  # Phase one only. Installing from here would run phase two inside the fork
  # started by check_and_prepare_update, concurrent with the command the user
  # actually typed. Phase two belongs at the top of the next invocation, in the
  # foreground, ahead of the dispatcher — the one exception being an explicit
  # `bbx update`, which downloads and installs in one go by design.
  if _bbx_prepared_matches "$repo_tag"; then
    printf "${GREEN}Update to %s is already prepared; it installs on the next run.${NC}\n" "$repo_tag" >> "$LOG_FILE"
    return 0
  fi

  # Start a fresh log for a new download/prepare cycle (keep update.log as "last update process").
  mkdir -p "$BB_CONFIG_DIR" 2>/dev/null || true
  : > "$LOG_FILE"

  printf "${YELLOW}Requesting update lock...${NC}\n" >> "$LOG_FILE"
  # Preparation is caller-owned. Only the foreground, verified install crosses
  # the typed root boundary.
  mkdir -p "$BBX_HOME" || { printf "${RED}Failed to create update directory $BBX_HOME.${NC}\n" >> "$LOG_FILE"; exit 1; }
  # Lines: 1=timestamp, 2=prepared_binary_path, 3=git_tag (exact, incl. -rc if present)
  printf "%s\n%s\n%s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$BBX_NEW_DIR/browserbox" "$repo_tag" > "$PREPARING_FILE" || { printf "${RED}Failed to create $PREPARING_FILE${NC}\n" >> "$LOG_FILE"; rm -f "$PREPARING_FILE"; exit 1; }

  printf "${YELLOW}Starting background update to $repo_tag...${NC}\n" >> "$LOG_FILE"
  # Clean up any existing BBX_NEW_DIR
  rm -rf "$BBX_NEW_DIR" || { printf "${RED}Failed to clean $BBX_NEW_DIR${NC}\n" >> "$LOG_FILE"; rm -f "$PREPARING_FILE"; exit 1; }
  mkdir -p "$BBX_NEW_DIR" || { printf "${RED}Failed to create $BBX_NEW_DIR${NC}\n" >> "$LOG_FILE"; rm -f "$PREPARING_FILE"; exit 1; }
  
  # Determine platform and download URL for binary
  local platform
  platform=$(detect_platform)
  local asset_name
  case "$platform" in
    macos) asset_name="browserbox-macos-arm64" ;;
    linux) asset_name="browserbox-linux-$(linux_release_arch)" ;;
    *) 
      printf "${RED}Unsupported platform: $platform${NC}\n" >> "$LOG_FILE"
      rm -f "$PREPARING_FILE"
      return 1
      ;;
  esac
  
  local temp_binary="$BBX_NEW_DIR/browserbox"

  printf "${YELLOW}Downloading ${asset_name} for ${repo_tag}...${NC}\n" >> "$LOG_FILE"

  # Mirror first, GitHub as fallback. curl runs directly (no sudo)
  # to avoid background sudo prompts.
  fetch_release_asset "$repo_tag" "$asset_name" "$temp_binary" --progress-bar >> "$LOG_FILE" 2>&1 || {
    printf "${YELLOW}Skipping update due to timeout or failure reaching both the release mirror and GitHub${NC}\n" >> "$LOG_FILE"
    rm -f "$PREPARING_FILE"
    rm -f "$temp_binary" 2>/dev/null
    rm -rf "$BBX_NEW_DIR" 2>/dev/null
    return 1
  }
  printf "${YELLOW}Downloaded from ${BBX_LAST_ASSET_SOURCE}.${NC}\n" >> "$LOG_FILE"
  
  # Verify binary was downloaded and is not empty
  if [[ ! -s "$temp_binary" ]]; then
    printf "${RED}Downloaded binary is empty${NC}\n" >> "$LOG_FILE"
    rm -f "$PREPARING_FILE"
    rm -f "$temp_binary"
    rm -rf "$BBX_NEW_DIR"
    return 1
  fi

  # Make binary executable
  chmod +x "$temp_binary" || { 
    printf "${RED}Failed to make binary executable${NC}\n" >> "$LOG_FILE"
    rm -f "$PREPARING_FILE"
    rm -f "$temp_binary"
    rm -rf "$BBX_NEW_DIR"
    return 1
  }

  # Download manifest and signature for integrity verification
  local temp_manifest="$BBX_NEW_DIR/release.manifest.json"
  local temp_manifest_sig="$BBX_NEW_DIR/release.manifest.json.sig"

  printf "${YELLOW}Downloading release manifest...${NC}\n" >> "$LOG_FILE"
  if ! download_release_manifest "$repo_tag" "$BBX_NEW_DIR" >> "$LOG_FILE" 2>&1; then
    printf "${YELLOW}Warning: Failed to download release manifest${NC}\n" >> "$LOG_FILE"
    rm -f "$PREPARING_FILE"
    rm -f "$temp_binary" 2>/dev/null
    rm -rf "$BBX_NEW_DIR" 2>/dev/null
    return 1
  fi

  local artifact_key
  case "$platform" in
    macos) artifact_key="darwin-arm64" ;;
    linux) artifact_key="linux-$(linux_release_arch)" ;;
  esac
  if ! verify_release_bundle "$temp_manifest" "$temp_manifest_sig" "$temp_binary" "$artifact_key" >> "$LOG_FILE" 2>&1; then
    printf "${RED}Downloaded update failed integrity verification; refusing to prepare it.${NC}\n" >> "$LOG_FILE"
    rm -f "$PREPARING_FILE"
    rm -rf "$BBX_NEW_DIR"
    return 1
  fi

  # Mark as prepared (record the exact git tag)
  printf "${YELLOW}Marking update as prepared...${NC}\n" >> "$LOG_FILE"
  printf "%s\n%s\n%s\n" "$(date -u +%Y-%m-%dT%H:%M:%SZ)" "$temp_binary" "$repo_tag" > "$PREPARED_FILE" || { printf "${RED}Failed to create $PREPARED_FILE${NC}\n" >> "$LOG_FILE"; rm -f "$PREPARING_FILE"; exit 1; }

  # Remove preparing lock file
  printf "${YELLOW}Completing preparation step (removing update lock)...${NC}\n" >> "$LOG_FILE"
  rm -f "$PREPARING_FILE" || printf "${YELLOW}Warning: Failed to remove $PREPARING_FILE${NC}\n" >> "$LOG_FILE"

  printf "${GREEN}Background update prepared in $BBX_NEW_DIR${NC}\n" >> "$LOG_FILE"
}

license() {
    printf "${BLUE}BrowserBox License Information:${NC}\n"
    draw_box "Terms: https://dosaygo.com/terms.txt"
    draw_box "License: $REPO_URL/blob/${branch}/LICENSE.md"
    draw_box "Privacy: https://dosaygo.com/privacy.txt"
    draw_box "Get a License: https://dosaygo.com/license"
    printf "Run 'bbx certify' to enter your product key.\n"
}

# JSON-escape one scalar for the hand-built status envelope. bbx fleet has
# _fleet_json_escape for the same job, but it lives inside the fleet section
# and is only defined once the fleet dispatcher has been entered.
_status_json_escape() {
  local s="${1:-}"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/\\r}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

_status_json_string() {
  if [[ -z "${2:-}" ]]; then printf '"%s":null' "$1"; return; fi
  printf '"%s":"%s"' "$1" "$(_status_json_escape "$2")"
}

# Read generated scalar assignments as data, never execute an inactive profile.
_bbx_profile_value() {
  local file="$1" key="$2" line value=""
  [[ -f "$file" ]] || return 0
  while IFS= read -r line || [[ -n "$line" ]]; do
    line="${line%$'\r'}"
    case "$line" in
      "export $key="*|"$key="*) value="${line#*=}" ;;
      *) continue ;;
    esac
    case "$value" in
      \"*\") value="${value:1:${#value}-2}" ;;
      \'*\') value="${value:1:${#value}-2}" ;;
    esac
  done < "$file"
  printf '%s' "$value"
}

# Launch-only choices live beside the existing owner comment, not in a GUI file
# or in the exported environment of browser services.
_bbx_remember_launch() {
  local tag="$1" key="$2" value="$3" live="${BB_CONFIG_DIR}/test.env" tmp
  [[ -f "$live" ]] || return 0
  (
    umask 077
    tmp="$(mktemp "${live}.launch.XXXXXX")" || return 1
    local filtered=0
    grep -v "^# bbx-launch-${key}=" "$live" > "$tmp" || filtered=$?
    if (( filtered > 1 )); then rm -f -- "$tmp"; return "$filtered"; fi
    printf '# bbx-launch-%s=%s\n' "$key" "$value" >> "$tmp"
    mv -- "$tmp" "$live" || { rm -f -- "$tmp"; return 1; }
    _bbx_own_config "$tag"
  )
}

_bbx_connection_values_json() {
  local tag="$1" file="$2" key envkey value override sep=""
  printf '{'
  for key in hostname port background network-id anonymize no-anonymize onion no-onion; do
    case "$key" in
      hostname) envkey=DOMAIN ;;
      port) envkey=APP_PORT ;;
      *) envkey="# bbx-launch-$key" ;;
    esac
    value="$(_bbx_profile_value "$file" "$envkey")"
    if [[ "$key" == hostname || "$key" == port ]]; then
      override="$(_bbx_profile_value "${BB_CONFIG_DIR}/user.env" "$envkey")"
      [[ -n "$override" ]] && value="$override"
    fi
    [[ -n "$value" ]] || continue
    printf '%s%s' "$sep" "$(_status_json_string "$key" "$value")"
    sep=,
  done
  printf '}'
}

_bbx_connections_json() {
  local owner tag command file sep="" active=start
  owner="$(_bbx_config_owner)"
  case "$owner" in cf|zt|tor|ng|win9x) active="${owner}-start" ;; esac
  printf '{%s,"profiles":[' "$(_status_json_string active "$active")"
  for tag in setup cf zt tor ng win9x; do
    command="${tag}-start"; [[ "$tag" == setup ]] && command=start
    file="$(_bbx_config_profile "$tag")"
    [[ "$tag" == "$owner" ]] && file="${BB_CONFIG_DIR}/test.env"
    printf '%s{%s,"values":' "$sep" "$(_status_json_string name "$command")"
    _bbx_connection_values_json "$tag" "$file"
    printf '}'
    sep=,
  done
  printf ']}'
}

_bbx_audio_report() {
  case "${1:-}" in
    ready) printf "${GREEN}Audio: Capture source available (startup check)${NC}\n" ;;
    degraded)
      printf "${YELLOW}Warning: audio unavailable — %s${NC}\n" "${2:-sound server unavailable}"
      printf 'Check as the BrowserBox user: pactl info\n'
      printf 'Audio logs: browserbox pm2 logs bb-audio --lines 50\n'
      ;;
    disabled) printf "${YELLOW}Audio: Disabled (%s)${NC}\n" "${2:-configuration}" ;;
  esac
}

_bbx_audio_startup_warning() {
  local file="${BB_CONFIG_DIR}/audio.state"
  if [[ "$(_bbx_profile_value "$file" state)" == degraded ]]; then
    _bbx_audio_report degraded "$(_bbx_profile_value "$file" detail)" >&2
  fi
}

_bbx_cert_parse_epoch() {
  local raw="${1:-}"
  [[ -n "$raw" ]] || return 1
  LC_ALL=C date -u -d "$raw" +%s 2>/dev/null ||
    LC_ALL=C date -u -j -f '%b %e %T %Y %Z' "$raw" +%s 2>/dev/null
}

_bbx_cert_format_date() {
  local ep="${1:-}"
  [[ "$ep" =~ ^[0-9]+$ ]] || return 1
  LC_ALL=C date -u -d "@$ep" +%Y-%m-%d 2>/dev/null ||
    LC_ALL=C date -u -r "$ep" +%Y-%m-%d 2>/dev/null
}

_bbx_cert_file_epoch() {
  local path="$1" raw=""
  [[ -f "$path" && -r "$path" ]] || return 1
  raw="$(openssl x509 -in "$path" -noout -enddate 2>/dev/null | sed 's/^notAfter=//')" || return 1
  _bbx_cert_parse_epoch "$raw"
}

_bbx_cert_served_epoch() {
  local host="$1" port="$2" pem="" raw=""
  local -a s_args=(s_client -connect "127.0.0.1:${port}")
  if [[ -n "$host" ]] && ! is_ip_literal "$host"; then
    s_args+=(-servername "$host")
  fi
  if command -v timeout >/dev/null 2>&1; then
    pem="$(timeout -s KILL 1 openssl "${s_args[@]}" </dev/null 2>/dev/null || true)"
  elif command -v gtimeout >/dev/null 2>&1; then
    pem="$(gtimeout -s KILL 1 openssl "${s_args[@]}" </dev/null 2>/dev/null || true)"
  elif command -v perl >/dev/null 2>&1; then
    pem="$(perl -e 'alarm shift; exec @ARGV' 1 openssl "${s_args[@]}" </dev/null 2>/dev/null || true)"
  else
    return 1
  fi
  [[ "$pem" == *"-----BEGIN CERTIFICATE-----"* ]] || return 1
  raw="$(printf '%s\n' "$pem" | openssl x509 -noout -enddate 2>/dev/null | sed 's/^notAfter=//')" || return 1
  _bbx_cert_parse_epoch "$raw"
}

# Compare the certificate served on the local port with disk / renewal store.
# Never fails status; skips HTTP-only, external TLS, and onion setups.
_bbx_cert_status() {
  local is_running="$1" scheme="$2"
  [[ "$is_running" == true ]] || return 0
  [[ "$scheme" == https && "${BBX_HTTP_ONLY:-}" != "true" ]] || return 0
  [[ "${BBX_EXTERNAL_TLS:-}" != "true" ]] || return 0
  if [[ "$(_bbx_profile_value "${BB_CONFIG_DIR}/test.env" '# bbx-launch-onion')" == "true" ]] ||
     [[ "${BBX_HOSTNAME:-}" == *.onion ]] ||
     [[ "${SSLCERTS_DIR:-}" == */tor-sslcerts ]] ||
     [[ "$(_bbx_profile_value "${BB_CONFIG_DIR}/test.env" SSLCERTS_DIR)" == */tor-sslcerts ]]; then
    return 0
  fi
  [[ -n "${PORT:-}" && "$PORT" =~ ^[0-9]+$ ]] || return 0
  command -v openssl >/dev/null 2>&1 || return 0

  local served_epoch="" disk_epoch=0 ep="" now_epoch=""
  local store_user_dir="" digest="" store_entry=""
  served_epoch="$(_bbx_cert_served_epoch "${BBX_HOSTNAME:-}" "$PORT" 2>/dev/null)" || return 0
  [[ "$served_epoch" =~ ^[0-9]+$ ]] || return 0
  cert_served_expires="$(_bbx_cert_format_date "$served_epoch" 2>/dev/null)" || return 0

  if [[ -n "${SSLCERTS_DIR:-}" ]]; then
    ep="$(_bbx_cert_file_epoch "${SSLCERTS_DIR}/fullchain.pem" 2>/dev/null)" || ep=""
    if [[ "$ep" =~ ^[0-9]+$ ]] && (( ep > disk_epoch )); then
      disk_epoch="$ep"
    fi
  fi

  if [[ "${BBX_TLS_MODE:-}" != "provided" && -n "${BBX_HOSTNAME:-}" ]]; then
    store_user_dir="${BBX_TLS_STORE_ROOT:-/var/lib/browserbox/tls}/users/$(id -u)"
    if [[ -d "$store_user_dir" && ! -L "$store_user_dir" ]]; then
      digest="$(printf '%s' "$BBX_HOSTNAME" | openssl dgst -sha256 2>/dev/null | awk '{print $NF}')" || digest=""
      if [[ "$digest" =~ ^[0-9a-f]{64}$ ]]; then
        store_entry="${store_user_dir}/${digest}"
        if [[ -d "$store_entry" && ! -L "$store_entry" &&
              -f "$store_entry/fullchain.pem" && ! -L "$store_entry/fullchain.pem" &&
              -f "$store_entry/privkey.pem" && ! -L "$store_entry/privkey.pem" ]]; then
          ep="$(_bbx_cert_file_epoch "$store_entry/fullchain.pem" 2>/dev/null)" || ep=""
          if [[ "$ep" =~ ^[0-9]+$ ]] && (( ep > disk_epoch )); then
            disk_epoch="$ep"
          fi
        fi
      fi
    fi
  fi

  if (( disk_epoch > 0 )); then
    cert_disk_expires="$(_bbx_cert_format_date "$disk_epoch" 2>/dev/null || true)"
  fi

  now_epoch="$(date -u +%s 2>/dev/null)" || return 0
  [[ "$now_epoch" =~ ^[0-9]+$ ]] || return 0
  if (( disk_epoch > served_epoch && disk_epoch > now_epoch )); then
    cert_state="renewal_ready"
    cert_notice="A renewed certificate is ready; run bbx restart to load it."
  elif (( served_epoch <= now_epoch + 1209600 )); then
    cert_state="expiring"
    if (( served_epoch <= now_epoch )); then
      cert_notice="The served certificate expired on ${cert_served_expires}."
    else
      cert_notice="The served certificate ends on ${cert_served_expires}."
    fi
  else
    cert_state="ok"
    cert_notice=""
  fi
  return 0
}

status() {
    # Observation must never save a stale snapshot over a concurrent setup.
    trap - EXIT
    if _bbx_for_active; then
      _for_status "$@"
      return $?
    fi

    # Machine-readable mode, matching the envelope bbx fleet already uses:
    # {"ok":true,...} on stdout and nothing else, so a caller can pipe it
    # straight into jq. --out writes the same document to a file instead,
    # which is what a GUI or a supervisor wants when it cannot capture stdout.
    local json_mode=0 out_file=""
    local -a rest=()
    while (( $# )); do
      case "$1" in
        --json) json_mode=1; shift ;;
        --out)
          [[ -n "${2:-}" ]] || { printf '%b\n' "${RED}Error: --out requires a path.${NC}" >&2; exit 1; }
          out_file="$2"; json_mode=1; shift 2 ;;
        --out=*) out_file="${1#--out=}"; json_mode=1; shift ;;
        *) rest+=("$1"); shift ;;
      esac
    done
    set -- ${rest[@]+"${rest[@]}"}

    load_config
    local status_scheme="https"
    if [[ "${BBX_HTTP_ONLY:-}" == "true" || "$(_bbx_config_owner)" == win9x ]]; then
      status_scheme="http"
    fi

    # One probe, one answer, shared by both output modes so the human line and
    # the JSON can never disagree about whether BrowserBox is up.
    local running=false detection="none"
    local -a status_curl_args=(--noproxy '*' -s --max-time 2)
    # Tor's local listener serves an onion certificate, which cannot match
    # localhost. As in wait_for_local_ready, this is a local liveness probe;
    # certificate verification still applies to every non-loopback endpoint.
    if [[ "$status_scheme" == https && "$(_bbx_config_owner)" == tor &&
          "$(_bbx_profile_value "${BB_CONFIG_DIR}/test.env" '# bbx-launch-onion')" == true ]]; then
      case "$BBX_HOSTNAME" in
        localhost|127.0.0.1|'[::1]') status_curl_args+=(-k) ;;
      esac
    fi
    if [ -n "$PORT" ] && curl "${status_curl_args[@]}" "${status_scheme}://$BBX_HOSTNAME:$PORT" >/dev/null 2>&1; then
        running=true; detection="endpoint"
    elif pgrep -u "$(whoami)" browserbox >/dev/null 2>&1; then
        running=true; detection="process"
    fi

    local audio_state="" audio_detail=""
    local audio_state_file="${BB_CONFIG_DIR}/audio.state"
    if [[ -f "$audio_state_file" ]]; then
      audio_state="$(sed -n 's/^state=//p' "$audio_state_file" | tail -n1)"
      audio_detail="$(sed -n 's/^detail=//p' "$audio_state_file" | tail -n1)"
    fi

    local cert_state="" cert_served_expires="" cert_disk_expires="" cert_notice=""
    _bbx_cert_status "$running" "$status_scheme" || true

    if (( json_mode )); then
      local port_json="${PORT:-0}"
      [[ "$port_json" =~ ^[0-9]+$ ]] || port_json=0
      local doc
      doc="{\"ok\":true,\"running\":${running},$(_status_json_string detection "$detection"),"
      doc+="$(_status_json_string hostname "${BBX_HOSTNAME:-}"),$(_status_json_string scheme "$status_scheme"),"
      doc+="\"main_port\":${port_json},$(_status_json_string version "${VERSION:-}"),"
      doc+="\"audio\":{$(_status_json_string state "$audio_state"),$(_status_json_string detail "$audio_detail")},"
      doc+="\"certificate\":{$(_status_json_string state "$cert_state"),$(_status_json_string served_expires "$cert_served_expires"),$(_status_json_string disk_expires "$cert_disk_expires"),$(_status_json_string notice "$cert_notice")},"
      doc+="\"connections\":$(_bbx_connections_json)}"
      if [[ -n "$out_file" ]]; then
        # Write through a temp file in the same directory so a reader never
        # observes a half-written document.
        local tmp
        tmp="$(mktemp "${out_file}.XXXXXX")" || { printf '%b\n' "${RED}Error: cannot write ${out_file}${NC}" >&2; exit 1; }
        printf '%s\n' "$doc" > "$tmp" && mv -f "$tmp" "$out_file" || {
          rm -f "$tmp"; printf '%b\n' "${RED}Error: cannot write ${out_file}${NC}" >&2; exit 1; }
      else
        printf '%s\n' "$doc"
      fi
      return 0
    fi

    printf "${YELLOW}Checking BrowserBox status...${NC}\n"
    if [[ "$running" == true && "$detection" == "endpoint" ]]; then
        draw_box "Status: Running (port $PORT)"
    elif [[ "$running" == true ]]; then
        pgrep -u "$(whoami)" browserbox
        draw_box "Status: Running (current user)"
    else
        draw_box "Status: Not Running"
    fi
    _bbx_audio_report "$audio_state" "$audio_detail"
    if [[ -n "$cert_notice" ]]; then
      printf '%s\n' "$cert_notice"
    fi
}

_bbx_license_request() {
    local request_path="$1" request_method="$2" request_body="${3:-null}"
    local request_json="" command_rc=1 restore_xtrace=0

    if ! command -v browserbox >/dev/null 2>&1; then
        printf '%b\n' "${RED}BrowserBox binary is required for licensing requests.${NC}" >&2
        return 127
    fi

    case "$-" in
      *x*) restore_xtrace=1; set +x ;;
    esac
    request_json="$(printf '%s' "$request_body" | LICENSE_KEY="$LICENSE_KEY" jq -c \
        --arg path "$request_path" --arg method "$request_method" \
        '{path:$path, method:$method, body:., licenseKey:env.LICENSE_KEY}')" || {
        (( restore_xtrace )) && set -x
        return 1
    }
    printf '%s' "$request_json" | browserbox license-request
    command_rc=${PIPESTATUS[1]}
    (( restore_xtrace )) && set -x
    return "$command_rc"
}

vacancy() {
    load_config

    if [[ -z "${LICENSE_KEY:-}" ]]; then
        printf '%b\n' "${RED}No LICENSE_KEY found for this shell/session.${NC}"
        printf '%b\n' "${YELLOW}Set LICENSE_KEY in env or run 'bbx certify' once to persist it in ${CONFIG_FILE}.${NC}"
        exit 1
    fi

    if ! command -v jq >/dev/null 2>&1; then
        printf '%b\n' "${RED}jq is required for bbx vacancy.${NC}"
        exit 1
    fi

    local api_server="${BBX_LICENSE_SERVER_URL:-https://master.dosaygo.com}"
    local response=""
    local request_rc=0
    local reservation_code=""
    local reserved_seat_id=""
    local ticket_id=""
    local ticket_slot=""
    local detail_level=""
    local seats_total=""
    local reserved_active=""
    local leased_active=""
    local free_now=""
    local vacant_seat=""
    local occupied_now=""
    local source_mode=""

    if [[ -f "$CERT_META_FILE" ]]; then
        # shellcheck disable=SC1090
        source "$CERT_META_FILE"
        reservation_code="${BBX_RESERVATION_CODE:-}"
        reserved_seat_id="${BBX_RESERVED_SEAT_ID:-}"
        ticket_id="${BBX_TICKET_ID:-}"
        ticket_slot="${BBX_TICKET_SLOT:-}"
    fi

    if response="$(_bbx_license_request '/v1/occupancy' GET)"; then
        if printf '%s' "$response" | jq -e '
            .occupancy.totals | [.seatsTotal, .reservedActive, .leasedActive, .freeNow]
            | all(.[]; type == "number" and . >= 0 and . <= 2147483647 and . == floor)
          ' >/dev/null 2>&1; then
            source_mode="occupancy-summary"
            detail_level=$(printf '%s' "$response" | jq -r '.detailLevel // "summary"')
            seats_total=$(printf '%s' "$response" | jq -r '.occupancy.totals.seatsTotal')
            reserved_active=$(printf '%s' "$response" | jq -r '.occupancy.totals.reservedActive')
            leased_active=$(printf '%s' "$response" | jq -r '.occupancy.totals.leasedActive')
            free_now=$(printf '%s' "$response" | jq -r '.occupancy.totals.freeNow')
            occupied_now=$((reserved_active + leased_active))

            printf 'License seats: %s available of %s total (%s leased, %s reserved).\n' \
                "$free_now" "$seats_total" "$leased_active" "$reserved_active" >&2
            if (( free_now == 0 )); then
                printf '%s\n' 'No seat is currently available. Stop an unneeded session with bbx stop on its host and user account, or ask its administrator to release it normally.' >&2
            fi
            printf '%s\n' 'Availability is a snapshot, not a seat reservation.' >&2

            jq -n \
                --arg apiServer "$api_server" \
                --arg sourceMode "$source_mode" \
                --arg detailLevel "$detail_level" \
                --argjson seatsTotal "$seats_total" \
                --argjson reservedActive "$reserved_active" \
                --argjson leasedActive "$leased_active" \
                --argjson occupiedNow "$occupied_now" \
                --argjson freeNow "$free_now" \
                --arg reservationCode "$reservation_code" \
                --arg reservedSeatId "$reserved_seat_id" \
                --arg ticketId "$ticket_id" \
                --arg ticketSlot "$ticket_slot" \
                --argjson raw "$response" \
                '{
                    api_server: $apiServer,
                    source: $sourceMode,
                    detail_level: $detailLevel,
                    totals: {
                        seats_total: $seatsTotal,
                        occupied_now: $occupiedNow,
                        vacant_now: $freeNow,
                        leased_active: $leasedActive,
                        reserved_active: $reservedActive
                    },
                    local_reservation: {
                        reservation_code: (if ($reservationCode | length) > 0 then $reservationCode else null end),
                        reserved_seat_id: (if ($reservedSeatId | length) > 0 then $reservedSeatId else null end),
                        ticket_id: (if ($ticketId | length) > 0 then $ticketId else null end),
                        ticket_slot: (if ($ticketSlot | length) > 0 then $ticketSlot else null end)
                    },
                    raw_snapshot: $raw
                }'
            return 0
        fi
    fi

    printf '%s\n' 'Occupancy totals are unavailable. Checking the vacancy snapshot instead.' >&2
    response="$(_bbx_license_request '/v1/vacant-seat?reserve=0' GET)" || request_rc=$?

    if [[ "$request_rc" -ne 0 ]]; then
        printf '%s\n' 'Seat availability could not be confirmed. Review the licensing request error and check connectivity or contact the license administrator; this does not establish that all seats are in use.' >&2
        exit "$request_rc"
    fi

    if ! printf '%s' "$response" | jq -e '
        type == "object" and has("vacantSeat") and
        (.vacantSeat == null or (.vacantSeat | type == "string" and length > 0 and length <= 100))
      ' >/dev/null 2>&1; then
        printf '%s\n' 'The license server returned an incomplete vacancy snapshot. Seat availability is unknown.' >&2
        exit 1
    fi

    source_mode="vacancy-snapshot-fallback"
    vacant_seat=$(printf '%s' "$response" | jq -r '.vacantSeat // empty')
    if [[ -n "$vacant_seat" ]]; then
        printf '%s\n' 'A seat is available in this snapshot; total capacity and current holders are unknown.' >&2
    else
        printf '%s\n' 'This snapshot reports no vacant seat; total capacity and current holders are unknown.' >&2
    fi

    jq -n \
        --arg apiServer "$api_server" \
        --arg sourceMode "$source_mode" \
        --arg vacantSeat "$vacant_seat" \
        --arg reservationCode "$reservation_code" \
        --arg reservedSeatId "$reserved_seat_id" \
        --arg ticketId "$ticket_id" \
        --arg ticketSlot "$ticket_slot" \
        --argjson raw "$response" \
        '{
            api_server: $apiServer,
            source: $sourceMode,
            vacant_seat: (if ($vacantSeat | length) > 0 then $vacantSeat else null end),
            has_vacancy: ($vacantSeat | length > 0),
            local_reservation: {
                reservation_code: (if ($reservationCode | length) > 0 then $reservationCode else null end),
                reserved_seat_id: (if ($reservedSeatId | length) > 0 then $reservedSeatId else null end),
                ticket_id: (if ($ticketId | length) > 0 then $ticketId else null end),
                ticket_slot: (if ($ticketSlot | length) > 0 then $ticketSlot else null end)
            },
            raw_snapshot: $raw
        }'
}

# stop-user subcommand
stop_user() {
    load_config
    local user="$1"
    local delay_seconds="${2:-0}"
    if [ -z "$user" ]; then
        printf "${RED}Usage: bbx stop-user <username> [delay_seconds]${NC}\n"
        exit 1
    fi
    if ! id "$user" >/dev/null 2>&1; then
        printf "${RED}User $user does not exist.${NC}\n"
        exit 1
    fi

    # Ensure 'at' is installed
    if ! command -v at >/dev/null 2>&1; then
        printf "${YELLOW}Installing 'at' command...${NC}\n"
        if [ -f /etc/debian_version ]; then
            $SUDO apt-get update && $SUDO apt-get install -y at
        elif [ -f /etc/redhat-release ]; then
            $SUDO yum install -y at || $SUDO dnf install -y at
        else
            printf "${RED}Unsupported OS. Please install 'at' manually.${NC}\n"
            exit 1
        fi
        $SUDO systemctl start atd.service 2>/dev/null || true
    fi

    printf "${YELLOW}Stopping BrowserBox for $user in $delay_seconds seconds...${NC}\n"
    local is_temp_user=false
    if [[ "$user" =~ ^bbusert ]]; then
        is_temp_user=true
        printf "${YELLOW}Detected temporary user $user - will remove home directory and user after stopping.${NC}\n"
    fi

    local current_time=$(date +%s)
    local should_schedule=true
    local home_dir=$(get_home_dir "$user")
    local expiry_file="$home_dir/.config/dosaygo/bbpro/expiry_time"

    # Check for existing expiry time
    if $SUDO test -f "$expiry_file"; then
        local existing_expiry_time=$($SUDO cat "$expiry_file")
        if [[ $existing_expiry_time -lt $current_time ]]; then
            should_schedule=false
            printf "${YELLOW}Existing expiry time ($existing_expiry_time) is in the past. Stopping immediately.${NC}\n"
        fi
    fi

    if $should_schedule && [ "$delay_seconds" -gt 0 ]; then
        local delay_minutes=$((delay_seconds / 60))
        # Cancel existing 'at' jobs for this user
        existing_jobs=$(atq | awk '{print $1}')
        for job in $existing_jobs; do
            if at -c "$job" | grep -q "stop_bbpro.*$user"; then
                atrm "$job"
            fi
        done
        # Schedule stop_bbpro
        echo "$SUDO -u \"$user\" stop_bbpro" | at now + "${delay_minutes}" minutes 2>/dev/null
        # Update expiry time
        local new_expiry_timestamp=$((current_time + delay_seconds))
        $SUDO -u "$user" bash -c "mkdir -p \"${home_dir}/.config/dosaygo/bbpro\"; echo \"$new_expiry_timestamp\" > \"$expiry_file\""
        printf "${GREEN}Scheduled stop for $user at $new_expiry_timestamp${NC}\n"
    else
        # Immediate stop
        $SUDO -u "$user" bash -c "PATH=/usr/local/bin:\$PATH stop_bbpro" 2>/dev/null || { printf "${RED}Failed to stop BrowserBox for $user${NC}\n"; exit 1; }
        printf "${GREEN}BrowserBox stopped for $user${NC}\n"
    fi

    # If temporary user, nuke it after stopping
    if $is_temp_user; then
        printf "${YELLOW}Removing temporary user $user and home directory...${NC}\n"
        $SUDO pkill -u "$user" 2>/dev/null # Kill any remaining processes
        $SUDO userdel -r "$user" 2>/dev/null || { printf "${RED}Failed to delete $user${NC}\n"; exit 1; }
        printf "${GREEN}Temporary user $user removed${NC}\n"
    fi
}

# Helper: Get user's home directory
get_home_dir() {
  local user="$1"
  if [ "$(uname -s)" = "Darwin" ]; then
      echo "/Users/$user"
  else
    getent passwd "$1" | cut -d: -f6 2>/dev/null || echo "/home/$1";
  fi
}

create_user() {
    local user="$1"
    if [ "$(uname -s)" = "Darwin" ]; then
        $SUDO sysadminctl -deleteUser "$user" -secure 2>/dev/null
        local pw=$(openssl rand -base64 12)
        $SUDO sysadminctl -addUser "$user" -fullName "BrowserBox user $user" -password "$pw" -home "/Users/$user" -shell /bin/bash
        $SUDO dseditgroup -o edit -a "$user" -t user staff
        $SUDO createhomedir -c -u "$user" >/dev/null
        $SUDO -u "$user" bash -c 'echo "export PATH=\$PATH:/usr/local/bin" >> ~/.bash_profile'
        $SUDO -u "$user" bash -c 'echo "export PATH=\$PATH:/usr/local/bin" >> ~/.bashrc'
        $SUDO -u "$user" security create-keychain -p "$pw" "${user}.keychain"
        $SUDO -u "$user" security default-keychain -s "${user}.keychain"
        $SUDO -u "$user" security login-keychain -s "${user}.keychain"
        $SUDO -u "$user" security set-keychain-settings "${user}.keychain"
        $SUDO -u "$user" security unlock-keychain -p "$pw" "${user}.keychain"
    else
        $SUDO groupdel -f "$user" 2>/dev/null
        if [ -f /etc/redhat-release ]; then
            $SUDO useradd -m -s /bin/bash -c "BrowserBox user" "$user"
        else
            $SUDO adduser --disabled-password --gecos "BrowserBox user" "$user" >/dev/null 2>&1
        fi
        # Add BrowserBox-specific groups (no sudoers)
        for group in browsers renice; do
            if ! getent group "$group" >/dev/null; then
                $SUDO groupadd "$group" 2>/dev/null
            fi
            $SUDO usermod -aG "$group" "$user" 2>/dev/null
        done
        # Enable lingering for systemd (Linux only)
        if command -v loginctl >/dev/null 2>&1; then
            $SUDO loginctl enable-linger "$user" 2>/dev/null
        fi
    fi
    id "$user" >/dev/null 2>&1 || { printf "${RED}Failed to create user $user${NC}\n"; exit 1; }
    printf "${GREEN}Created user: $user${NC}\n"
}

# ─── --for <user> principal-aware execution helpers ─────────────────
# These are used when BBX_FOR_USER is set to route steps through
# the correct principal: operator (system-level) or target user (runtime).

# Target user's home directory
_tu_home() {
  if [[ "$(uname -s)" == "Darwin" ]]; then
    printf '%s' "/Users/$BBX_FOR_USER"
  else
    getent passwd "$BBX_FOR_USER" 2>/dev/null | cut -d: -f6 || printf '%s' "/home/$BBX_FOR_USER"
  fi
}

# Target user's BrowserBox config directory
_tu_config_dir() {
  printf '%s' "$(_tu_home)/.config/dosaygo/bbpro"
}

# Ensure target user's config directory exists with correct ownership
_tu_ensure_config_dir() {
  local tu_dir="$(_tu_config_dir)"
  if [[ ! -d "$tu_dir" ]]; then
    sudo -n mkdir -p "$tu_dir"
    sudo -n chown -R "$BBX_FOR_USER":"$(id -gn "$BBX_FOR_USER")" "$(_tu_home)/.config"
  fi
}

# Run a command as the target user with environment propagation.
# Usage: _tu_run <command> [args...]
_tu_run() {
  local _env_prefix=""
  # BBX_DELEGATE_PATH_PREFIX allows non-standard install locations to
  # take precedence in the delegated environment (default unchanged).
  printf -v _env_prefix 'export PATH=%s:"$PATH"' "${BBX_DELEGATE_PATH_PREFIX:-/usr/local/bin:/usr/bin:/bin}"
  printf -v _env_prefix '%s; export BBX_NO_UPDATE=true' "$_env_prefix"
  [[ -n "${LICENSE_KEY:-}" ]] && printf -v _env_prefix '%s; export LICENSE_KEY=%q' "$_env_prefix" "$LICENSE_KEY"
  [[ -n "${BBX_MINIMAL_MODE:-}" ]] && printf -v _env_prefix '%s; export BBX_MINIMAL_MODE=%q' "$_env_prefix" "$BBX_MINIMAL_MODE"
  [[ -n "${BBX_DISABLE_DOCS:-}" ]] && printf -v _env_prefix '%s; export BBX_DISABLE_DOCS=%q' "$_env_prefix" "$BBX_DISABLE_DOCS"
  [[ -n "${BBX_DOC_SERVICE:-}" ]] && printf -v _env_prefix '%s; export BBX_DOC_SERVICE=%q' "$_env_prefix" "$BBX_DOC_SERVICE"
  [[ -n "${BBX_SERVICES:-}" ]] && printf -v _env_prefix '%s; export BBX_SERVICES=%q' "$_env_prefix" "$BBX_SERVICES"
  [[ -n "${BBX_NONINTERACTIVE:-}" ]] && printf -v _env_prefix '%s; export BBX_NONINTERACTIVE=%q' "$_env_prefix" "$BBX_NONINTERACTIVE"
  [[ -n "${BBX_DEBUG:-}" ]] && printf -v _env_prefix '%s; export BBX_DEBUG=%q' "$_env_prefix" "$BBX_DEBUG"
  [[ -n "${EMAIL:-}" ]] && printf -v _env_prefix '%s; export EMAIL=%q' "$_env_prefix" "$EMAIL"
  [[ -n "${BBX_CALLER_DOMAIN:-}" ]] && printf -v _env_prefix '%s; export DOMAIN=%q; export BBX_CALLER_DOMAIN=%q' "$_env_prefix" "$BBX_CALLER_DOMAIN" "$BBX_CALLER_DOMAIN"
  [[ -n "${BBX_HOSTNAME:-}" ]] && printf -v _env_prefix '%s; export BBX_HOSTNAME=%q' "$_env_prefix" "$BBX_HOSTNAME"
  [[ -n "${HOST_PER_SERVICE:-}" ]] && printf -v _env_prefix '%s; export HOST_PER_SERVICE=%q' "$_env_prefix" "$HOST_PER_SERVICE"
  [[ -n "${BBX_HTTP_ONLY:-}" ]] && printf -v _env_prefix '%s; export BBX_HTTP_ONLY=%q' "$_env_prefix" "$BBX_HTTP_ONLY"
  [[ -n "${BBX_DONT_KILL_CHROME_ON_STOP:-}" ]] && printf -v _env_prefix '%s; export BBX_DONT_KILL_CHROME_ON_STOP=%q' "$_env_prefix" "$BBX_DONT_KILL_CHROME_ON_STOP"
  [[ -n "${BBX_CLEAN_SLATE:-}" ]] && printf -v _env_prefix '%s; export BBX_CLEAN_SLATE=%q' "$_env_prefix" "$BBX_CLEAN_SLATE"
  [[ -n "${BBX_USER_DATA_DIR:-}" ]] && printf -v _env_prefix '%s; export BBX_USER_DATA_DIR=%q' "$_env_prefix" "$BBX_USER_DATA_DIR"
  [[ -n "${BBX_ADOPT_CDP_PORT:-}" ]] && printf -v _env_prefix '%s; export BBX_ADOPT_CDP_PORT=%q' "$_env_prefix" "$BBX_ADOPT_CDP_PORT"
  # Fleet-wide BrowserBox defaults (populated only by bbx fleet from
  # its validated defaults.env; empty for ordinary --for usage).
  if [[ -n "${BBX_FLEET_EXTRA_ENV+x}" ]]; then
    local _fleet_kv
    for _fleet_kv in "${BBX_FLEET_EXTRA_ENV[@]}"; do
      [[ "${_fleet_kv%%=*}" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]] || continue
      printf -v _env_prefix '%s; export %s=%q' "$_env_prefix" "${_fleet_kv%%=*}" "${_fleet_kv#*=}"
    done
  fi
  # Only propagate SSLCERTS_DIR if explicitly set via BBX_SSLCERTS_DIR.
  # The operator's test.env sets SSLCERTS_DIR to *their* cert path — passing
  # that to the target user would corrupt the operator's cert dir on chown.
  [[ -n "${BBX_SSLCERTS_DIR:-}" ]] && printf -v _env_prefix '%s; export SSLCERTS_DIR=%q' "$_env_prefix" "$BBX_SSLCERTS_DIR"

  local _cmd_str=""
  local _arg
  for _arg in "$@"; do
    printf -v _arg '%q' "$_arg"
    _cmd_str="${_cmd_str} ${_arg}"
  done

  sudo -n -u "$BBX_FOR_USER" bash -c "${_env_prefix};${_cmd_str}"
}

# Decode one generated shell scalar without executing it. The delegated
# runtime owns these files, so their bytes are data from the operator's point
# of view. Keep this deliberately smaller than a shell parser: BrowserBox's
# writers emit bare, single-quoted, double-quoted or printf-%q scalars.
_bbx_decode_env_scalar() {
  local raw="$1" out_name="$2" value="" body="" ch="" next="" i=0
  (( ${#raw} <= 8192 )) || return 1

  case "$raw" in
    \$\'*) return 1 ;; # ANSI-C quoting is not emitted for supported values.
    \"*)
      [[ ${#raw} -ge 2 && "${raw: -1}" == '"' ]] || return 1
      body="${raw:1:${#raw}-2}"
      while (( i < ${#body} )); do
        ch="${body:i:1}"
        if [[ "$ch" == "\\" ]]; then
          i=$((i + 1)); (( i < ${#body} )) || return 1
          next="${body:i:1}"
          if [[ "$next" == '"' || "$next" == "\\" || "$next" == '$' || "$next" == '`' ]]; then
            value+="$next"
          else
            return 1
          fi
        elif [[ "$ch" == '"' ]]; then
          return 1
        else
          value+="$ch"
        fi
        i=$((i + 1))
      done
      ;;
    \'*)
      [[ ${#raw} -ge 2 && "${raw: -1}" == "'" ]] || return 1
      body="${raw:1:${#raw}-2}"
      [[ "$body" != *"'"* ]] || return 1
      value="$body"
      ;;
    *)
      body="$raw"
      while (( i < ${#body} )); do
        ch="${body:i:1}"
        if [[ "$ch" == "\\" ]]; then
          i=$((i + 1)); (( i < ${#body} )) || return 1
          value+="${body:i:1}"
        else
          case "$ch" in
            [[:space:]]|';'|'|'|'&'|'<'|'>'|'('|')'|'{'|'}'|'['|']'|'*'|'?'|'!'|'$'|'`'|'"'|"'") return 1 ;;
            *) value+="$ch" ;;
          esac
        fi
        i=$((i + 1))
      done
      ;;
  esac
  printf -v "$out_name" '%s' "$value"
}

_bbx_delegated_hostname_value() {
  local value="$1"
  (( ${#value} > 0 && ${#value} <= 253 )) || return 1
  [[ "$value" =~ ^[A-Za-z0-9._:-]+$ ]]
}

# Return 0 for a consumed assignment, 2 for a well-formed but intentionally
# ignored assignment, and 1 for an allowlisted key with an invalid value.
_bbx_validate_delegated_assignment() {
  local kind="$1" key="$2" value="$3" port=""
  case "$kind:$key" in
    config:EMAIL)
      [[ -z "$value" || "$value" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]] ;;
    config:LICENSE_KEY)
      [[ -z "$value" || "$value" =~ ^[A-Z0-9]{4}(-[A-Z0-9]{4}){7}$ ]] ;;
    config:BBX_HOSTNAME|runtime:DOMAIN|hosts:DOMAIN)
      _bbx_delegated_hostname_value "$value" ;;
    runtime:APP_PORT|runtime:BBX_ADOPT_CDP_PORT)
      [[ "$value" =~ ^[0-9]{1,5}$ ]] && (( 10#$value >= 1 && 10#$value <= 65535 )) ;;
    runtime:LOGIN_TOKEN)
      (( ${#value} > 0 && ${#value} <= 4096 )) ;;
    runtime:HOST_PER_SERVICE|runtime:BBX_HTTP_ONLY|runtime:BBX_CLEAN_SLATE|runtime:BBX_DONT_KILL_CHROME_ON_STOP)
      [[ -z "$value" || "$value" == true || "$value" == false ]] ;;
    runtime:BBX_USER_DATA_DIR)
      [[ -z "$value" || "$value" == /* ]] ;;
    hosts:ADDR_*)
      port="${key#ADDR_}"
      [[ "$port" =~ ^[0-9]{1,5}$ ]] && (( 10#$port >= 1 && 10#$port <= 65535 )) &&
        _bbx_delegated_hostname_value "$value" ;;
    *) return 2 ;;
  esac
}

# Read a target-owned assignment file through sudo, validate the complete
# bounded snapshot, and only then commit allowlisted values to this shell.
# No target-controlled byte is evaluated or sourced by the operator.
_tu_load_assignment_file() {
  local file="$1" kind="$2" tmp="" bytes="" line="" rest="" key="" raw="" decoded="" rc=0
  local -a keys=() values=()

  if sudo -n test -L "$file" 2>/dev/null; then
    printf "${RED}Error: refusing symlinked delegated config %s.${NC}\n" "$file" >&2
    return 1
  fi
  sudo -n test -e "$file" 2>/dev/null || return 0
  sudo -n test -f "$file" 2>/dev/null || {
    printf "${RED}Error: delegated config is not a regular file: %s.${NC}\n" "$file" >&2
    return 1
  }

  tmp="$(mktemp "${TMPDIR:-/tmp}/bbx-target-config.XXXXXX")" || return 1
  chmod 600 "$tmp"
  if ! sudo -n cat -- "$file" > "$tmp" 2>/dev/null; then
    rm -f -- "$tmp"
    printf "${RED}Error: cannot read delegated config %s.${NC}\n" "$file" >&2
    return 1
  fi
  bytes="$(wc -c < "$tmp" | tr -d '[:space:]')"
  if [[ ! "$bytes" =~ ^[0-9]+$ ]] || (( bytes > 65536 )); then
    rm -f -- "$tmp"
    printf "${RED}Error: delegated config exceeds the 64 KiB limit: %s.${NC}\n" "$file" >&2
    return 1
  fi

  while IFS= read -r line || [[ -n "$line" ]]; do
    line="${line%$'\r'}"
    case "$line" in ''|'#'*) continue ;; esac
    case "$line" in
      'export '*) rest="${line#export }" ;;
      *) rest="$line" ;;
    esac
    if [[ "$rest" != *=* ]]; then rc=1; break; fi
    key="${rest%%=*}"; raw="${rest#*=}"
    if [[ ! "$key" =~ ^[A-Z_][A-Z0-9_]*$ ]]; then rc=1; break; fi
    if ! _bbx_decode_env_scalar "$raw" decoded; then rc=1; break; fi
    _bbx_validate_delegated_assignment "$kind" "$key" "$decoded"
    case $? in
      0) keys+=("$key"); values+=("$decoded") ;;
      2) ;; # Known file may carry runtime-only values the operator never needs.
      *) rc=1; break ;;
    esac
  done < "$tmp"
  rm -f -- "$tmp"

  if (( rc != 0 )); then
    printf "${RED}Error: malformed or unsafe delegated config %s.${NC}\n" "$file" >&2
    return 1
  fi
  local at
  for ((at = 0; at < ${#keys[@]}; at++)); do
    printf -v "${keys[at]}" '%s' "${values[at]}"
  done
}

# Load config from target user's config directory into the current shell.
_tu_load_config() {
  local _tcd="$(_tu_config_dir)"
  local _tcf="${_tcd}/config"
  local _tte="${_tcd}/test.env"

  # Preserve caller-provided identity and explicit DOMAIN override.
  local _env_lk="${LICENSE_KEY:-}"
  local _env_em="${EMAIL:-}"
  local _env_hn="${BBX_HOSTNAME:-}"
  local _env_domain="${BBX_CALLER_DOMAIN:-}"

  _tu_load_assignment_file "$_tcf" config || return $?
  if sudo -n test -e "$_tte" 2>/dev/null; then
    _tu_load_assignment_file "$_tte" runtime || return $?
    PORT="${APP_PORT:-$PORT}"
    TOKEN="${LOGIN_TOKEN:-$TOKEN}"

    # PRECEDENCE RULES:
    # 1. Explicit DOMAIN/BBX_CALLER_DOMAIN wins (handled after eval)
    # 2. Saved DOMAIN wins over ambient localhost
    if [[ -n "${DOMAIN:-}" ]] && [[ "$_env_hn" == "localhost" ]]; then
        BBX_HOSTNAME="$DOMAIN"
    elif [[ -z "${BBX_HOSTNAME:-}" && -n "${DOMAIN:-}" ]]; then
        BBX_HOSTNAME="$DOMAIN"
    fi
  fi

  # Restore caller-provided identity. Target runtime config owns host/domain;
  # DOMAIN is the explicit operator override path for cross-user runs.
  [[ -n "$_env_lk" ]] && LICENSE_KEY="$_env_lk"
  [[ -n "$_env_em" ]] && EMAIL="$_env_em"

  if [[ -n "$_env_domain" ]]; then
    DOMAIN="$_env_domain"
    BBX_HOSTNAME="$_env_domain"
  elif [[ -n "$_env_hn" ]]; then
    if [[ "$_env_hn" != "localhost" ]] || [[ -z "${BBX_HOSTNAME:-}" ]] || [[ "${BBX_HOSTNAME:-}" == "localhost" ]]; then
        BBX_HOSTNAME="$_env_hn"
    fi
  fi

  # Never trust persisted SSLCERTS_DIR from target user's test.env in --for path.
  # Use BBX_SSLCERTS_DIR if explicit, otherwise target user's ~/sslcerts.
  if [[ -n "${BBX_SSLCERTS_DIR:-}" ]]; then
    SSLCERTS_DIR="$BBX_SSLCERTS_DIR"
  else
    SSLCERTS_DIR="$(_tu_home)/sslcerts"
  fi
}

# ─── --for <user> delegated command implementations ─────────────────

# Delegated setup: system-level work as operator, user-level as target.
_for_setup() {
  load_config
  ensure_deps || return $?

  _tu_ensure_config_dir
  # Ensure installation_id for target user
  _tu_run bash -c 'dir="${HOME}/.config/dosaygo/bbpro"; mkdir -p "$dir"; if [ ! -f "$dir/installation_id" ]; then uuidgen > "$dir/installation_id" 2>/dev/null || openssl rand -hex 16 > "$dir/installation_id"; fi'

  local port="${PORT:-$(find_free_port_block)}"
  local hostname="${BBX_HOSTNAME:-$(get_system_hostname)}"
  local token=""
  local zeta_mode=""
  local backend_scheme=""
  local free_port=""
  local port_explicit=""

  while [ $# -gt 0 ]; do
    case "$1" in
      --port|-p)
        [[ -z "$2" ]] && { printf "${RED}Error: $1 requires an argument${NC}\n"; exit 1; }
        port="$2"; port_explicit="true"; shift 2 ;;
      --free-port) free_port="true"; shift ;;
      --hostname|-h)
        [[ -z "$2" ]] && { printf "${RED}Error: $1 requires an argument${NC}\n"; exit 1; }
        hostname="$2"; shift 2 ;;
      --token|-t)
        [[ -z "$2" ]] && { printf "${RED}Error: $1 requires an argument${NC}\n"; exit 1; }
        token="$2"; shift 2 ;;
      --zeta|-z) zeta_mode="true"; shift ;;
      --http-only|-o) backend_scheme="http"; shift ;;
      --backend)
        [[ "$2" != "http" && "$2" != "https" ]] && { printf "${RED}Error: --backend must be http or https${NC}\n"; exit 1; }
        backend_scheme="$2"; shift 2 ;;
      --flipbook-record|--flipbook-description) shift 2 ;; # skip flipbook for --for
      *) printf "${RED}Unknown option: $1${NC}\n"; exit 1 ;;
    esac
  done

  if [[ -n "$free_port" ]]; then
    [[ -n "$port_explicit" ]] && { printf "${RED}Error: use either --port or --free-port, not both${NC}\n"; exit 1; }
    port="$(find_free_port_block random)" || { printf "%s\n" "$port"; exit 1; }
    printf "${GREEN}Using free port block %s-%s (Chrome %s)${NC}\n" "$((port-2))" "$((port+2))" "$((port-3000))" >&2
  fi

  if ! [[ "$port" =~ ^[0-9]+$ ]] || [ "$port" -lt 1024 ] || [ "$port" -gt 65535 ]; then
    printf "${RED}Invalid port: $port. Must be between 1024 and 65535.${NC}\n"
    exit 1
  fi
  local unsafe_ports
  unsafe_ports="$(_port_block_unsafe "$port")"
  if [[ -n "$unsafe_ports" ]]; then
    printf "${RED}Port $port uses ports Chrome refuses to connect to (ERR_UNSAFE_PORT): ${unsafe_ports% }. Choose another port or use --free-port.${NC}\n"
    exit 1
  fi

  local normalized_hostname
  normalized_hostname="$(normalize_hostname_for_local_use "$hostname")"
  hostname="$normalized_hostname"

  local setup_port="$port"
  local setup_hostname="$hostname"
  local setup_token="${token:-$(openssl rand -hex 16)}"

  if [[ -n "$zeta_mode" ]] && [[ "$setup_hostname" == "localhost" ]]; then
    printf "${YELLOW}localhost is incompatible with zeta mode due to widespread conventions against *.localhost subdomains. Changing hostname to bbx.test${NC}\n"
    setup_hostname="bbx.test"
  fi

  printf "${YELLOW}[--for %s] Setting up BrowserBox on %s:%s...${NC}\n" "$BBX_FOR_USER" "$setup_hostname" "$setup_port"

  # System-level: hosts entry (operator context)
  if [[ -z "${BBX_CLOUD_RUN:-}" ]] && [[ "${BBX_FLY:-}" != "true" ]]; then
    if ! is_local_hostname "$setup_hostname"; then
      wait_for_hostname "$setup_hostname" || { printf "${RED}Hostname %s not resolving${NC}\n" "$setup_hostname"; exit 1; }
    else
      ensure_hosts_entry "$setup_hostname" || return $?
    fi
    # TLS certificate — generate into the *target user's* home so Node.js can
    # read them when running as the target user.  tls writes to $HOME/sslcerts
    # and mkcert may need sudo, so we pass HOME and run via sudo.
    if [[ "$backend_scheme" != "http" ]]; then
      local _tls_path=""
      _tls_path="$(_bbx_fixed_global_command tls)" || return 1
      if [[ -x "$_tls_path" ]]; then
        local _tls_env_extra=""
        [[ -n "${BBX_SSLCERTS_DIR:-}" ]] && _tls_env_extra="SSLCERTS_DIR=${BBX_SSLCERTS_DIR}"
        sudo -n HOME="$(_tu_home)" EMAIL="${EMAIL:-s@dosaygo.com}" BB_USER_EMAIL="${EMAIL:-s@dosaygo.com}" BBX_ACME_SH_BIN="${BBX_ACME_SH_BIN:-}" PATH="/usr/local/bin:${PATH}" ${_tls_env_extra} "$_tls_path" "$setup_hostname" \
          || { printf "${RED}Hostname %s certificate not acquired${NC}\n" "$setup_hostname"; exit 1; }
        # Fix ownership so the target user's Node.js can read the certs
        local _tu_ssl="${BBX_SSLCERTS_DIR:-$(_tu_home)/sslcerts}"
        if sudo -n test -d "$_tu_ssl" 2>/dev/null; then
          sudo -n chown -R "${BBX_FOR_USER}:" "$_tu_ssl"
        fi
      fi
    fi
  fi

  # License validation (operator context)
  if ! validate_license_key; then
    printf "${RED}License key invalid or missing. Run 'bbx activate' or visit dosaygo.com.${NC}\n"
  fi

  # Port testing (operator context)
  pkill ncat &>/dev/null
  for i in {-2..2}; do
    test_port_access $((setup_port+i)) || { printf "${RED}Port $((setup_port+i)) blocked.${NC}\n"; exit 1; }
  done
  test_port_access $((setup_port-3000)) || { printf "${RED}CDP port $((setup_port-3000)) blocked.${NC}\n"; exit 1; }

  BBX_HOSTNAME="$setup_hostname"

  # Target-user: run setup_bbpro
  local setup_args=("--port" "$setup_port" "--token" "$setup_token")
  [[ -n "$zeta_mode" ]] && setup_args+=("--zeta")
  [[ -n "$backend_scheme" ]] && setup_args+=("--backend" "$backend_scheme")

  printf "${CYAN}[--for %s] Running setup_bbpro as target user...${NC}\n" "$BBX_FOR_USER"
  _tu_run setup_bbpro "${setup_args[@]}" || { printf "${RED}[--for %s] setup_bbpro failed.${NC}\n" "$BBX_FOR_USER"; exit 1; }

  _tu_load_config || return $?

  printf "${GREEN}[--for %s] Setup complete.${NC}\n" "$BBX_FOR_USER"
  local tu_config_dir="$(_tu_config_dir)"
  draw_box "Login Link: $(sudo -n cat "${tu_config_dir}/login.link" 2>/dev/null || echo "https://${setup_hostname}:${setup_port}/login?token=${setup_token}")"
  if [[ -n "$zeta_mode" ]]; then
    printf "${PURPLE}[ZETA MODE]${NC}${BOLD} Your login link above WILL change. Await the run command for your correct login link.\n"
  fi
}

# Delegated run: certify + launch services as target user.
_for_run() {
  local tu_config_dir="$(_tu_config_dir)"

  # Load target user's config
  _tu_load_config || return $?

  # Verify setup has been run for target user
  if [[ -z "${PORT:-}" ]] || ! sudo -n test -f "${tu_config_dir}/test.env" 2>/dev/null; then
    printf "${YELLOW}[--for %s] BrowserBox not configured. Running setup first...${NC}\n" "$BBX_FOR_USER"
    _for_setup "$@" || return $?
    _tu_load_config || return $?
  fi

  local port="${PORT}"
  local hostname="${BBX_HOSTNAME:-localhost}"
  hostname="$(normalize_hostname_for_local_use "$hostname")"
  local zeta_mode="${HOST_PER_SERVICE:-}"
  local http_only="${BBX_HTTP_ONLY:-}"

  if [[ -z "${LICENSE_KEY:-}" ]]; then
    printf "${RED}No LICENSE_KEY found. Set it in env or run 'bbx certify'.${NC}\n"
    exit 1
  fi

  if ! is_local_hostname "$hostname"; then
    wait_for_hostname "$hostname" || { printf "${RED}Hostname %s not resolving${NC}\n" "$hostname"; exit 1; }
  else
    ensure_hosts_entry "$hostname" || return $?
  fi

  printf "${YELLOW}[--for %s] Starting BrowserBox on %s:%s...${NC}\n" "$BBX_FOR_USER" "$hostname" "$port"

  # Certify license as target user (background)
  printf "${YELLOW}[--for %s] Certifying license...${NC}\n" "$BBX_FOR_USER"
  local cert_log; cert_log="$(mktemp /tmp/bbx-for-cert-XXXXXX.log)"
  _tu_run bbcertify > "$cert_log" 2>&1 &
  local CERT_PID=$!

  # Start bbpro as target user
  printf "${YELLOW}[--for %s] Starting services...${NC}\n" "$BBX_FOR_USER"
  local bbpro_log; bbpro_log="$(mktemp /tmp/bbx-for-bbpro-XXXXXX.log)"
  if [[ -n "${BBX_DEBUG:-}" ]]; then
    _tu_run bbpro 2>&1 | tee "$bbpro_log"
    local bbpro_rc=${PIPESTATUS[0]}
  else
    _tu_run bbpro > "$bbpro_log" 2>&1
    local bbpro_rc=$?
  fi
  if [[ "$bbpro_rc" -ne 0 ]]; then
    printf "${RED}[--for %s] Failed to start (exit %d). Output:${NC}\n" "$BBX_FOR_USER" "$bbpro_rc"
    tail -20 "$bbpro_log"
    rm -f "$bbpro_log" "$cert_log"
    kill "$CERT_PID" 2>/dev/null
    exit 1
  fi
  [[ -n "${BBX_DEBUG:-}" ]] || grep '^\[perf\] ' "$bbpro_log" >&2 || true
  rm -f "$bbpro_log"

  # Wait for certification (bounded: 120s)
  local _cert_t0=$SECONDS
  while kill -0 "$CERT_PID" 2>/dev/null; do
    if (( SECONDS - _cert_t0 >= 120 )); then
      printf "${RED}[--for %s] License certification timed out.${NC}\n" "$BBX_FOR_USER"
      tail -20 "$cert_log"
      kill "$CERT_PID" 2>/dev/null; rm -f "$cert_log"
      exit 1
    fi
    sleep 1
  done
  if ! wait "$CERT_PID"; then
    printf "${RED}[--for %s] License check failed.${NC}\n" "$BBX_FOR_USER"
    tail -20 "$cert_log"
    rm -f "$cert_log"
    exit 1
  fi
  rm -f "$cert_log"
  printf "${GREEN}[--for %s] License certified.${NC}\n" "$BBX_FOR_USER"

  # Reload config and display login link
  _tu_load_config || return $?
  local login_link=""
  local login_scheme="https"
  [[ -n "$http_only" ]] && login_scheme="http"

  if [[ -n "$zeta_mode" ]] && sudo -n test -e "${tu_config_dir}/hosts.env" 2>/dev/null; then
    local addr_var_name="ADDR_${PORT}"
    unset "$addr_var_name"
    _tu_load_assignment_file "${tu_config_dir}/hosts.env" hosts || return $?
    local zeta_host="${!addr_var_name}"
    if [[ -z "$zeta_host" ]]; then
      printf "${RED}[--for %s] No validated host for port %s.${NC}\n" "$BBX_FOR_USER" "$PORT" >&2
      return 1
    fi
    login_link="${login_scheme}://${zeta_host}/login?token=${TOKEN}"
  else
    login_link="${login_scheme}://${hostname}:${port}/login?token=${TOKEN}"
  fi

  # Save login link to target user's config
  printf '%s' "$login_link" | sudo -n -u "$BBX_FOR_USER" tee "${tu_config_dir}/login.link" >/dev/null

  draw_box "Login Link: ${login_link}"
}

# Delegated ng-run: system nginx as operator, then delegated setup + run.
_for_ng_run() {
  banner
  load_config
  ensure_deps || return $?

  # Trigger setup if not fully configured for target user
  _tu_load_config || return $?
  if [[ -z "${HOST_PER_SERVICE:-}" ]] || [[ -z "${PORT:-}" ]] || [[ -z "${BBX_HOSTNAME:-}" ]] || ! sudo -n test -f "$(_tu_config_dir)/test.env" 2>/dev/null; then
    printf "${YELLOW}[--for %s] BrowserBox not fully set up. Running setup first...${NC}\n" "$BBX_FOR_USER"
    _for_setup -z "$@" || return $?
    _tu_load_config || return $?
  fi
  local _target_domain="${DOMAIN:-${BBX_HOSTNAME:-}}"

  # System-level: nginx setup (operator context — nginx is global)
  # setup_nginx reads target config via BBX_CONFIG_DIR and writes certs under
  # HOME. Keep HOME pointed at the target user for default cert locations, but
  # do not rely on sudo preserving HOME for config discovery.
  printf "${YELLOW}[--for %s] Starting Nginx setup (operator)...${NC}\n" "$BBX_FOR_USER"
  local _sn_path=""
  _sn_path="$(_bbx_fixed_global_command setup_nginx)" || return 1
  if [[ -x "$_sn_path" ]]; then
    local _sn_operator_user="${BBX_OPERATOR_USER:-$(id -un)}"
    local _tu_config_dir="$(_tu_config_dir)"
    local _sn_env=(
      "HOME=$(_tu_home)"
      "BBX_CONFIG_DIR=${_tu_config_dir}"
      "BBX_NGINX_OWNER=${BBX_FOR_USER}"
      "USER=$_sn_operator_user"
      "LOGNAME=$_sn_operator_user"
      "EMAIL=${EMAIL:-s@dosaygo.com}"
      "BBX_FOR_TARGET_DOMAIN=${_target_domain}"
      "BBX_HOSTNAME=${_target_domain}"
      "PATH=/usr/local/bin:${PATH}"
    )
    if [[ -n "${BBX_CALLER_DOMAIN:-}" ]]; then
      _sn_env+=("DOMAIN=${BBX_CALLER_DOMAIN}" "BBX_CALLER_DOMAIN=${BBX_CALLER_DOMAIN}")
    fi
    [[ -n "${BBX_SSLCERTS_DIR:-}" ]] && _sn_env+=("SSLCERTS_DIR=${BBX_SSLCERTS_DIR}")
    # Preserve operator identity for user-prefixed nginx config filenames and cleanup.
    if ! sudo -n "${_sn_env[@]}" "$_sn_path"; then
      printf "${RED}[--for %s] Nginx setup failed.${NC}\n" "$BBX_FOR_USER"
      exit 1
    fi
    printf "${GREEN}[--for %s] Nginx setup complete.${NC}\n" "$BBX_FOR_USER"
  else
    printf "${YELLOW}[--for %s] Warning: setup_nginx not found. Skipped.${NC}\n" "$BBX_FOR_USER"
  fi

  # Target-user: run
  _for_run "$@"
}

# Delegated stop: stop services as target user.
_for_stop() {
  printf "${YELLOW}[--for %s] Stopping BrowserBox...${NC}\n" "$BBX_FOR_USER"
  # Clear login link
  local tu_config_dir="$(_tu_config_dir)"
  sudo -n rm -f "${tu_config_dir}/login.link" 2>/dev/null

  _tu_run stop_bbpro 2>/dev/null || {
    printf "${RED}[--for %s] Failed to stop. Check if BrowserBox is running for this user.${NC}\n" "$BBX_FOR_USER"
    exit 1
  }
  printf "${GREEN}[--for %s] BrowserBox stopped.${NC}\n" "$BBX_FOR_USER"
}

# Delegated status: check target user's services.
_for_status() {
  local tu_config_dir="$(_tu_config_dir)"
  _tu_load_config || return $?
  printf "${CYAN}[--for %s] BrowserBox status:${NC}\n" "$BBX_FOR_USER"

  if _tu_run browserbox pm2 list 2>/dev/null; then
    printf "${GREEN}[--for %s] Services running.${NC}\n" "$BBX_FOR_USER"
  else
    printf "${YELLOW}[--for %s] No services detected.${NC}\n" "$BBX_FOR_USER"
  fi

  if sudo -n test -f "${tu_config_dir}/login.link" 2>/dev/null; then
    printf "Login: %s\n" "$(sudo -n cat "${tu_config_dir}/login.link" 2>/dev/null)"
  fi
}
# ─── end --for <user> helpers ───────────────────────────────────────

# ═══════════════════════════════════════════════════════════════════
# FLEET — machine-level pool of ephemeral clean-slate BrowserBox
# sessions (Linux only). A privileged operator initializes a fixed
# pool of reusable OS-user "seats"; an external application acquires
# and releases allocations. Reuses the --for delegated-user machinery
# (_tu_*/_for_*) for all per-seat BrowserBox lifecycle work.
#
# Override: AR-R4 — The 4000-Line File
# Reason: Fleet is logically distributed with standalone bbx.sh today and will
#         later migrate to a compiled Rust/Freelang binary.
# Risk: Further increases the oversized file's maintenance burden.
# Mitigation: Keep Fleet changes bounded, retain one release primitive, cover
#             lifecycle behavior with focused tests, and extract it during the
#             future compiled implementation.
# ═══════════════════════════════════════════════════════════════════

# Fleet state layout (operator-owned, mode 0700/0600):
#   ${BB_CONFIG_DIR}/fleet/
#     fleet.env        deployment configuration
#     defaults.env     fleet-wide BrowserBox env defaults
#     routing.env      routing/DNS/cert status metadata
#     lock             flock serialization point
#     seats/           one record per seat
#     allocations/     one record per active allocation
#     nginx/           generated nginx config + previous good copy
#     diagnostics/     doctor/reconcile reports

FLEET_JSON=0
FLEET_JSON_SCHEMA=1
_FLEET_STDOUT_FD=1
_FLEET_LOCK_FD=""
FLEET_DIR=""
FLEET_NGINX_SITE_NAME="bbx-fleet.conf"

# Fleet configuration (loaded from fleet.env; defaults per spec)
FLEET_SIZE=10
FLEET_USER_PREFIX="bbx-seat-"
FLEET_USER_WIDTH=4
FLEET_PORT_START=7000
FLEET_PORT_END=20000
FLEET_DOMAIN=""
FLEET_ROUTING_MODE="subdomain"
FLEET_SUBDOMAIN_MODE="port"
FLEET_BACKEND="https"
FLEET_SESSION_TIMEOUT=0
FLEET_CLEAN_SLATE=true

# Stale transitional allocations older than this (seconds) with no
# runtime are recovered by the monitor/reaper.
FLEET_STALE_RESERVE_SECS="${FLEET_STALE_RESERVE_SECS:-900}"

# Dead running allocations are confirmed across a bounded grace window
# before automatic release. Acquire invokes the shorter fallback only
# after its lightweight reservation path finds no capacity.
FLEET_REAP_GRACE_SECS="${FLEET_REAP_GRACE_SECS:-15}"
FLEET_REAP_INTERVAL_SECS="${FLEET_REAP_INTERVAL_SECS:-5}"
FLEET_ACQUIRE_REAP_GRACE_SECS="${FLEET_ACQUIRE_REAP_GRACE_SECS:-2}"
FLEET_MONITOR_MAX_BACKOFF_SECS="${FLEET_MONITOR_MAX_BACKOFF_SECS:-300}"
FLEET_MONITOR_FAILURE_DETAIL_LIMIT="${FLEET_MONITOR_FAILURE_DETAIL_LIMIT:-10}"

# ── Output helpers ──────────────────────────────────────────────────

_fleet_json_escape() {
  local s="$1"
  s="${s//\\/\\\\}"
  s="${s//\"/\\\"}"
  s="${s//$'\n'/\\n}"
  s="${s//$'\r'/\\r}"
  s="${s//$'\t'/\\t}"
  printf '%s' "$s"
}

_fj_string() {
  printf '"%s":"%s"' "$1" "$(_fleet_json_escape "$2")"
}

_fj_nullable_string() {
  if [[ -n "$2" ]]; then
    _fj_string "$1" "$2"
  else
    printf '"%s":null' "$1"
  fi
}

_fj_nullable_number() {
  if [[ "$2" =~ ^[0-9]+$ ]]; then
    printf '"%s":%s' "$1" "$2"
  else
    printf '"%s":null' "$1"
  fi
}

_fj_bool() {
  local value="$2"
  [[ "$value" == "true" || "$value" == "false" ]] || value=false
  printf '"%s":%s' "$1" "$value"
}

_fleet_json_response() {
  local ok="$1" body="${2:-}" schema=""
  if [[ "$FLEET_JSON_SCHEMA" == "2" ]]; then
    schema=',"schemaVersion":2'
  fi
  if [[ -n "$body" ]]; then
    _fleet_emit "{\"ok\":${ok}${schema},${body}}"
  else
    _fleet_emit "{\"ok\":${ok}${schema}}"
  fi
}

_fleet_json_ok() { _fleet_json_response true "$1"; }

# One canonical schema-v2 allocation serializer for acquire/list/status.
# Unknown record values are JSON null, never "?", "", or numeric zero.
_fleet_allocation_json_v2() {
  local rec="$1" health="${2:-}" diagnostics="${3:-}"
  local id state seat port host login_url created updated timeout
  id="$(_fleet_record_get "$rec" ALLOCATION_ID 2>/dev/null || true)"
  state="$(_fleet_record_get "$rec" STATE 2>/dev/null || true)"
  seat="$(_fleet_record_get "$rec" SEAT_NAME 2>/dev/null || true)"
  port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
  host="$(_fleet_record_get "$rec" PUBLIC_HOSTNAME 2>/dev/null || true)"
  login_url="$(_fleet_record_get "$rec" LOGIN_URL 2>/dev/null || true)"
  created="$(_fleet_record_get "$rec" CREATED_AT 2>/dev/null || true)"
  updated="$(_fleet_record_get "$rec" UPDATED_AT 2>/dev/null || true)"
  timeout="$(_fleet_record_get "$rec" TIMEOUT_SECONDS 2>/dev/null || true)"

  local body
  body="$(_fj_nullable_string id "$id"),$(_fj_nullable_string state "$state"),$(_fj_nullable_string health "$health"),$(_fj_nullable_string seat "$seat"),$(_fj_nullable_number main_port "$port"),$(_fj_nullable_string public_hostname "$host"),$(_fj_nullable_string login_url "$login_url"),$(_fj_nullable_string created_at "$created"),$(_fj_nullable_string updated_at "$updated"),$(_fj_nullable_number timeout_seconds "$timeout")"
  [[ -n "$diagnostics" ]] && body+=",\"diagnostics\":{${diagnostics}}"
  printf '{%s}' "$body"
}

# Emit final JSON (or text) to the real stdout even when stdout has
# been redirected to stderr for JSON purity.
_fleet_emit() {
  printf '%s\n' "$1" >&"$_FLEET_STDOUT_FD"
}

_fleet_info() { printf '%b\n' "${CYAN}[fleet]${NC} $1" >&2; }
_fleet_warn() { printf '%b\n' "${YELLOW}[fleet] $1${NC}" >&2; }

# _fleet_fail <code> <message> — emit stable error and exit nonzero.
_fleet_fail() {
  local code="$1" msg="$2"
  if (( FLEET_JSON )); then
    _fleet_json_response false "\"error\":{\"code\":\"$(_fleet_json_escape "$code")\",\"message\":\"$(_fleet_json_escape "$msg")\"}"
  else
    printf '%b\n' "${RED}Error: ${msg}${NC}" >&2
    printf '  (error code: %s)\n' "$code" >&2
  fi
  _fleet_unlock
  exit 1
}

# ── Platform / privilege gates ──────────────────────────────────────

_fleet_require_linux() {
  if [[ "$(uname -s)" != "Linux" ]]; then
    _fleet_fail fleet_unsupported_platform "bbx fleet is supported only on Linux."
  fi
}

_fleet_require_priv() {
  if ! command -v sudo >/dev/null 2>&1; then
    _fleet_fail fleet_privilege_required "bbx fleet requires sudo to be installed (used for per-seat delegation)."
  fi
  if [[ "$EUID" -ne 0 ]] && ! sudo -n true 2>/dev/null; then
    _fleet_fail fleet_privilege_required "bbx fleet requires root or a sudo-authorized operator."
  fi
}

_fleet_now() { date -u +'%Y-%m-%dT%H:%M:%SZ'; }
_fleet_epoch() { date +%s; }

# Convert a stored ISO-8601 UTC timestamp to epoch (0 on parse failure).
_fleet_ts_to_epoch() {
  local ts="$1"
  [[ "$ts" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z$ ]] || { echo 0; return; }
  date -u -d "${ts%Z}" +%s 2>/dev/null || echo 0
}

# ── Validation primitives ───────────────────────────────────────────
# Every value read from Fleet state or CLI input is validated before
# use. State records are never sourced or eval'd.

_fleet_valid_int() { [[ "$1" =~ ^[0-9]{1,10}$ ]]; }
_fleet_valid_port() { [[ "$1" =~ ^[0-9]{2,5}$ ]] && (( $1 >= 1024 && $1 <= 65535 )); }
_fleet_valid_username() { [[ "$1" =~ ^[a-z_][a-z0-9_-]{0,31}$ ]]; }
_fleet_valid_user_prefix() { [[ "$1" =~ ^[a-z_][a-z0-9_-]{0,24}$ ]]; }
_fleet_valid_label() { [[ "$1" =~ ^[a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?$ ]]; }
_fleet_valid_state() { case "$1" in reserved|starting|running|releasing|failed) return 0;; *) return 1;; esac; }
_fleet_valid_alloc_id() { [[ "$1" =~ ^bbxf-[a-f0-9]{32}$ ]]; }
_fleet_valid_bool() { [[ "$1" == "true" || "$1" == "false" ]]; }
_fleet_valid_envkey() { [[ "$1" =~ ^[A-Za-z_][A-Za-z0-9_]*$ ]]; }
_fleet_valid_ts() { [[ "$1" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}Z$ ]]; }
_fleet_valid_reap_seconds() { [[ "$1" =~ ^(0|[1-9][0-9]{0,4})$ ]] && (( $1 <= 86400 )); }
_fleet_valid_log_detail_limit() { [[ "$1" =~ ^(0|[1-9][0-9]{0,2})$ ]] && (( $1 <= 100 )); }

_fleet_valid_domain() {
  local d="$1"
  [[ -n "$d" ]] || return 1
  (( ${#d} <= 253 )) || return 1
  [[ "$d" != *"://"* && "$d" != */* && "$d" != *" "* ]] || return 1
  [[ "$d" =~ ^[A-Za-z0-9]([A-Za-z0-9-]*[A-Za-z0-9])?(\.[A-Za-z0-9]([A-Za-z0-9-]*[A-Za-z0-9])?)*$ ]]
}

_fleet_valid_hostname() { _fleet_valid_domain "$1"; }

_fleet_valid_url() {
  [[ "$1" =~ ^https?://[A-Za-z0-9._~:/?#=\&%-]+$ ]]
}

# Local-only domains route via /etc/hosts + local certs (no public DNS).
_fleet_is_local_domain() {
  case "$1" in
    localhost|*.localhost|*.local|*.lan|*.home|*.internal|*.test) return 0;;
    *) return 1;;
  esac
}

# ── State directory management ──────────────────────────────────────

_fleet_set_dir() {
  FLEET_DIR="${BB_CONFIG_DIR}/fleet"
}

# Reject symlinked state directories/records (symlink attack guard).
_fleet_assert_not_symlink() {
  local p="$1"
  if [[ -L "$p" ]]; then
    _fleet_fail fleet_state_inconsistent "Fleet state path is a symlink (refusing): $p"
  fi
}

_fleet_dirs_ready() {
  [[ -d "$FLEET_DIR" && -f "${FLEET_DIR}/fleet.env" ]]
}

_fleet_dirs_init() {
  local d
  for d in "$FLEET_DIR" "${FLEET_DIR}/seats" "${FLEET_DIR}/allocations" "${FLEET_DIR}/nginx" "${FLEET_DIR}/diagnostics" "${FLEET_DIR}/cert-inputs"; do
    _fleet_assert_not_symlink "$d"
    mkdir -p "$d"
    chmod 700 "$d"
  done
  if [[ ! -f "${FLEET_DIR}/lock" ]]; then
    : > "${FLEET_DIR}/lock"
  fi
  chmod 600 "${FLEET_DIR}/lock"
}

_fleet_require_init() {
  _fleet_set_dir
  if ! _fleet_dirs_ready; then
    _fleet_fail fleet_not_initialized "Fleet is not initialized. Run: bbx fleet init --size <n> [--domain <host>]"
  fi
  _fleet_assert_not_symlink "$FLEET_DIR"
  _fleet_assert_not_symlink "${FLEET_DIR}/seats"
  _fleet_assert_not_symlink "${FLEET_DIR}/allocations"
  _fleet_config_load
}

# A Fleet can have its topology and seat records present while a first init is
# still incomplete (for example, DNS or nginx failed after users were created).
# Keep that preparatory state repairable, but never allocate from it.
_fleet_routing_ready() {
  local routing_env="${FLEET_DIR}/routing.env"
  local dns_valid nginx_applied cert_file key_file need_tls=0
  [[ -f "$routing_env" && ! -L "$routing_env" ]] || return 1
  dns_valid="$(_fleet_record_get "$routing_env" DNS_VALID 2>/dev/null || true)"
  nginx_applied="$(_fleet_record_get "$routing_env" NGINX_APPLIED 2>/dev/null || true)"
  cert_file="$(_fleet_record_get "$routing_env" CERT_FILE 2>/dev/null || true)"
  key_file="$(_fleet_record_get "$routing_env" KEY_FILE 2>/dev/null || true)"

  if [[ "$FLEET_ROUTING_MODE" == "subdomain" || "$FLEET_BACKEND" == "https" ]]; then
    need_tls=1
  fi
  if (( need_tls )); then
    [[ -n "$cert_file" && -n "$key_file" ]] || return 1
    sudo -n test -r "$cert_file" 2>/dev/null || return 1
    sudo -n test -r "$key_file" 2>/dev/null || return 1
  fi
  if [[ "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
    [[ "$dns_valid" == "true" && "$nginx_applied" == "true" ]] || return 1
  fi
  return 0
}

_fleet_require_ready() {
  _fleet_require_init
  if ! _fleet_routing_ready; then
    _fleet_fail fleet_not_ready "Fleet initialization did not complete. Re-run 'bbx fleet init' with the original routing and certificate options, then run 'bbx fleet doctor'."
  fi
}

# ── Locking ─────────────────────────────────────────────────────────
# All seat/allocation ownership decisions happen under this exclusive
# lock. The lock is NEVER held across long-running lifecycle work
# (setup, certification, startup, shutdown, cert issuance).

_fleet_lock() {
  local timeout="${1:-30}"
  [[ -n "$_FLEET_LOCK_FD" ]] && return 0
  if ! command -v flock >/dev/null 2>&1; then
    _fleet_fail fleet_state_inconsistent "flock is required for bbx fleet but was not found."
  fi
  exec {_FLEET_LOCK_FD}>>"${FLEET_DIR}/lock" || _fleet_fail fleet_state_inconsistent "Cannot open Fleet lock file."
  if ! flock -w "$timeout" "$_FLEET_LOCK_FD"; then
    exec {_FLEET_LOCK_FD}>&-
    _FLEET_LOCK_FD=""
    _fleet_fail fleet_state_inconsistent "Timed out waiting for the Fleet lock (${timeout}s)."
  fi
}

_fleet_unlock() {
  [[ -n "$_FLEET_LOCK_FD" ]] || return 0
  flock -u "$_FLEET_LOCK_FD" 2>/dev/null || true
  # Do not redirect this bare exec: redirections on `exec` without a command
  # persist in the current shell. In particular, `2>/dev/null` here used to
  # discard every diagnostic emitted after the first Fleet unlock.
  exec {_FLEET_LOCK_FD}>&- || true
  _FLEET_LOCK_FD=""
}

# ── Record I/O ──────────────────────────────────────────────────────
# Records are plain KEY=VALUE lines. They are parsed with a constrained
# reader — never sourced, never eval'd — and every value is validated
# against a per-key pattern before use.

# _fleet_record_kv_valid <key> <value>
_fleet_record_kv_valid() {
  local key="$1" val="$2"
  case "$key" in
    SEAT_INDEX|MAIN_PORT|TIMEOUT_SECONDS|FLEET_SIZE|FLEET_USER_WIDTH|FLEET_PORT_START|FLEET_PORT_END|FLEET_SESSION_TIMEOUT)
      _fleet_valid_int "$val" ;;
    SEAT_NAME|LINUX_USER)
      _fleet_valid_username "$val" ;;
    FLEET_USER_PREFIX)
      _fleet_valid_user_prefix "$val" ;;
    PUBLIC_HOSTNAME|HOST_M2|HOST_M1|HOST_MAIN|HOST_P1|HOST_P2)
      _fleet_valid_hostname "$val" ;;
    FLEET_DOMAIN|DNS_CHECK_HOST)
      [[ -z "$val" ]] || _fleet_valid_domain "$val" ;;
    ROUTING_LABEL|LABEL_M2|LABEL_M1|LABEL_P1|LABEL_P2)
      _fleet_valid_label "$val" ;;
    STATE)
      _fleet_valid_state "$val" ;;
    ALLOCATION_ID)
      _fleet_valid_alloc_id "$val" ;;
    ELIGIBLE|FLEET_CLEAN_SLATE|DNS_VALID|DNS_PROXIED|CERT_VALID|NGINX_APPLIED)
      _fleet_valid_bool "$val" ;;
    CREATED_AT|UPDATED_AT|CHECKED_AT)
      _fleet_valid_ts "$val" ;;
    LOGIN_URL)
      [[ -z "$val" ]] || _fleet_valid_url "$val" ;;
    ROUTING_MODE|FLEET_ROUTING_MODE)
      [[ "$val" == "subdomain" || "$val" == "direct-port" ]] ;;
    FLEET_SUBDOMAIN_MODE)
      [[ "$val" == "port" || "$val" == "seat" || "$val" == "random" ]] ;;
    FLEET_BACKEND)
      [[ "$val" == "http" || "$val" == "https" ]] ;;
    RUNTIME_MARKER)
      [[ "$val" =~ ^[0-9]{1,12}$ ]] ;;
    CERT_FILE|KEY_FILE)
      [[ -z "$val" ]] || [[ "$val" =~ ^/[A-Za-z0-9._/-]+$ && "$val" != *".."* ]] ;;
    *)
      return 1 ;;
  esac
}

# _fleet_record_get <file> <key> — print validated value or fail.
_fleet_record_get() {
  local file="$1" key="$2" line val
  [[ -f "$file" && ! -L "$file" ]] || return 1
  line="$(grep -m1 -E "^${key}=" "$file" 2>/dev/null)" || return 1
  val="${line#*=}"
  _fleet_record_kv_valid "$key" "$val" || return 1
  printf '%s' "$val"
}

# _fleet_record_write <file> KEY=VALUE... — atomic replace, mode 0600.
# Every pair is validated before writing.
_fleet_record_write() {
  local file="$1"; shift
  local dir tmp kv key val
  _fleet_assert_not_symlink "$file"
  dir="$(dirname "$file")"
  tmp="$(mktemp "${dir}/.rec.XXXXXX")" || _fleet_fail fleet_state_inconsistent "Cannot create temp record in ${dir}."
  chmod 600 "$tmp"
  for kv in "$@"; do
    key="${kv%%=*}"
    val="${kv#*=}"
    if ! _fleet_record_kv_valid "$key" "$val"; then
      rm -f "$tmp"
      _fleet_fail fleet_state_inconsistent "Refusing to write invalid record field ${key}."
    fi
    printf '%s=%s\n' "$key" "$val" >> "$tmp"
  done
  mv -f "$tmp" "$file"
}

# _fleet_record_update <file> KEY=VALUE... — rewrite with given keys
# replaced, all other existing valid keys preserved.
_fleet_record_update() {
  local file="$1"; shift
  local -a out=()
  local -A newkeys=()
  local kv key line val
  for kv in "$@"; do
    newkeys["${kv%%=*}"]=1
    out+=("$kv")
  done
  if [[ -f "$file" && ! -L "$file" ]]; then
    while IFS= read -r line; do
      key="${line%%=*}"
      val="${line#*=}"
      [[ -n "$key" && "$line" == *"="* ]] || continue
      [[ -n "${newkeys[$key]:-}" ]] && continue
      _fleet_record_kv_valid "$key" "$val" || continue
      out+=("${key}=${val}")
    done < "$file"
  fi
  _fleet_record_write "$file" "${out[@]}"
}

# ── Fleet configuration ─────────────────────────────────────────────

_fleet_config_path() { printf '%s' "${FLEET_DIR}/fleet.env"; }

_fleet_config_load() {
  local f; f="$(_fleet_config_path)"
  [[ -f "$f" ]] || return 0
  local v
  v="$(_fleet_record_get "$f" FLEET_SIZE)" && FLEET_SIZE="$v"
  v="$(_fleet_record_get "$f" FLEET_USER_PREFIX)" && FLEET_USER_PREFIX="$v"
  v="$(_fleet_record_get "$f" FLEET_USER_WIDTH)" && FLEET_USER_WIDTH="$v"
  v="$(_fleet_record_get "$f" FLEET_PORT_START)" && FLEET_PORT_START="$v"
  v="$(_fleet_record_get "$f" FLEET_PORT_END)" && FLEET_PORT_END="$v"
  v="$(_fleet_record_get "$f" FLEET_DOMAIN)" && FLEET_DOMAIN="$v"
  v="$(_fleet_record_get "$f" FLEET_ROUTING_MODE)" && FLEET_ROUTING_MODE="$v"
  v="$(_fleet_record_get "$f" FLEET_SUBDOMAIN_MODE)" && FLEET_SUBDOMAIN_MODE="$v"
  v="$(_fleet_record_get "$f" FLEET_BACKEND)" && FLEET_BACKEND="$v"
  v="$(_fleet_record_get "$f" FLEET_SESSION_TIMEOUT)" && FLEET_SESSION_TIMEOUT="$v"
  v="$(_fleet_record_get "$f" FLEET_CLEAN_SLATE)" && FLEET_CLEAN_SLATE="$v"
  return 0
}

_fleet_config_validate() {
  _fleet_valid_int "$FLEET_SIZE" && (( FLEET_SIZE >= 1 )) \
    || _fleet_fail fleet_invalid_config "Fleet size must be a positive integer."
  _fleet_valid_user_prefix "$FLEET_USER_PREFIX" \
    || _fleet_fail fleet_invalid_config "Invalid Fleet user prefix '${FLEET_USER_PREFIX}'."
  _fleet_valid_int "$FLEET_USER_WIDTH" && (( FLEET_USER_WIDTH >= 1 && FLEET_USER_WIDTH <= 6 )) \
    || _fleet_fail fleet_invalid_config "Fleet user width must be 1-6."
  (( FLEET_SIZE <= 10 ** FLEET_USER_WIDTH )) \
    || _fleet_fail fleet_invalid_config "User width ${FLEET_USER_WIDTH} is insufficient for size ${FLEET_SIZE}."
  (( ${#FLEET_USER_PREFIX} + FLEET_USER_WIDTH <= 32 )) \
    || _fleet_fail fleet_invalid_config "Prefix plus width exceeds the 32-character Linux username limit."
  _fleet_valid_int "$FLEET_PORT_START" && _fleet_valid_int "$FLEET_PORT_END" \
    || _fleet_fail fleet_invalid_config "Fleet port bounds must be integers."
  (( FLEET_PORT_START >= 4024 )) \
    || _fleet_fail fleet_invalid_config "Fleet main ports must be at least 4024 (CDP port = main - 3000 must be >= 1024)."
  (( FLEET_PORT_END <= 65533 )) \
    || _fleet_fail fleet_invalid_config "Fleet port end must be at most 65533 (port set spans main+2)."
  (( FLEET_PORT_START <= FLEET_PORT_END )) \
    || _fleet_fail fleet_invalid_config "Fleet port start must not exceed port end."
  if [[ -n "$FLEET_DOMAIN" ]] && ! _fleet_valid_domain "$FLEET_DOMAIN"; then
    _fleet_fail fleet_invalid_config "Invalid Fleet domain '${FLEET_DOMAIN}' (hostname only; no scheme or path)."
  fi
  case "$FLEET_ROUTING_MODE" in subdomain|direct-port) ;; *)
    _fleet_fail fleet_invalid_config "Routing mode must be 'subdomain' or 'direct-port'." ;; esac
  case "$FLEET_SUBDOMAIN_MODE" in port|seat|random) ;; *)
    _fleet_fail fleet_invalid_config "Subdomain mode must be 'port', 'seat', or 'random'." ;; esac
  case "$FLEET_BACKEND" in http|https) ;; *)
    _fleet_fail fleet_invalid_config "Backend must be 'http' or 'https'." ;; esac
  _fleet_valid_int "$FLEET_SESSION_TIMEOUT" \
    || _fleet_fail fleet_invalid_config "Session timeout must be a nonnegative integer."
  _fleet_valid_bool "$FLEET_CLEAN_SLATE" \
    || _fleet_fail fleet_invalid_config "Clean slate must be 'true' or 'false'."
  if [[ "$FLEET_ROUTING_MODE" == "subdomain" && -z "$FLEET_DOMAIN" ]]; then
    _fleet_fail fleet_invalid_config "Subdomain routing requires --domain <hostname>, or choose --routing direct-port."
  fi
}

_fleet_config_write() {
  _fleet_record_write "$(_fleet_config_path)" \
    "FLEET_SIZE=${FLEET_SIZE}" \
    "FLEET_USER_PREFIX=${FLEET_USER_PREFIX}" \
    "FLEET_USER_WIDTH=${FLEET_USER_WIDTH}" \
    "FLEET_PORT_START=${FLEET_PORT_START}" \
    "FLEET_PORT_END=${FLEET_PORT_END}" \
    "FLEET_DOMAIN=${FLEET_DOMAIN}" \
    "FLEET_ROUTING_MODE=${FLEET_ROUTING_MODE}" \
    "FLEET_SUBDOMAIN_MODE=${FLEET_SUBDOMAIN_MODE}" \
    "FLEET_BACKEND=${FLEET_BACKEND}" \
    "FLEET_SESSION_TIMEOUT=${FLEET_SESSION_TIMEOUT}" \
    "FLEET_CLEAN_SLATE=${FLEET_CLEAN_SLATE}"
}
# ── Port helpers ────────────────────────────────────────────────────
# One BrowserBox allocation consumes the full set:
#   main-2 (audio), main-1 (docs), main, main+1 (devtools),
#   main+2 (reserved), main-3000 (CDP).

_fleet_port_set() {
  local p="$1"
  printf '%s %s %s %s %s %s' "$((p-2))" "$((p-1))" "$p" "$((p+1))" "$((p+2))" "$((p-3000))"
}

# Two main ports conflict if any member of their port sets overlaps.
_fleet_port_sets_conflict() {
  local a="$1" b="$2" x y
  for x in $(_fleet_port_set "$a"); do
    for y in $(_fleet_port_set "$b"); do
      [[ "$x" == "$y" ]] && return 0
    done
  done
  return 1
}

# True if something is listening on the port (loopback or any-addr).
_fleet_port_listening() {
  local p="$1"
  if (exec 3<>"/dev/tcp/127.0.0.1/$p") 2>/dev/null; then
    return 0
  fi
  if command -v ss >/dev/null 2>&1; then
    ss -H -ltn 2>/dev/null | awk '{print $4}' | grep -Eq "[:.]${p}\$" && return 0
  fi
  return 1
}

# True if every port in the set of <main> is free of listeners.
_fleet_port_set_free() {
  local main="$1" p
  for p in $(_fleet_port_set "$main"); do
    _fleet_port_listening "$p" && return 1
  done
  return 0
}

# ── Seat records ────────────────────────────────────────────────────

_fleet_seat_name() {
  local idx="$1"
  printf '%s%0*d' "$FLEET_USER_PREFIX" "$FLEET_USER_WIDTH" "$idx"
}

_fleet_seat_record_path() {
  local seat="$1"
  _fleet_valid_username "$seat" || _fleet_fail fleet_state_inconsistent "Invalid seat name."
  printf '%s' "${FLEET_DIR}/seats/${seat}.record"
}

# Print all seat names that have records, sorted.
_fleet_seat_list() {
  local f base
  for f in "${FLEET_DIR}/seats/"*.record; do
    [[ -e "$f" ]] || continue
    base="$(basename "$f" .record)"
    _fleet_valid_username "$base" || continue
    printf '%s\n' "$base"
  done | sort
}

# _fleet_assert_managed_user <user> — destructive/delegated operations
# may target only a user that exactly matches a configured seat record.
_fleet_assert_managed_user() {
  local user="$1" rec seat_user
  _fleet_valid_username "$user" || _fleet_fail fleet_state_inconsistent "Invalid target username."
  case "$user" in
    "${FLEET_USER_PREFIX}"*) ;;
    *) _fleet_fail fleet_state_inconsistent "User '${user}' is outside the configured Fleet seat prefix." ;;
  esac
  local suffix="${user#"$FLEET_USER_PREFIX"}"
  [[ "$suffix" =~ ^[0-9]+$ ]] && (( ${#suffix} == FLEET_USER_WIDTH )) \
    || _fleet_fail fleet_state_inconsistent "User '${user}' does not match the Fleet seat naming scheme."
  rec="$(_fleet_seat_record_path "$user")"
  [[ -f "$rec" ]] || _fleet_fail fleet_state_inconsistent "No seat record for user '${user}'."
  seat_user="$(_fleet_record_get "$rec" LINUX_USER)" \
    || _fleet_fail fleet_state_inconsistent "Seat record for '${user}' is corrupt."
  [[ "$seat_user" == "$user" ]] \
    || _fleet_fail fleet_state_inconsistent "Seat record user mismatch for '${user}'."
  id "$user" >/dev/null 2>&1 \
    || _fleet_fail fleet_state_inconsistent "Seat user '${user}' does not exist on this system."
  # The system-reported home (getent, not the record) must be an
  # absolute per-seat directory named after the seat user — cleanup can
  # never be redirected at another account's data or a system path.
  local home
  home="$(getent passwd "$user" | cut -d: -f6)"
  if [[ "$home" != /* || "$home" == "/" || "$home" == "/root" || "$(basename "$home")" != "$user" ]]; then
    _fleet_fail fleet_state_inconsistent "Seat user '${user}' has unexpected home '${home}'."
  fi
}

# ── Routing labels / hostnames ──────────────────────────────────────

_fleet_random_label() {
  local l=""
  while [[ ! "$l" =~ ^[a-z][a-z0-9]{9}$ ]]; do
    l="$(openssl rand -base64 48 | tr -dc 'a-z0-9' | cut -c1-10)"
  done
  printf '%s' "$l"
}

# Compute the five routing labels for a seat (order: m2 m1 main p1 p2).
# random mode generates fresh labels — only called at seat creation;
# labels are then stable in the seat record across allocations.
_fleet_seat_labels() {
  local seat="$1" main_port="$2"
  case "$FLEET_SUBDOMAIN_MODE" in
    port)
      printf '%s %s %s %s %s' "p$((main_port-2))" "p$((main_port-1))" "p${main_port}" "p$((main_port+1))" "p$((main_port+2))"
      ;;
    seat)
      printf '%s %s %s %s %s' "${seat}-a" "${seat}-b" "${seat}" "${seat}-c" "${seat}-d"
      ;;
    random)
      printf '%s %s %s %s %s' "$(_fleet_random_label)" "$(_fleet_random_label)" "$(_fleet_random_label)" "$(_fleet_random_label)" "$(_fleet_random_label)"
      ;;
  esac
}

# ── Certificate helpers ─────────────────────────────────────────────

_fleet_is_ipv4() {
  [[ "$1" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]
}

_fleet_cert_dns_names() {
  local cert="$1" san
  san="$(sudo -n openssl x509 -in "$cert" -noout -ext subjectAltName 2>/dev/null)" || san=""
  if ! printf '%s' "$san" | grep -q 'DNS:'; then
    san="$(sudo -n openssl x509 -in "$cert" -noout -text 2>/dev/null | awk '/Subject Alternative Name/ { getline; print; exit }')"
  fi
  printf '%s\n' "$san" | tr ',' '\n' | sed -n 's/^[[:space:]]*DNS:[[:space:]]*//p' | tr '[:upper:]' '[:lower:]'
}

_fleet_cert_ip_addrs() {
  local cert="$1" san
  san="$(sudo -n openssl x509 -in "$cert" -noout -ext subjectAltName 2>/dev/null)" || san=""
  if ! printf '%s' "$san" | grep -q 'IP Address:'; then
    san="$(sudo -n openssl x509 -in "$cert" -noout -text 2>/dev/null | awk '/Subject Alternative Name/ { getline; print; exit }')"
  fi
  printf '%s\n' "$san" | tr ',' '\n' | sed -n 's/^[[:space:]]*IP Address:[[:space:]]*//p' | tr -d '[:space:]'
}

_fleet_dns_name_covers() {
  local dns_name="$1" host="$2" suffix left
  dns_name="$(printf '%s' "$dns_name" | tr '[:upper:]' '[:lower:]')"
  host="$(printf '%s' "$host" | tr '[:upper:]' '[:lower:]')"
  [[ -n "$dns_name" && -n "$host" ]] || return 1
  if [[ "$dns_name" != *'*'* ]]; then
    [[ "$host" == "$dns_name" ]]; return $?
  fi
  [[ "$dns_name" == "*."* ]] || return 1
  suffix="${dns_name#*.}"
  [[ -n "$suffix" && "$suffix" != *'*'* ]] || return 1
  [[ "$host" == *".${suffix}" ]] || return 1
  left="${host%."$suffix"}"
  [[ -n "$left" && "$left" != *.* ]]
}

_fleet_cert_covers() {
  local cert="$1" host="$2" name ip
  if _fleet_is_ipv4 "$host"; then
    while IFS= read -r ip; do
      [[ -n "$ip" ]] || continue
      [[ "$ip" == "$host" ]] && return 0
    done < <(_fleet_cert_ip_addrs "$cert")
    return 1
  fi
  while IFS= read -r name; do
    [[ -n "$name" ]] || continue
    _fleet_dns_name_covers "$name" "$host" && return 0
  done < <(_fleet_cert_dns_names "$cert")
  return 1
}

# Validate an operator-supplied cert/key pair for the Fleet domain.
# Emits failure via _fleet_fail on hard errors.
_fleet_cert_validate() {
  local cert="$1" key="$2" domain="$3"
  sudo -n test -r "$cert" || _fleet_fail fleet_certificate_invalid "Certificate file not readable: ${cert}"
  sudo -n test -r "$key" || _fleet_fail fleet_certificate_invalid "Key file not readable: ${key}"
  local mode normalized_mode group_mode world_mode
  mode="$(sudo -n stat -c '%a' "$key" 2>/dev/null || echo 999)"
  normalized_mode="${mode: -3}"
  if [[ ! "$normalized_mode" =~ ^[0-7]{3}$ ]]; then
    _fleet_fail fleet_certificate_invalid "Could not determine safe permissions for key file ${key}."
  fi
  group_mode="${normalized_mode:1:1}"
  world_mode="${normalized_mode:2:1}"
  if (( (group_mode & 2) != 0 || (world_mode & 6) != 0 )); then
    _fleet_fail fleet_certificate_invalid "Key file ${key} has unsafe permissions (mode ${mode}); tighten to 600/640."
  fi
  local cert_public key_public key_header cpub kpub
  if ! cert_public="$(sudo -n openssl x509 -in "$cert" -noout -pubkey 2>/dev/null)" \
      || [[ -z "$cert_public" ]]; then
    _fleet_fail fleet_certificate_invalid "Certificate file is not a readable PEM X.509 certificate: ${cert}"
  fi
  if ! key_public="$(sudo -n openssl pkey -in "$key" -pubout 2>/dev/null)" \
      || [[ -z "$key_public" ]]; then
    key_header="$(sudo -n sed -n '1p' "$key" 2>/dev/null || true)"
    if [[ "$key_header" == "-----BEGIN OPENSSH PRIVATE KEY-----" ]]; then
      _fleet_fail fleet_certificate_invalid "Key file ${key} is an OpenSSH private key, not a TLS private key. Supply the PEM TLS private key that matches ${cert}."
    fi
    _fleet_fail fleet_certificate_invalid "Key file is not a readable PEM TLS private key: ${key}"
  fi
  cpub="$(printf '%s\n' "$cert_public" | openssl sha256 2>/dev/null)"
  kpub="$(printf '%s\n' "$key_public" | openssl sha256 2>/dev/null)"
  [[ -n "$cpub" && -n "$kpub" && "$cpub" == "$kpub" ]] \
    || _fleet_fail fleet_certificate_invalid "Certificate and key do not match."
  sudo -n openssl x509 -in "$cert" -noout -checkend 0 >/dev/null 2>&1 \
    || _fleet_fail fleet_certificate_invalid "Certificate is expired."
  if ! sudo -n openssl x509 -in "$cert" -noout -checkend 2592000 >/dev/null 2>&1; then
    _fleet_warn "Certificate expires within 30 days."
  fi
  if [[ "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
    _fleet_cert_covers "$cert" "bbxfleetcheck.${domain}" \
      || _fleet_fail fleet_certificate_invalid "Certificate SAN does not cover *.${domain}."
  else
    _fleet_cert_covers "$cert" "$domain" \
      || _fleet_fail fleet_certificate_invalid "Certificate SAN does not cover ${domain}."
  fi
}

# Publish an admitted cert/key pair into root-owned Fleet state before the
# administrative helper removes its private input snapshots. Later routing,
# doctor and acquire calls therefore never depend on an operator pathname.
_fleet_store_cert_pair() {
  local cert="$1" key="$2" dir="${FLEET_DIR}/cert-inputs"
  local pair=""
  _fleet_assert_not_symlink "$dir"
  mkdir -p "$dir"; chmod 700 "$dir"
  pair="$(mktemp -d "${dir}/pair.XXXXXX")" \
    || _fleet_fail fleet_certificate_invalid "Could not allocate retained Fleet certificate state."
  chmod 700 "$pair" || { rm -rf -- "$pair"; _fleet_fail fleet_certificate_invalid "Could not secure retained Fleet certificate state."; }
  cp -f -- "$cert" "${pair}/fullchain.pem" \
    || { rm -rf -- "$pair"; _fleet_fail fleet_certificate_invalid "Could not retain the admitted Fleet certificate."; }
  cp -f -- "$key" "${pair}/privkey.pem" \
    || { rm -rf -- "$pair"; _fleet_fail fleet_certificate_invalid "Could not retain the admitted Fleet private key."; }
  chmod 600 "${pair}/fullchain.pem" "${pair}/privkey.pem" \
    || { rm -rf -- "$pair"; _fleet_fail fleet_certificate_invalid "Could not secure retained Fleet certificate material."; }
  FLEET_CERT_FILE="${pair}/fullchain.pem"
  FLEET_KEY_FILE="${pair}/privkey.pem"
}

# Generate a local (mkcert if available, else self-signed) cert into
# ${FLEET_DIR}/nginx/local-certs. cert_kind is "wildcard" (subdomain mode)
# or "host" (direct-port mode; no wildcard SAN required).
_fleet_local_cert_generate() {
  local domain="$1" cert_kind="${2:-wildcard}"
  local dir="${FLEET_DIR}/nginx/local-certs"
  local cover_target="$domain"
  [[ "$cert_kind" == "wildcard" ]] && cover_target="bbxfleetcheck.${domain}"
  mkdir -p "$dir"; chmod 700 "$dir"
  if [[ -s "${dir}/fullchain.pem" && -s "${dir}/privkey.pem" ]] \
     && _fleet_cert_covers "${dir}/fullchain.pem" "$cover_target" \
     && sudo -n openssl x509 -in "${dir}/fullchain.pem" -noout -checkend 86400 >/dev/null 2>&1; then
    FLEET_CERT_FILE="${dir}/fullchain.pem"
    FLEET_KEY_FILE="${dir}/privkey.pem"
    return 0
  fi
  if command -v mkcert >/dev/null 2>&1; then
    local -a mkcert_hosts=("$domain")
    if [[ "$cert_kind" == "wildcard" ]]; then
      _fleet_info "Generating locally trusted wildcard certificate via mkcert."
      mkcert_hosts+=("*.${domain}")
    else
      _fleet_info "Generating locally trusted certificate for ${domain} via mkcert."
    fi
    [[ "$domain" != "localhost" ]] && mkcert_hosts+=("localhost")
    [[ "$domain" != "127.0.0.1" ]] && mkcert_hosts+=("127.0.0.1")
    mkcert -install >/dev/null 2>&1 || true
    mkcert -cert-file "${dir}/fullchain.pem" -key-file "${dir}/privkey.pem" \
      "${mkcert_hosts[@]}" >/dev/null 2>&1 \
      || _fleet_fail fleet_certificate_invalid "mkcert failed to generate a local certificate."
  else
    local san=""
    if _fleet_is_ipv4 "$domain"; then
      san="IP:${domain}"
    else
      san="DNS:${domain}"
    fi
    if [[ "$cert_kind" == "wildcard" ]]; then
      _fleet_info "mkcert not found; generating a self-signed wildcard certificate (curl -k / test use)."
      san+=", DNS:*.${domain}"
    else
      _fleet_info "mkcert not found; generating a self-signed certificate for ${domain} (curl -k / test use)."
    fi
    [[ "$domain" != "localhost" ]] && san+=", DNS:localhost"
    [[ "$domain" != "127.0.0.1" ]] && san+=", IP:127.0.0.1"
    local cnf="${dir}/openssl.cnf"
    cat > "$cnf" <<EOF
[req]
distinguished_name = dn
x509_extensions = v3_req
prompt = no
[dn]
CN = ${domain}
[v3_req]
subjectAltName = ${san}
EOF
    openssl req -x509 -newkey rsa:2048 -nodes -days 30 -sha256 \
      -keyout "${dir}/privkey.pem" -out "${dir}/fullchain.pem" \
      -config "$cnf" >/dev/null 2>&1 \
      || _fleet_fail fleet_certificate_invalid "openssl failed to generate a local certificate."
  fi
  chmod 600 "${dir}/fullchain.pem" "${dir}/privkey.pem"
  FLEET_CERT_FILE="${dir}/fullchain.pem"
  FLEET_KEY_FILE="${dir}/privkey.pem"
}

# ── DNS helpers ─────────────────────────────────────────────────────

_fleet_machine_ip() {
  local ip url
  for url in "https://api.ipify.org" "https://ipv4.icanhazip.com" "https://checkip.amazonaws.com"; do
    ip="$(env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy \
      curl --noproxy '*' -4fsS --max-time 3 "$url" 2>/dev/null || true)"
    ip="${ip//$'\r'/}"; ip="${ip//$'\n'/}"
    if [[ "$ip" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then printf '%s' "$ip"; return 0; fi
  done
  if command -v ip >/dev/null 2>&1; then
    ip="$(ip -4 addr show scope global 2>/dev/null | awk '/inet /{print $2}' | cut -d/ -f1 | head -n1)"
    [[ -n "$ip" ]] && { printf '%s' "$ip"; return 0; }
  fi
  return 1
}

# Resolve A records for a host (dig preferred, host fallback, then getent).
_fleet_dns_a() {
  local h="$1"
  if command -v getent >/dev/null 2>&1; then
    getent ahostsv4 "$h" 2>/dev/null | awk '{print $1}' | grep -E '^[0-9]+\.' | sort -u || true
  elif command -v dig >/dev/null 2>&1; then
    dig +time=2 +tries=1 +short A "$h" 2>/dev/null | grep -E '^[0-9]+\.' || true
  elif command -v host >/dev/null 2>&1; then
    host "$h" 2>/dev/null | awk '/has address/{print $NF}' || true
  else
    getent hosts "$h" 2>/dev/null | awk '{print $1}' | grep -E '^[0-9]+\.' || true
  fi
}

# Validate wildcard DNS for the Fleet domain using two distinct
# candidate subdomains. Sets FLEET_DNS_VALID / FLEET_DNS_PROXIED.
# allow_proxied: "true" accepts resolution that does not match this
# machine's address (load balancer / proxy deployments).
_fleet_dns_validate() {
  local domain="$1" allow_proxied="$2"
  local machine_ip="" ok_resolve=0 ok_match=0
  local c1 c2 host addrs
  c1="bbxchk$(_fleet_random_label | cut -c1-6)"
  c2="bbxchk$(_fleet_random_label | cut -c1-6)"
  machine_ip="$(_fleet_machine_ip || true)"
  for host in "${c1}.${domain}" "${c2}.${domain}"; do
    addrs="$(_fleet_dns_a "$host")"
    if [[ -z "$addrs" ]]; then
      FLEET_DNS_VALID=false
      FLEET_DNS_PROXIED=false
      return 1
    fi
    ok_resolve=1
    if [[ -n "$machine_ip" ]] && printf '%s\n' "$addrs" | grep -Fxq "$machine_ip"; then
      ok_match=$((ok_match+1))
    fi
  done
  if (( ok_resolve )) && (( ok_match == 2 )); then
    FLEET_DNS_VALID=true
    FLEET_DNS_PROXIED=false
    return 0
  fi
  if (( ok_resolve )) && [[ "$allow_proxied" == "true" ]]; then
    FLEET_DNS_VALID=true
    FLEET_DNS_PROXIED=true
    _fleet_warn "DNS resolves but not (verifiably) to this machine — accepted via --allow-proxied-domain."
    return 0
  fi
  FLEET_DNS_VALID=false
  FLEET_DNS_PROXIED=false
  return 1
}

_fleet_print_dns_instructions() {
  local domain="$1" ip="$2"
  {
    printf '\n'
    printf '%b\n' "${BOLD}Create this DNS record before continuing:${NC}"
    printf '\n'
    printf '  Type: A\n'
    printf '  Name: *.%s\n' "$domain"
    printf '  Value: %s\n' "${ip:-<this machine public IPv4>}"
    printf '\n'
    printf '  Optionally also point the base hostname at this machine:\n'
    printf '  Type: A\n'
    printf '  Name: %s\n' "$domain"
    printf '  Value: %s\n' "${ip:-<this machine public IPv4>}"
    printf '\n'
    printf '  If this machine uses IPv6, add matching AAAA records.\n'
    printf '\n'
  } >&2
}

# ── Nginx generation and application ────────────────────────────────

# Detect nginx include layout, mirroring _setup_nginx.sh conventions.
# Sets FLEET_NGINX_TARGET (installed conf path) and, for
# sites-available layouts, FLEET_NGINX_LINK.
_fleet_nginx_paths() {
  FLEET_NGINX_TARGET=""
  FLEET_NGINX_LINK=""
  # Operator override for non-standard nginx include layouts.
  if [[ -n "${BBX_FLEET_NGINX_DIR:-}" ]]; then
    [[ -d "$BBX_FLEET_NGINX_DIR" ]] || return 1
    FLEET_NGINX_TARGET="${BBX_FLEET_NGINX_DIR}/${FLEET_NGINX_SITE_NAME}"
    return 0
  fi
  if [[ -d /etc/nginx/sites-available && -d /etc/nginx/sites-enabled ]]; then
    FLEET_NGINX_TARGET="/etc/nginx/sites-available/${FLEET_NGINX_SITE_NAME}"
    FLEET_NGINX_LINK="/etc/nginx/sites-enabled/${FLEET_NGINX_SITE_NAME}"
  elif [[ -d /etc/nginx/conf.d ]]; then
    FLEET_NGINX_TARGET="/etc/nginx/conf.d/${FLEET_NGINX_SITE_NAME}"
  else
    return 1
  fi
  return 0
}

# Generate the complete Fleet nginx config (all eligible seats) to
# stdout. Requires FLEET_CERT_FILE/FLEET_KEY_FILE to be set.
# Server blocks preserve the known-good ng-run proxy behavior
# (WebSocket upgrade, forwarding headers, backend TLS).
_fleet_nginx_generate() {
  local cert="$1" key="$2"
  local seat rec eligible main_port hosts ports i
  local proxy_ssl=""
  if [[ "$FLEET_BACKEND" == "https" ]]; then
    proxy_ssl=$'        proxy_ssl_server_name on;\n        proxy_ssl_verify off;'
  fi
  printf '# Auto-generated by bbx fleet — do not edit by hand.\n'
  printf '# Fleet domain: %s\n' "$FLEET_DOMAIN"
  printf '# Backend scheme: %s\n' "$FLEET_BACKEND"
  printf '# Generated: %s\n' "$(_fleet_now)"
  while IFS= read -r seat; do
    rec="$(_fleet_seat_record_path "$seat")"
    eligible="$(_fleet_record_get "$rec" ELIGIBLE || echo false)"
    [[ "$eligible" == "true" ]] || continue
    main_port="$(_fleet_record_get "$rec" MAIN_PORT)" || continue
    hosts=(
      "$(_fleet_record_get "$rec" HOST_M2 || true)"
      "$(_fleet_record_get "$rec" HOST_M1 || true)"
      "$(_fleet_record_get "$rec" HOST_MAIN || true)"
      "$(_fleet_record_get "$rec" HOST_P1 || true)"
      "$(_fleet_record_get "$rec" HOST_P2 || true)"
    )
    ports=( "$((main_port-2))" "$((main_port-1))" "$main_port" "$((main_port+1))" "$((main_port+2))" )
    printf '\n# Seat: %s (main port %s)\n' "$seat" "$main_port"
    for i in 0 1 2 3 4; do
      [[ -n "${hosts[$i]}" ]] || continue
      cat <<NGX

server {
    listen 443 ssl;
    server_name ${hosts[$i]};
    ssl_certificate ${cert};
    ssl_certificate_key ${key};
    location / {
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto https;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";
${proxy_ssl}
        proxy_pass ${FLEET_BACKEND}://127.0.0.1:${ports[$i]};
    }
}
NGX
    done
  done < <(_fleet_seat_list)
}

_fleet_nginx_reload() {
  if command -v systemctl >/dev/null 2>&1 && sudo -n systemctl is-active nginx >/dev/null 2>&1; then
    sudo -n systemctl reload nginx >/dev/null 2>&1 && return 0
  fi
  if command -v systemctl >/dev/null 2>&1; then
    sudo -n systemctl start nginx >/dev/null 2>&1 && return 0
  fi
  if sudo -n pgrep -x nginx >/dev/null 2>&1; then
    sudo -n nginx -s reload >/dev/null 2>&1 && return 0
  fi
  sudo -n nginx >/dev/null 2>&1 && return 0
  return 1
}

# SELinux confines nginx/httpd network connections separately from ordinary
# Unix socket permissions. Fleet's nginx is a reverse proxy by design, so make
# the platform's standard persistent allowance explicit and idempotent.
_fleet_nginx_ensure_network_access() {
  command -v getenforce >/dev/null 2>&1 || return 0
  [[ "$(getenforce 2>/dev/null || true)" == "Enforcing" ]] || return 0
  command -v getsebool >/dev/null 2>&1 && command -v setsebool >/dev/null 2>&1 \
    || _fleet_fail fleet_routing_failed "SELinux is enforcing but its boolean tools are unavailable. Install policycoreutils and re-run fleet init."
  if getsebool httpd_can_network_connect 2>/dev/null | grep -q -- '--> on'; then
    return 0
  fi
  sudo -n setsebool -P httpd_can_network_connect 1 >/dev/null 2>&1 \
    || _fleet_fail fleet_routing_failed "Could not permit nginx to connect to Fleet backends under SELinux (httpd_can_network_connect)."
}

# nginx on SELinux-enforcing systems cannot read certificate material from an
# operator's home directory even when Unix permissions allow root to read it.
# Install a root-owned copy beside nginx's configuration and let the platform's
# normal file-context rules label it. The routing record continues to retain the
# operator-supplied source path so a later `fleet routing apply` refreshes it.
_fleet_nginx_install_certs() {
  local source_cert="$1" source_key="$2"
  local nginx_root cert_dir cert_candidate key_candidate
  if [[ "$FLEET_NGINX_TARGET" == /etc/nginx/* ]]; then
    nginx_root="/etc/nginx"
  else
    nginx_root="$(dirname "$FLEET_NGINX_TARGET")"
  fi
  cert_dir="${nginx_root}/bbx-fleet-certs"
  cert_candidate="${cert_dir}/fullchain.pem.candidate"
  key_candidate="${cert_dir}/privkey.pem.candidate"

  sudo -n mkdir -p "$cert_dir" \
    || _fleet_fail fleet_routing_failed "Could not create managed nginx certificate directory: ${cert_dir}"
  sudo -n chmod 700 "$cert_dir" \
    || _fleet_fail fleet_routing_failed "Could not secure managed nginx certificate directory: ${cert_dir}"
  sudo -n cp -f "$source_cert" "$cert_candidate" \
    || _fleet_fail fleet_routing_failed "Could not install the Fleet certificate for nginx."
  sudo -n cp -f "$source_key" "$key_candidate" \
    || { sudo -n rm -f "$cert_candidate"; _fleet_fail fleet_routing_failed "Could not install the Fleet private key for nginx."; }
  sudo -n chmod 644 "$cert_candidate"
  sudo -n chmod 600 "$key_candidate"
  if command -v restorecon >/dev/null 2>&1; then
    sudo -n restorecon -RF "$cert_dir" >/dev/null 2>&1 || true
  fi
  sudo -n mv -f "$cert_candidate" "${cert_dir}/fullchain.pem"
  sudo -n mv -f "$key_candidate" "${cert_dir}/privkey.pem"
  if command -v restorecon >/dev/null 2>&1; then
    sudo -n restorecon -F "${cert_dir}/fullchain.pem" "${cert_dir}/privkey.pem" >/dev/null 2>&1 || true
  fi
  FLEET_NGINX_CERT_FILE="${cert_dir}/fullchain.pem"
  FLEET_NGINX_KEY_FILE="${cert_dir}/privkey.pem"
}

# Atomically install the generated Fleet routing config: validate,
# install, reload; roll back to the previous valid config on failure.
_fleet_nginx_apply() {
  local cert="$1" key="$2"
  local gen="${FLEET_DIR}/nginx/fleet.conf.candidate"
  local active_copy="${FLEET_DIR}/nginx/fleet.conf"
  command -v nginx >/dev/null 2>&1 \
    || _fleet_fail fleet_routing_failed "nginx is not installed. Install nginx and re-run 'bbx fleet routing apply'."
  _fleet_nginx_paths \
    || _fleet_fail fleet_routing_failed "Could not locate an nginx include directory (sites-available or conf.d)."
  _fleet_nginx_ensure_network_access
  _fleet_nginx_install_certs "$cert" "$key"
  _fleet_nginx_generate "$FLEET_NGINX_CERT_FILE" "$FLEET_NGINX_KEY_FILE" > "$gen"
  chmod 600 "$gen"

  local had_prev=0
  if sudo -n test -f "$FLEET_NGINX_TARGET" 2>/dev/null; then
    had_prev=1
    sudo -n cp -f "$FLEET_NGINX_TARGET" "${FLEET_DIR}/nginx/fleet.conf.prev"
  fi

  sudo -n cp -f "$gen" "$FLEET_NGINX_TARGET"
  sudo -n chmod 644 "$FLEET_NGINX_TARGET"
  if [[ -n "$FLEET_NGINX_LINK" ]] && ! sudo -n test -e "$FLEET_NGINX_LINK" 2>/dev/null; then
    sudo -n ln -s "$FLEET_NGINX_TARGET" "$FLEET_NGINX_LINK"
  fi

  if ! sudo -n nginx -t >/dev/null 2>&1; then
    _fleet_warn "nginx config validation failed; rolling back."
    if (( had_prev )); then
      sudo -n cp -f "${FLEET_DIR}/nginx/fleet.conf.prev" "$FLEET_NGINX_TARGET"
    else
      sudo -n rm -f "$FLEET_NGINX_TARGET"
      [[ -n "$FLEET_NGINX_LINK" ]] && sudo -n rm -f "$FLEET_NGINX_LINK"
    fi
    sudo -n nginx -t >/dev/null 2>&1 || true
    _fleet_nginx_reload || true
    _fleet_fail fleet_routing_failed "Generated nginx config failed validation; previous config restored."
  fi

  if ! _fleet_nginx_reload; then
    _fleet_warn "nginx reload failed; rolling back."
    if (( had_prev )); then
      sudo -n cp -f "${FLEET_DIR}/nginx/fleet.conf.prev" "$FLEET_NGINX_TARGET"
    else
      sudo -n rm -f "$FLEET_NGINX_TARGET"
      [[ -n "$FLEET_NGINX_LINK" ]] && sudo -n rm -f "$FLEET_NGINX_LINK"
    fi
    _fleet_nginx_reload || true
    _fleet_fail fleet_routing_failed "nginx reload failed; previous config restored. Inspect 'sudo systemctl status nginx' and 'sudo journalctl -u nginx -n 50'."
  fi

  cp -f "$gen" "$active_copy"
  chmod 600 "$active_copy"
  rm -f "$gen"
  return 0
}
# ── Seat provisioning ───────────────────────────────────────────────

# Create one Fleet seat user (idempotent). Mirrors the create_user()
# Linux conventions: bash shell (delegated execution requires bash),
# locked password, BrowserBox groups, lingering — and never sudo.
_fleet_create_seat_user() {
  local user="$1"
  if id "$user" >/dev/null 2>&1; then
    if command -v loginctl >/dev/null 2>&1; then
      sudo -n loginctl enable-linger "$user" 2>/dev/null \
        || _fleet_warn "Could not enable the persistent user session for existing seat ${user}."
    fi
    return 1  # already existed
  fi
  if [ -f /etc/redhat-release ]; then
    sudo -n useradd -m -s /bin/bash -c "BrowserBox fleet seat" "$user" \
      || _fleet_fail fleet_setup_failed "Failed to create seat user ${user}."
  else
    sudo -n adduser --disabled-password --gecos "BrowserBox fleet seat" "$user" >/dev/null 2>&1 \
      || sudo -n useradd -m -s /bin/bash -c "BrowserBox fleet seat" "$user" \
      || _fleet_fail fleet_setup_failed "Failed to create seat user ${user}."
  fi
  sudo -n usermod -L "$user" 2>/dev/null || true
  # Seat homes hold login capabilities (login.link, test.env) — they
  # must not be readable by other local users or sibling seats.
  local _seat_home
  _seat_home="$(getent passwd "$user" 2>/dev/null | cut -d: -f6)"
  if [[ "$_seat_home" == /*/"$user" ]]; then
    sudo -n chmod 700 "$_seat_home" 2>/dev/null || true
  fi
  local group
  for group in browsers renice; do
    if ! getent group "$group" >/dev/null 2>&1; then
      sudo -n groupadd "$group" 2>/dev/null || true
    fi
    sudo -n usermod -aG "$group" "$user" 2>/dev/null || true
  done
  if command -v loginctl >/dev/null 2>&1; then
    sudo -n loginctl enable-linger "$user" 2>/dev/null \
      || _fleet_warn "Could not enable the persistent user session for new seat ${user}."
  fi
  return 0
}

_fleet_pipewire_audio_configured() {
  [[ -r /etc/pipewire/pipewire-pulse.conf.d/90-browserbox-audio.conf ]] \
    && grep -q 'sink_name=channel' /etc/pipewire/pipewire-pulse.conf.d/90-browserbox-audio.conf \
    && ! grep -q 'module-loopback' /etc/pipewire/pipewire-pulse.conf.d/90-browserbox-audio.conf
}

# Assign a stable main port for a new seat: deterministic upward scan
# from FLEET_PORT_START, skipping any candidate whose complete port
# set overlaps a set already assigned to another seat.
_fleet_assign_seat_port() {
  local -a taken=()
  local seat rec p candidate ok other
  while IFS= read -r seat; do
    rec="$(_fleet_seat_record_path "$seat")"
    p="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
    [[ -n "$p" ]] && taken+=("$p")
  done < <(_fleet_seat_list)
  candidate="$FLEET_PORT_START"
  while (( candidate <= FLEET_PORT_END )); do
    ok=1
    (( candidate - 3000 >= 1024 && candidate + 2 <= 65535 )) || ok=0
    if (( ok )); then
      for other in "${taken[@]:-}"; do
        [[ -n "$other" ]] || continue
        if _fleet_port_sets_conflict "$candidate" "$other"; then ok=0; break; fi
      done
    fi
    if (( ok )); then
      printf '%s' "$candidate"
      return 0
    fi
    candidate=$((candidate + 1))
  done
  return 1
}

# Create/refresh the record for a seat, assigning a stable port on first
# creation and refreshing routing hostnames on re-init when safe.
_fleet_ensure_seat_record() {
  local seat="$1" idx="$2" eligible="$3" refresh_routing="${4:-0}"
  local prev_routing="${5:-}" prev_submode="${6:-}" prev_domain="${7:-}"
  local rec main_port="" host_m2="" host_m1="" host_main="" host_p1="" host_p2=""
  local now created_at=""
  local l0 l1 l2 l3 l4
  rec="$(_fleet_seat_record_path "$seat")"
  now="$(_fleet_now)"
  if [[ -f "$rec" ]]; then
    if (( ! refresh_routing )); then
      _fleet_record_update "$rec" "ELIGIBLE=${eligible}" "UPDATED_AT=${now}" "SEAT_INDEX=${idx}"
      return 0
    fi
    main_port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
    created_at="$(_fleet_record_get "$rec" CREATED_AT 2>/dev/null || true)"
    local old_public_host old_host_main
    old_public_host="$(_fleet_record_get "$rec" PUBLIC_HOSTNAME 2>/dev/null || true)"
    old_host_main="$(_fleet_record_get "$rec" HOST_MAIN 2>/dev/null || true)"
    if [[ "$FLEET_ROUTING_MODE" == "direct-port" ]]; then
      host_main="${FLEET_DOMAIN:-$(get_system_hostname)}"
      if [[ "$old_public_host" == "$host_main" && -z "$old_host_main" ]] && _fleet_valid_port "$main_port"; then
        _fleet_record_update "$rec" "ELIGIBLE=${eligible}" "UPDATED_AT=${now}" "SEAT_INDEX=${idx}"
        return 0
      fi
    elif [[ "$prev_routing" == "subdomain" && "$prev_submode" == "$FLEET_SUBDOMAIN_MODE" \
            && "$prev_domain" == "$FLEET_DOMAIN" && -n "$old_host_main" \
            && "$old_public_host" == "$old_host_main" ]] && _fleet_valid_port "$main_port"; then
      _fleet_record_update "$rec" "ELIGIBLE=${eligible}" "UPDATED_AT=${now}" "SEAT_INDEX=${idx}"
      return 0
    fi
  fi

  if ! _fleet_valid_port "$main_port"; then
    main_port="$(_fleet_assign_seat_port)" \
      || _fleet_fail fleet_port_exhausted "No non-overlapping port set available in ${FLEET_PORT_START}-${FLEET_PORT_END} for seat ${seat}."
  fi
  [[ -n "$created_at" ]] || created_at="$now"

  if [[ "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
    local old_h0 old_h1 old_h2 old_h3 old_h4
    if [[ -f "$rec" && "$FLEET_SUBDOMAIN_MODE" == "random" \
          && "$prev_routing" == "subdomain" && "$prev_submode" == "random" ]]; then
      old_h0="$(_fleet_record_get "$rec" HOST_M2 2>/dev/null || true)"
      old_h1="$(_fleet_record_get "$rec" HOST_M1 2>/dev/null || true)"
      old_h2="$(_fleet_record_get "$rec" HOST_MAIN 2>/dev/null || true)"
      old_h3="$(_fleet_record_get "$rec" HOST_P1 2>/dev/null || true)"
      old_h4="$(_fleet_record_get "$rec" HOST_P2 2>/dev/null || true)"
    fi
    if [[ -n "${old_h0:-}" && -n "${old_h1:-}" && -n "${old_h2:-}" && -n "${old_h3:-}" && -n "${old_h4:-}" ]]; then
      l0="${old_h0%%.*}"; l1="${old_h1%%.*}"; l2="${old_h2%%.*}"; l3="${old_h3%%.*}"; l4="${old_h4%%.*}"
    else
      read -r l0 l1 l2 l3 l4 <<< "$(_fleet_seat_labels "$seat" "$main_port")"
    fi
    host_m2="${l0}.${FLEET_DOMAIN}"
    host_m1="${l1}.${FLEET_DOMAIN}"
    host_main="${l2}.${FLEET_DOMAIN}"
    host_p1="${l3}.${FLEET_DOMAIN}"
    host_p2="${l4}.${FLEET_DOMAIN}"
  else
    host_main="${FLEET_DOMAIN:-$(get_system_hostname)}"
  fi
  local -a fields=(
    "SEAT_INDEX=${idx}"
    "SEAT_NAME=${seat}"
    "LINUX_USER=${seat}"
    "MAIN_PORT=${main_port}"
    "PUBLIC_HOSTNAME=${host_main}"
    "ELIGIBLE=${eligible}"
    "CREATED_AT=${created_at}"
    "UPDATED_AT=${now}"
  )
  if [[ "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
    fields+=(
      "HOST_M2=${host_m2}" "HOST_M1=${host_m1}" "HOST_MAIN=${host_main}"
      "HOST_P1=${host_p1}" "HOST_P2=${host_p2}"
      "ROUTING_LABEL=${host_main%%.*}"
    )
  fi
  _fleet_record_write "$rec" "${fields[@]}"
}

# ── Allocation records ──────────────────────────────────────────────

_fleet_alloc_path() {
  local id="$1"
  _fleet_valid_alloc_id "$id" || _fleet_fail fleet_allocation_not_found "Malformed allocation ID."
  printf '%s' "${FLEET_DIR}/allocations/${id}.record"
}

_fleet_alloc_list() {
  local f base
  for f in "${FLEET_DIR}/allocations/"bbxf-*.record; do
    [[ -e "$f" ]] || continue
    base="$(basename "$f" .record)"
    _fleet_valid_alloc_id "$base" || continue
    printf '%s\n' "$base"
  done | sort
}

# Print the allocation ID currently holding <seat>, if any.
_fleet_alloc_for_seat() {
  local seat="$1" id rec s
  while IFS= read -r id; do
    rec="$(_fleet_alloc_path "$id")"
    s="$(_fleet_record_get "$rec" SEAT_NAME 2>/dev/null || true)"
    if [[ "$s" == "$seat" ]]; then
      printf '%s' "$id"
      return 0
    fi
  done < <(_fleet_alloc_list)
  return 1
}

_fleet_alloc_id_gen() {
  printf 'bbxf-%s' "$(openssl rand -hex 16)"
}

# ── Delegated-user glue ─────────────────────────────────────────────
# Fleet reuses the --for machinery (_tu_run etc.) by setting
# BBX_FOR_USER after its own validation. Unlike the interactive --for
# CLI path, Fleet permits a root operator (spec §4).

_fleet_enter_target() {
  local user="$1"
  _fleet_assert_managed_user "$user"
  BBX_FOR_USER="$user"
  BBX_OPERATOR_USER="$(id -un)"
}

_fleet_exit_target() {
  BBX_FOR_USER=""
  BBX_OPERATOR_USER=""
}

# Apply fleet defaults.env (operator-authored) to the delegated
# environment via the BBX_FLEET_EXTRA_ENV hook in _tu_run.
_fleet_apply_defaults_env() {
  BBX_FLEET_EXTRA_ENV=()
  local f="${FLEET_DIR}/defaults.env" line key val
  [[ -f "$f" && ! -L "$f" ]] || return 0
  while IFS= read -r line; do
    [[ "$line" == *"="* ]] || continue
    key="${line%%=*}"
    val="${line#*=}"
    _fleet_valid_envkey "$key" || continue
    case "$key" in
      LICENSE_KEY|GH_TOKEN|GITHUB_TOKEN|PATH|HOME|SUDO|BBX_FOR_USER) continue ;;
    esac
    BBX_FLEET_EXTRA_ENV+=("${key}=${val}")
  done < "$f"
}

# Persist a bounded, secret-redacted copy of failed delegated setup output.
# Structured JSON remains clean on stdout; operators get a stable diagnostic
# path without exposing the allocation token or product key.
_fleet_write_setup_diagnostic() {
  local raw_log="$1" seat="$2"
  local diagnostic="${FLEET_DIR}/diagnostics/${seat}-setup.log"
  local candidate="${diagnostic}.candidate"
  tail -80 "$raw_log" \
    | sed -E \
        -e 's/[[:xdigit:]]{32,}/[REDACTED]/g' \
        -e 's/[A-Z0-9]{4}(-[A-Z0-9]{4}){7}/[REDACTED]/g' \
    > "$candidate"
  chmod 600 "$candidate"
  mv -f "$candidate" "$diagnostic"
  printf '%s' "$diagnostic"
}

# Write the seat's hosts.env (zeta-mode service-host map) as the seat
# user. Content is fully operator-generated and validated.
_fleet_write_seat_hostsenv() {
  local rec="$1" main_port="$2"
  local h0 h1 h2 h3 h4
  h0="$(_fleet_record_get "$rec" HOST_M2)" || return 1
  h1="$(_fleet_record_get "$rec" HOST_M1)" || return 1
  h2="$(_fleet_record_get "$rec" HOST_MAIN)" || return 1
  h3="$(_fleet_record_get "$rec" HOST_P1)" || return 1
  h4="$(_fleet_record_get "$rec" HOST_P2)" || return 1
  local content
  printf -v content 'export DOMAIN=%q\nexport ADDR_%d=%q\nexport ADDR_%d=%q\nexport ADDR_%d=%q\nexport ADDR_%d=%q\nexport ADDR_%d=%q\n' \
    "$FLEET_DOMAIN" \
    "$((main_port-2))" "$h0" \
    "$((main_port-1))" "$h1" \
    "$main_port" "$h2" \
    "$((main_port+1))" "$h3" \
    "$((main_port+2))" "$h4"
  printf '%s' "$content" | sudo -n -u "$BBX_FOR_USER" tee "$(_tu_config_dir)/hosts.env" >/dev/null
}

# Install the Fleet TLS material into the seat's ~/sslcerts so the
# per-seat BrowserBox backend can terminate its local TLS.
_fleet_install_seat_certs() {
  local cert="$1" key="$2"
  local tu_home ssl_dir
  tu_home="$(_tu_home)"
  ssl_dir="${tu_home}/sslcerts"
  sudo -n mkdir -p "$ssl_dir"
  sudo -n cp -f "$cert" "${ssl_dir}/fullchain.pem"
  sudo -n cp -f "$key" "${ssl_dir}/privkey.pem"
  sudo -n chown -R "${BBX_FOR_USER}:" "$ssl_dir"
  sudo -n chmod 700 "$ssl_dir"
  sudo -n chmod 600 "${ssl_dir}/fullchain.pem" "${ssl_dir}/privkey.pem"
}

# Ensure the canonical clean-slate mechanism (BBX_CLEAN_SLATE) is
# active for the seat: persist into the seat's test.env so every
# service start wipes the browser profile on initial launch.
_fleet_ensure_clean_slate() {
  [[ "$FLEET_CLEAN_SLATE" == "true" ]] || return 0
  local te="$(_tu_config_dir)/test.env"
  if ! sudo -n grep -q '^export BBX_CLEAN_SLATE="true"$' "$te" 2>/dev/null; then
    printf '\nexport BBX_CLEAN_SLATE="true"\n' | sudo -n -u "$BBX_FOR_USER" tee -a "$te" >/dev/null
  fi
}

# Fleet seats are managed runtimes, not interactive operators.  The operator
# accepts BrowserBox's terms at `fleet init`; carry that validated agreement
# identity into each seat so an idle self-shutdown can invoke the canonical
# same-user `bbx stop` path without an impossible interactive prompt.
_fleet_ensure_managed_agreement() {
  local operator_agreed="${BB_CONFIG_DIR}/.agreed"
  local seat_agreed="$(_tu_config_dir)/.agreed"
  local agreed_email=""
  [[ -f "$operator_agreed" && ! -L "$operator_agreed" ]] || return 1
  agreed_email="$(tail -n1 "$operator_agreed" 2>/dev/null | tr -d '\r\n')"
  [[ "$agreed_email" =~ ^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]] || return 1
  printf '%s\n' "$agreed_email" \
    | sudo -n -u "$BBX_FOR_USER" tee "$seat_agreed" >/dev/null \
    || return 1
  sudo -n chmod 600 "$seat_agreed" || return 1
}

# Stop the seat runtime and wait for BrowserBox/Chrome processes to
# exit; bounded. Only ever called after _fleet_assert_managed_user.
# True if the user has LIVE (non-zombie) BrowserBox-pattern processes.
# Unreaped zombies linger indefinitely in init-less containers (no PID 1
# reaper) and pgrep -f falls back to comm matching on their empty
# cmdlines — but a zombie holds no runtime, no ports, no browser state.
_fleet_user_runtime_alive() {
  local user="$1" process_rows ps_rc=0
  process_rows="$(sudo -n ps -u "$user" -o stat=,args= 2>/dev/null)" || ps_rc=$?
  # procps may return 1 when the selector matches nothing. Higher statuses
  # indicate that runtime health could not be observed safely.
  (( ps_rc <= 1 )) || return 2
  printf '%s\n' "$process_rows" | awk '
    $1 !~ /^Z/ && /browserbox|bbpro|chrome/ { found=1 }
    END { exit found ? 0 : 1 }'
}

_fleet_stop_seat_runtime() {
  local user="$BBX_FOR_USER" waited=0
  # "keep-link" (fleet restart): the seat stays allocated, so its login link stays.
  [[ "${1:-}" == "keep-link" ]] || sudo -n rm -f "$(_tu_config_dir)/login.link" 2>/dev/null || true
  if sudo -n pgrep -u "$user" >/dev/null 2>&1; then
    ( _tu_run stop_bbpro ) >/dev/null 2>&1 || true
  fi
  while (( waited < 30 )); do
    if ! _fleet_user_runtime_alive "$user"; then
      break
    fi
    sleep 1
    waited=$((waited + 1))
  done
  if _fleet_user_runtime_alive "$user"; then
    sudo -n pkill -u "$user" -f 'browserbox|bbpro|chrome' 2>/dev/null || true
    sleep 2
    sudo -n pkill -9 -u "$user" -f 'browserbox|bbpro|chrome' 2>/dev/null || true
  fi
}

# Verify/apply clean-slate cleanup at release: remove the browser
# profile (the same user-data dir BBX_CLEAN_SLATE clears at startup)
# and caches, executing strictly as the seat user with fixed
# home-relative paths.
_fleet_wipe_seat_profile() {
  _tu_run bash -c 'rm -rf "${HOME}/.config/dosaygo/bbpro/browser-cache" "${HOME}/.cache/dosaygo/bbpro" "${HOME}/.config/dosaygo/bbpro/targetCount" 2>/dev/null; true' \
    >/dev/null 2>&1 || true
  if sudo -n test -d "$(_tu_config_dir)/browser-cache" 2>/dev/null; then
    return 1
  fi
  return 0
}

# Delegated run for Fleet: certify + launch as the seat user via the
# existing _tu_run/bbcertify/bbpro path, WITHOUT eval-ing seat-owned
# config in the operator context and without exiting the caller.
# Returns nonzero on failure.
_fleet_delegated_run() {
  local detail_var="${1:-}"
  local cert_log cert_status bbpro_log rc=0
  cert_log="$(mktemp "${TMPDIR:-/tmp}/bbx-fleet-cert-log-XXXXXX")"
  cert_status="$(mktemp "${TMPDIR:-/tmp}/bbx-fleet-cert-status-XXXXXX")"
  bbpro_log="$(mktemp "${TMPDIR:-/tmp}/bbx-fleet-bbpro-log-XXXXXX")"
  : > "$cert_status"

  _fleet_info "[${BBX_FOR_USER}] Certifying license..."
  # The top-level shell owns save_config. Do not let this short-lived
  # certification worker inherit and run that EXIT trap concurrently.
  (
    trap - EXIT
    _tu_run bbcertify
    rc=$?
    printf '%s\n' "$rc" > "$cert_status"
    exit 0
  ) > "$cert_log" 2>&1 &
  local cert_pid=$!

  _fleet_info "[${BBX_FOR_USER}] Starting BrowserBox services..."
  if ! ( _tu_run bbpro ) > "$bbpro_log" 2>&1; then
    [[ -n "$detail_var" ]] && printf -v "$detail_var" '%s' "BrowserBox service launch exited nonzero."
    _fleet_warn "bbpro failed for ${BBX_FOR_USER}. Last output:"
    tail -20 "$bbpro_log" >&2
    kill "$cert_pid" 2>/dev/null || true
    rm -f "$cert_log" "$cert_status" "$bbpro_log"
    return 1
  fi
  rm -f "$bbpro_log"

  local waited=0
  while kill -0 "$cert_pid" 2>/dev/null; do
    if (( waited >= 120 )); then
      [[ -n "$detail_var" ]] && printf -v "$detail_var" '%s' "License certification timed out after 120 seconds."
      _fleet_warn "License certification timed out for ${BBX_FOR_USER}."
      kill "$cert_pid" 2>/dev/null || true
      rm -f "$cert_log" "$cert_status"
      return 2
    fi
    sleep 1
    waited=$((waited + 1))
  done
  wait "$cert_pid" 2>/dev/null || true
  local cert_rc
  cert_rc="$(head -1 "$cert_status" 2>/dev/null || true)"
  rm -f "$cert_status"
  [[ "$cert_rc" =~ ^[0-9]{1,3}$ ]] || cert_rc=1
  if (( cert_rc != 0 )); then
    [[ -n "$detail_var" ]] && printf -v "$detail_var" '%s' "License certification exited ${cert_rc}."
    _fleet_warn "License certification failed for ${BBX_FOR_USER} (exit ${cert_rc}):"
    tail -20 "$cert_log" >&2
    rm -f "$cert_log"
    return 2
  fi
  rm -f "$cert_log"
  _fleet_info "[${BBX_FOR_USER}] License certified."
  return 0
}

# Probe the externally valid login URL. The hostname is pinned to
# loopback so the check exercises the local nginx fan-out (subdomain)
# or the backend itself (direct-port) even before global DNS
# converges and regardless of hairpin-NAT behavior.
_fleet_probe_public_url() {
  local url="$1" host="$2" mode="$3" port="${4:-443}"
  local -a curl_args=(--noproxy '*' -k -s -o /dev/null -w '%{http_code}' --connect-timeout 3 --max-time 6)
  if [[ "$mode" == "subdomain" ]]; then
    curl_args+=(--resolve "${host}:443:127.0.0.1")
  else
    curl_args+=(--resolve "${host}:${port}:127.0.0.1")
  fi
  local attempt code
  for attempt in 1 2 3 4 5 6 7 8 9 10; do
    code="$(curl "${curl_args[@]}" "$url" 2>/dev/null || true)"
    if [[ "$code" =~ ^[23][0-9][0-9]$ ]]; then
      return 0
    fi
    sleep 2
  done
  return 1
}
# ── fleet init ──────────────────────────────────────────────────────

fleet_init() {
  local opt_size="" opt_prefix="" opt_width="" opt_port_start="" opt_port_end=""
  local opt_domain="" opt_routing="" opt_submode="" opt_backend=""
  local opt_cert="" opt_key="" allow_proxied="false"

  while (( $# )); do
    case "$1" in
      --size) opt_size="${2:-}"; shift 2 ;;
      --user-prefix) opt_prefix="${2:-}"; shift 2 ;;
      --user-width) opt_width="${2:-}"; shift 2 ;;
      --port-start) opt_port_start="${2:-}"; shift 2 ;;
      --port-end) opt_port_end="${2:-}"; shift 2 ;;
      --domain) opt_domain="${2:-}"; shift 2 ;;
      --routing) opt_routing="${2:-}"; shift 2 ;;
      --subdomain-mode) opt_submode="${2:-}"; shift 2 ;;
      --backend) opt_backend="${2:-}"; shift 2 ;;
      --cert-file) opt_cert="${2:-}"; shift 2 ;;
      --key-file) opt_key="${2:-}"; shift 2 ;;
      --allow-proxied-domain) allow_proxied="true"; shift ;;
      --json) shift ;;
      *) _fleet_fail fleet_invalid_config "Unknown fleet init option: $1" ;;
    esac
  done

  check_agreement

  _fleet_set_dir
  _fleet_dirs_init
  _fleet_config_load

  local prev_domain="$FLEET_DOMAIN" prev_routing="$FLEET_ROUTING_MODE"
  local prev_submode="$FLEET_SUBDOMAIN_MODE" prev_backend="$FLEET_BACKEND"
  local prev_prefix="$FLEET_USER_PREFIX" prev_width="$FLEET_USER_WIDTH"
  local prev_pstart="$FLEET_PORT_START" prev_pend="$FLEET_PORT_END"

  [[ -n "$opt_size" ]] && FLEET_SIZE="$opt_size"
  [[ -n "$opt_prefix" ]] && FLEET_USER_PREFIX="$opt_prefix"
  [[ -n "$opt_width" ]] && FLEET_USER_WIDTH="$opt_width"
  [[ -n "$opt_port_start" ]] && FLEET_PORT_START="$opt_port_start"
  [[ -n "$opt_port_end" ]] && FLEET_PORT_END="$opt_port_end"
  [[ -n "$opt_domain" ]] && FLEET_DOMAIN="$opt_domain"
  [[ -n "$opt_routing" ]] && FLEET_ROUTING_MODE="$opt_routing"
  [[ -n "$opt_submode" ]] && FLEET_SUBDOMAIN_MODE="$opt_submode"
  [[ -n "$opt_backend" ]] && FLEET_BACKEND="$opt_backend"
  _fleet_config_validate

  if command -v pipewire-pulse >/dev/null 2>&1 && ! _fleet_pipewire_audio_configured; then
    _fleet_fail fleet_audio_unavailable "PipeWire Pulse is installed but BrowserBox's system audio configuration is missing. Run 'browserbox --install' (normally performed by bbx update), then run fleet init again."
  fi

  # ── Locked: topology guard, config write, seat records ──
  # (User creation itself is idempotent syscall work; the lock protects
  # record and configuration state.)
  _fleet_lock 60

  # Routing topology changes are deployment-wide; refuse them while
  # allocations are active (they would invalidate issued login URLs).
  local active_count
  active_count="$(_fleet_alloc_list | wc -l | tr -d ' ')"
  if (( active_count > 0 )); then
    if [[ "$FLEET_DOMAIN" != "$prev_domain" || "$FLEET_ROUTING_MODE" != "$prev_routing" \
       || "$FLEET_SUBDOMAIN_MODE" != "$prev_submode" || "$FLEET_BACKEND" != "$prev_backend" \
       || "$FLEET_USER_PREFIX" != "$prev_prefix" || "$FLEET_USER_WIDTH" != "$prev_width" \
       || "$FLEET_PORT_START" != "$prev_pstart" || "$FLEET_PORT_END" != "$prev_pend" ]]; then
      _fleet_fail fleet_active_allocations "Cannot change Fleet topology while ${active_count} allocation(s) are active. Release them first."
    fi
  fi

  _fleet_config_write

  # ── Seat users and records ──
  local refresh_routing=0
  (( active_count == 0 )) && refresh_routing=1
  local created=0 existing=0 idx seat
  for (( idx=0; idx < FLEET_SIZE; idx++ )); do
    seat="$(_fleet_seat_name "$idx")"
    if _fleet_create_seat_user "$seat"; then
      created=$((created + 1))
      _fleet_info "Created seat user ${seat}."
    else
      existing=$((existing + 1))
    fi
    _fleet_ensure_seat_record "$seat" "$idx" "true" "$refresh_routing" "$prev_routing" "$prev_submode" "$prev_domain"
  done
  # Seats beyond the configured size stay (never deleted) but become
  # ineligible for new allocations.
  local rec sidx
  while IFS= read -r seat; do
    rec="$(_fleet_seat_record_path "$seat")"
    sidx="$(_fleet_record_get "$rec" SEAT_INDEX 2>/dev/null || echo 999999)"
    if (( sidx >= FLEET_SIZE )); then
      _fleet_record_update "$rec" "ELIGIBLE=false" "UPDATED_AT=$(_fleet_now)"
    fi
  done < <(_fleet_seat_list)

  _fleet_unlock

  # ── Certificates ──
  FLEET_CERT_FILE=""
  FLEET_KEY_FILE=""
  local retain_cert_input=false
  local is_local=0
  local eff_domain="${FLEET_DOMAIN:-$(get_system_hostname)}"
  _fleet_is_local_domain "$eff_domain" && is_local=1
  local need_tls=0
  if [[ "$FLEET_ROUTING_MODE" == "subdomain" || "$FLEET_BACKEND" == "https" ]]; then
    need_tls=1
  fi
  if (( need_tls )); then
    if [[ -n "$opt_cert" || -n "$opt_key" ]]; then
      [[ -n "$opt_cert" && -n "$opt_key" ]] \
        || _fleet_fail fleet_certificate_invalid "--cert-file and --key-file must be provided together."
      _fleet_cert_validate "$opt_cert" "$opt_key" "$eff_domain"
      FLEET_CERT_FILE="$opt_cert"
      FLEET_KEY_FILE="$opt_key"
      retain_cert_input=true
    elif [[ "$FLEET_ROUTING_MODE" == "direct-port" ]]; then
      _fleet_local_cert_generate "$eff_domain" "host"
    elif (( is_local )); then
      _fleet_local_cert_generate "$eff_domain" "wildcard"
    else
      # No safe automated wildcard issuance path exists in this repo
      # (certbot DNS-01 here is manual/interactive). Ask the operator
      # to supply a wildcard certificate rather than pretending.
      _fleet_fail fleet_certificate_invalid "A wildcard TLS certificate for *.${eff_domain} is required. Re-run with --cert-file <fullchain.pem> --key-file <privkey.pem> (issue one via your DNS provider / certbot DNS-01), or use a local test domain (e.g. bbx-fleet.test)."
    fi
  fi

  # ── DNS ──
  FLEET_DNS_VALID=false
  FLEET_DNS_PROXIED=false
  local machine_ip=""
  if [[ "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
    if (( is_local )); then
      _fleet_info "Local domain '${eff_domain}': writing /etc/hosts entries for all seat hostnames."
      local h k
      while IFS= read -r seat; do
        rec="$(_fleet_seat_record_path "$seat")"
        [[ "$(_fleet_record_get "$rec" ELIGIBLE 2>/dev/null)" == "true" ]] || continue
        for k in HOST_M2 HOST_M1 HOST_MAIN HOST_P1 HOST_P2; do
          h="$(_fleet_record_get "$rec" "$k" 2>/dev/null || true)"
          [[ -n "$h" ]] && ensure_hosts_entry "$h"
        done
      done < <(_fleet_seat_list)
      FLEET_DNS_VALID=true
    else
      machine_ip="$(_fleet_machine_ip || true)"
      _fleet_print_dns_instructions "$eff_domain" "$machine_ip"
      _fleet_info "Validating wildcard DNS for *.${eff_domain} (two probe subdomains)..."
      if ! _fleet_dns_validate "$eff_domain" "$allow_proxied"; then
        _fleet_fail fleet_dns_invalid "Wildcard DNS for *.${eff_domain} does not resolve to this machine (${machine_ip:-unknown IP}). Create the records above, or use --allow-proxied-domain if traffic is deliberately routed through a proxy/load balancer."
      fi
      if [[ "$FLEET_DNS_PROXIED" == "true" ]]; then
        _fleet_info "DNS resolves successfully (proxied deployment accepted)."
      else
        _fleet_info "DNS is confirmed to resolve directly to this machine."
      fi
    fi
  fi

  # ── Per-seat runtime prerequisites (config dir + backend TLS) ──
  while IFS= read -r seat; do
    rec="$(_fleet_seat_record_path "$seat")"
    [[ "$(_fleet_record_get "$rec" ELIGIBLE 2>/dev/null)" == "true" ]] || continue
    _fleet_enter_target "$seat"
    _tu_ensure_config_dir
    if [[ -n "$FLEET_CERT_FILE" ]]; then
      _fleet_install_seat_certs "$FLEET_CERT_FILE" "$FLEET_KEY_FILE"
    fi
    _fleet_exit_target
  done < <(_fleet_seat_list)

  # ── Nginx (subdomain mode) ──
  local nginx_applied=false
  if [[ "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
    if ! command -v nginx >/dev/null 2>&1; then
      _fleet_info "Installing nginx..."
      if [ -f /etc/debian_version ]; then
        sudo -n apt-get update -y >/dev/null 2>&1; sudo -n apt-get install -y nginx >/dev/null 2>&1 || true
      elif [ -f /etc/redhat-release ]; then
        sudo -n dnf install -y nginx >/dev/null 2>&1 || sudo -n yum install -y nginx >/dev/null 2>&1 || true
      fi
    fi
    _fleet_nginx_apply "$FLEET_CERT_FILE" "$FLEET_KEY_FILE"
    nginx_applied=true
    _fleet_info "Fleet nginx routing applied for all eligible seats."
  fi

  # The helper-owned input snapshot lives through this invocation only. Commit
  # a durable version and its routing pointer together under the Fleet lock,
  # then close the previously referenced version.
  local previous_cert="" previous_pair=""
  previous_cert="$(_fleet_record_get "${FLEET_DIR}/routing.env" CERT_FILE 2>/dev/null || true)"
  _fleet_lock 60
  if [[ "$retain_cert_input" == true ]]; then
    _fleet_store_cert_pair "$FLEET_CERT_FILE" "$FLEET_KEY_FILE"
  fi
  _fleet_record_write "${FLEET_DIR}/routing.env" \
    "CERT_FILE=${FLEET_CERT_FILE}" \
    "KEY_FILE=${FLEET_KEY_FILE}" \
    "DNS_VALID=${FLEET_DNS_VALID}" \
    "DNS_PROXIED=${FLEET_DNS_PROXIED}" \
    "NGINX_APPLIED=${nginx_applied}" \
    "CHECKED_AT=$(_fleet_now)"
  previous_pair="$(dirname "$previous_cert")"
  if [[ "${previous_pair%/*}" == "${FLEET_DIR}/cert-inputs" && "${previous_pair##*/}" == pair.* && "$previous_pair" != "$(dirname "$FLEET_CERT_FILE")" && -d "$previous_pair" && ! -L "$previous_pair" ]]; then
    rm -rf -- "$previous_pair"
  fi
  _fleet_unlock

  local cert_valid=false
  [[ -n "$FLEET_CERT_FILE" ]] && cert_valid=true

  if (( FLEET_JSON )); then
    _fleet_json_ok "\"fleet_size\":${FLEET_SIZE},\"created_users\":${created},\"existing_users\":${existing},\"routing\":{\"mode\":\"${FLEET_ROUTING_MODE}\",\"domain\":\"$(_fleet_json_escape "$FLEET_DOMAIN")\",\"subdomain_mode\":\"${FLEET_SUBDOMAIN_MODE}\",\"nginx_applied\":${nginx_applied},\"dns_valid\":${FLEET_DNS_VALID},\"dns_proxied\":${FLEET_DNS_PROXIED},\"certificate_valid\":${cert_valid}},\"clean_slate\":${FLEET_CLEAN_SLATE},\"fleet_dir\":\"$(_fleet_json_escape "$FLEET_DIR")\""
  else
    printf '%b\n' "${GREEN}Fleet initialized.${NC}" >&2
    {
      printf '  Seats:          %s (%s created, %s existing)\n' "$FLEET_SIZE" "$created" "$existing"
      printf '  User prefix:    %s (width %s)\n' "$FLEET_USER_PREFIX" "$FLEET_USER_WIDTH"
      printf '  Ports:          %s-%s (5-port set + CDP per seat)\n' "$FLEET_PORT_START" "$FLEET_PORT_END"
      printf '  Routing:        %s' "$FLEET_ROUTING_MODE"
      [[ "$FLEET_ROUTING_MODE" == "subdomain" ]] && printf ' (%s labels, domain %s)' "$FLEET_SUBDOMAIN_MODE" "$FLEET_DOMAIN"
      printf '\n'
      printf '  Backend:        %s\n' "$FLEET_BACKEND"
      printf '  Clean slate:    %s\n' "$FLEET_CLEAN_SLATE"
      printf '  State:          %s\n' "$FLEET_DIR"
      printf '\nNext: acquire a session with: bbx fleet acquire --json\n'
    } >&2
  fi
}

# ── fleet acquire ───────────────────────────────────────────────────

# Reserve one seat using only Fleet's authoritative records.
# Runtime/port observation deliberately happens after this short ownership
# transaction so concurrent acquires serialize for milliseconds, not for
# process and socket probes.
#
# On success, _FLEET_RESERVATION contains:
#   0 allocation id, 1 seat, 2 seat record, 3 main port,
#   4 public hostname, 5 created timestamp, 6 runtime marker.
# Return 10 when no record-level capacity remains.
_fleet_try_reserve() {
  local opt_seat="$1"
  local opt_port="$2"
  local timeout_secs="$3"
  local excluded_seats="$4"
  local -A occupied_seats=() occupied_ports=()
  local id rec record_id seat record_port state p
  local inconsistent_record=""
  _FLEET_RESERVATION=()

  _fleet_lock

  # One allocation pass builds the complete in-memory occupancy view.
  while IFS= read -r id; do
    rec="$(_fleet_alloc_path "$id")"
    record_id="$(_fleet_record_get "$rec" ALLOCATION_ID 2>/dev/null || true)"
    seat="$(_fleet_record_get "$rec" SEAT_NAME 2>/dev/null || true)"
    record_port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
    state="$(_fleet_record_get "$rec" STATE 2>/dev/null || true)"
    if [[ "$record_id" != "$id" ]] \
      || ! _fleet_valid_username "$seat" \
      || [[ ! -f "$(_fleet_seat_record_path "$seat")" ]] \
      || ! _fleet_valid_port "$record_port" \
      || [[ -z "$state" ]]; then
      inconsistent_record="$id"
      break
    fi
    if [[ -n "${occupied_seats[$seat]+set}" ]]; then
      inconsistent_record="$id"
      break
    fi
    occupied_seats["$seat"]="$id"
    for p in $(_fleet_port_set "$record_port"); do
      if [[ -n "${occupied_ports[$p]+set}" ]]; then
        inconsistent_record="$id"
        break 2
      fi
      occupied_ports["$p"]="$id"
    done
  done < <(_fleet_alloc_list)

  if [[ -n "$inconsistent_record" ]]; then
    _fleet_unlock
    _fleet_fail fleet_state_inconsistent \
      "Allocation ${inconsistent_record} is invalid or conflicts with another record; run 'bbx fleet reconcile --fix'."
  fi

  local chosen="" chosen_rec="" main_port="" conflict_id=""
  while IFS= read -r seat; do
    [[ -n "$opt_seat" && "$seat" != "$opt_seat" ]] && continue
    case " ${excluded_seats} " in
      *" ${seat} "*) continue ;;
    esac
    [[ -n "${occupied_seats[$seat]+set}" ]] && continue

    rec="$(_fleet_seat_record_path "$seat")"
    [[ "$(_fleet_record_get "$rec" ELIGIBLE 2>/dev/null)" == "true" ]] || continue
    main_port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
    [[ -n "$opt_port" ]] && main_port="$opt_port"
    _fleet_valid_port "$main_port" || continue

    conflict_id=""
    for p in $(_fleet_port_set "$main_port"); do
      if [[ -n "${occupied_ports[$p]+set}" ]]; then
        conflict_id="${occupied_ports[$p]}"
        break
      fi
    done
    if [[ -n "$conflict_id" ]]; then
      _fleet_warn "Seat ${seat}: port set conflicts with allocation ${conflict_id}; skipping."
      continue
    fi
    chosen="$seat"
    chosen_rec="$rec"
    break
  done < <(_fleet_seat_list)

  if [[ -z "$chosen" ]]; then
    _fleet_unlock
    return 10
  fi

  local alloc_id public_host now runtime_marker
  alloc_id="$(_fleet_alloc_id_gen)"
  public_host="$(_fleet_record_get "$chosen_rec" PUBLIC_HOSTNAME 2>/dev/null || echo "")"
  [[ -z "$public_host" ]] && public_host="${FLEET_DOMAIN:-$(get_system_hostname)}"
  now="$(_fleet_now)"
  runtime_marker="$(_fleet_epoch)"
  _fleet_record_write "$(_fleet_alloc_path "$alloc_id")" \
    "ALLOCATION_ID=${alloc_id}" \
    "SEAT_NAME=${chosen}" \
    "LINUX_USER=${chosen}" \
    "MAIN_PORT=${main_port}" \
    "PUBLIC_HOSTNAME=${public_host}" \
    "ROUTING_MODE=${FLEET_ROUTING_MODE}" \
    "STATE=reserved" \
    "CREATED_AT=${now}" \
    "UPDATED_AT=${now}" \
    "TIMEOUT_SECONDS=${timeout_secs}" \
    "RUNTIME_MARKER=${runtime_marker}"
  _fleet_unlock

  _FLEET_RESERVATION=(
    "$alloc_id"
    "$chosen"
    "$chosen_rec"
    "$main_port"
    "$public_host"
    "$now"
    "$runtime_marker"
  )
  return 0
}

# Remove only the exact private reservation created by this acquire.
_fleet_rollback_reservation() {
  local alloc_id="$1" runtime_marker="$2"
  local rec record_id state marker
  rec="$(_fleet_alloc_path "$alloc_id")"
  _fleet_lock
  if [[ ! -f "$rec" ]]; then
    _fleet_unlock
    return 0
  fi
  record_id="$(_fleet_record_get "$rec" ALLOCATION_ID 2>/dev/null || true)"
  state="$(_fleet_record_get "$rec" STATE 2>/dev/null || true)"
  marker="$(_fleet_record_get "$rec" RUNTIME_MARKER 2>/dev/null || true)"
  if [[ "$record_id" != "$alloc_id" || "$state" != "reserved" || "$marker" != "$runtime_marker" ]]; then
    _fleet_unlock
    return 1
  fi
  rm -f "$rec"
  _fleet_unlock
  return 0
}

fleet_acquire() {
  local opt_timeout="" opt_seat="" opt_port=""
  while (( $# )); do
    case "$1" in
      --json) shift ;;
      --timeout) opt_timeout="${2:-}"; shift 2 ;;
      --seat) opt_seat="${2:-}"; shift 2 ;;
      --port) opt_port="${2:-}"; shift 2 ;;
      *) _fleet_fail fleet_invalid_config "Unknown fleet acquire option: $1" ;;
    esac
  done
  _fleet_require_ready
  _fleet_config_validate

  if [[ -z "${LICENSE_KEY:-}" ]]; then
    _fleet_fail fleet_license_unavailable "Fleet operator license key is not configured. Run 'bbx certify' interactively once as the operator."
  fi

  if ! _fleet_valid_reap_seconds "$FLEET_ACQUIRE_REAP_GRACE_SECS"; then
    _fleet_fail fleet_invalid_config "FLEET_ACQUIRE_REAP_GRACE_SECS must be an integer from 0 to 86400."
  fi

  local timeout_secs="${FLEET_SESSION_TIMEOUT}"
  if [[ -n "$opt_timeout" ]]; then
    _fleet_valid_int "$opt_timeout" || _fleet_fail fleet_invalid_config "--timeout must be a nonnegative integer."
    timeout_secs="$opt_timeout"
  fi
  if [[ -n "$opt_port" && "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
    _fleet_fail fleet_invalid_config "--port cannot override subdomain routing (seat ports are preconfigured in nginx)."
  fi
  if ! _has_chrome; then
    _fleet_fail fleet_setup_failed "Chrome/Chromium is not installed on this machine."
  fi

  # ── Phase 1: reserve using records only. Port/process observation is
  #    outside the lock. Recovery runs once only when capacity appears
  #    exhausted, keeping the normal acquire path lightweight. ──
  if [[ -n "$opt_seat" ]]; then
    _fleet_valid_username "$opt_seat" || _fleet_fail fleet_invalid_config "Invalid --seat name."
    [[ -f "$(_fleet_seat_record_path "$opt_seat")" ]] || _fleet_fail fleet_invalid_config "Unknown seat '${opt_seat}'."
  fi
  local excluded_seats="" recovery_attempted=0 reserve_rc=0
  local alloc_id chosen chosen_rec main_port public_host now runtime_marker
  while :; do
    if _fleet_try_reserve "$opt_seat" "$opt_port" "$timeout_secs" "$excluded_seats"; then
      alloc_id="${_FLEET_RESERVATION[0]}"
      chosen="${_FLEET_RESERVATION[1]}"
      chosen_rec="${_FLEET_RESERVATION[2]}"
      main_port="${_FLEET_RESERVATION[3]}"
      public_host="${_FLEET_RESERVATION[4]}"
      now="${_FLEET_RESERVATION[5]}"
      runtime_marker="${_FLEET_RESERVATION[6]}"
      if _fleet_port_set_free "$main_port"; then
        break
      fi
      _fleet_warn "Seat ${chosen}: port set around ${main_port} is busy; skipping."
      if ! _fleet_rollback_reservation "$alloc_id" "$runtime_marker"; then
        _fleet_fail fleet_state_inconsistent "Reservation ${alloc_id} changed before busy-port rollback."
      fi
      excluded_seats+=" ${chosen}"
      continue
    else
      reserve_rc=$?
    fi

    (( reserve_rc == 10 )) \
      || _fleet_fail fleet_state_inconsistent "Fleet reservation failed unexpectedly."
    if (( ! recovery_attempted )); then
      recovery_attempted=1
      if ! _fleet_reap_once "$FLEET_ACQUIRE_REAP_GRACE_SECS" 0 "acquire"; then
        _fleet_warn "Acquire-time recovery encountered an error; retrying the current Fleet state once."
      fi
      continue
    fi
    if [[ -n "$opt_port" ]]; then
      _fleet_fail fleet_port_exhausted "No eligible free seat with a usable port set is available."
    fi
    _fleet_fail fleet_exhausted "No locally available Fleet seats remain."
  done

  # ── Phase 2 (unlocked): delegated lifecycle on the reserved seat. ──
  local rollback_reason="" rollback_code=""
  _fleet_enter_target "$chosen"
  _fleet_apply_defaults_env

  # Stop any stale runtime attributable to this free managed seat.
  if sudo -n pgrep -u "$chosen" -f 'browserbox|bbpro' >/dev/null 2>&1; then
    _fleet_info "Stopping stale runtime on ${chosen}..."
    _fleet_stop_seat_runtime
  fi
  sudo -n rm -f "$(_tu_config_dir)/login.link" 2>/dev/null || true

  local token scheme login_url=""
  token="$(openssl rand -hex 16)"
  scheme="https"
  [[ "$FLEET_BACKEND" == "http" ]] && scheme="http"

  local -a setup_args=(--port "$main_port" --token "$token" --backend "$FLEET_BACKEND")
  local seat_hostname="$public_host"
  if [[ "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
    setup_args+=(--zeta)
    seat_hostname="$FLEET_DOMAIN"
  fi

  _tu_ensure_config_dir
  if [[ -z "$rollback_reason" ]] && ! _fleet_ensure_managed_agreement; then
    rollback_reason="Could not install the managed BrowserBox agreement for seat ${chosen}."
    rollback_code="fleet_setup_failed"
  fi
  if [[ -z "$rollback_reason" ]]; then
    _fleet_info "[${chosen}] Running delegated setup (port ${main_port})..."
    local setup_log setup_diagnostic=""
    setup_log="$(mktemp "${TMPDIR:-/tmp}/bbx-fleet-setup-log-XXXXXX")"
    chmod 600 "$setup_log"
    if ! BBX_HOSTNAME="$seat_hostname" BBX_NONINTERACTIVE=true _tu_run setup_bbpro "${setup_args[@]}" >"$setup_log" 2>&1; then
      setup_diagnostic="$(_fleet_write_setup_diagnostic "$setup_log" "$chosen")"
      rollback_reason="Delegated BrowserBox setup failed for seat ${chosen}. See ${setup_diagnostic}."
      rollback_code="fleet_setup_failed"
      _fleet_warn "Delegated setup output saved with secrets redacted: ${setup_diagnostic}"
    else
      rm -f "${FLEET_DIR}/diagnostics/${chosen}-setup.log"
    fi
    rm -f "$setup_log"
  fi

  if [[ -z "$rollback_reason" && "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
    if ! _fleet_write_seat_hostsenv "$chosen_rec" "$main_port"; then
      rollback_reason="Failed to write seat service-host map (hosts.env)."
      rollback_code="fleet_setup_failed"
    fi
  fi

  if [[ -z "$rollback_reason" ]]; then
    _fleet_ensure_clean_slate
    local fleet_routing_env_file="${FLEET_DIR}/routing.env"
    local cf kf
    cf="$(_fleet_record_get "$fleet_routing_env_file" CERT_FILE 2>/dev/null || true)"
    kf="$(_fleet_record_get "$fleet_routing_env_file" KEY_FILE 2>/dev/null || true)"
    if [[ -n "$cf" && -n "$kf" ]]; then
      _fleet_install_seat_certs "$cf" "$kf" || true
    fi
  fi

  local alloc_rec_path
  alloc_rec_path="$(_fleet_alloc_path "$alloc_id")"

  if [[ -z "$rollback_reason" ]]; then
    _fleet_lock
    _fleet_record_update "$alloc_rec_path" "STATE=starting" "UPDATED_AT=$(_fleet_now)"
    _fleet_unlock
    local run_rc=0 run_detail=""
    BBX_HOSTNAME="$seat_hostname" BBX_NONINTERACTIVE=true _fleet_delegated_run run_detail || run_rc=$?
    if (( run_rc == 2 )); then
      rollback_reason="License certification failed for seat ${chosen}. ${run_detail}"
      rollback_code="fleet_license_unavailable"
    elif (( run_rc != 0 )); then
      rollback_reason="BrowserBox failed to start for seat ${chosen}. ${run_detail}"
      rollback_code="fleet_start_failed"
    fi
  fi

  if [[ -z "$rollback_reason" ]]; then
    if ! wait_for_local_ready "$main_port" "$scheme" 90 >/dev/null 2>&1; then
      rollback_reason="BrowserBox did not become ready on port ${main_port}."
      rollback_code="fleet_start_failed"
    fi
  fi

  if [[ -z "$rollback_reason" ]]; then
    if [[ "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
      login_url="https://${public_host}/login?token=${token}"
    else
      login_url="${scheme}://${public_host}:${main_port}/login?token=${token}"
    fi
    printf '%s\n' "$login_url" | sudo -n -u "$chosen" tee "$(_tu_config_dir)/login.link" >/dev/null 2>&1 || true
    _fleet_info "Verifying public login URL..."
    if ! _fleet_probe_public_url "$login_url" "$public_host" "$FLEET_ROUTING_MODE" "$main_port"; then
      rollback_reason="Public login URL did not respond for seat ${chosen}."
      rollback_code="fleet_public_route_failed"
    fi
  fi

  if [[ -n "$rollback_reason" ]]; then
    _fleet_warn "Acquire failed: ${rollback_reason} Rolling back."
    _fleet_stop_seat_runtime
    local wiped=0
    _fleet_wipe_seat_profile && wiped=1
    _fleet_exit_target
    _fleet_lock
    if (( wiped )); then
      rm -f "$alloc_rec_path"
    else
      _fleet_record_update "$alloc_rec_path" "STATE=failed" "UPDATED_AT=$(_fleet_now)"
    fi
    _fleet_unlock
    _fleet_fail "${rollback_code:-fleet_start_failed}" "$rollback_reason"
  fi

  _fleet_exit_target

  # ── Phase 3 (locked): confirm the reservation is still ours, mark running. ──
  _fleet_lock
  local check_id
  check_id="$(_fleet_record_get "$alloc_rec_path" ALLOCATION_ID 2>/dev/null || true)"
  if [[ "$check_id" != "$alloc_id" ]]; then
    _fleet_unlock
    _fleet_enter_target "$chosen"
    _fleet_stop_seat_runtime
    _fleet_wipe_seat_profile || true
    _fleet_exit_target
    _fleet_fail fleet_state_inconsistent "Reservation for ${alloc_id} disappeared during startup."
  fi
  _fleet_record_update "$alloc_rec_path" \
    "STATE=running" \
    "UPDATED_AT=$(_fleet_now)" \
    "LOGIN_URL=${login_url}"
  _fleet_unlock

  if (( FLEET_JSON )); then
    if [[ "$FLEET_JSON_SCHEMA" == "2" ]]; then
      local acquire_health allocation_json
      acquire_health="$(_fleet_alloc_health "$chosen" "$main_port")"
      allocation_json="$(_fleet_allocation_json_v2 "$alloc_rec_path" "$acquire_health")"
      _fleet_json_ok "\"allocation\":${allocation_json}"
    else
      _fleet_json_ok "\"allocation_id\":\"${alloc_id}\",\"state\":\"running\",\"login_url\":\"$(_fleet_json_escape "$login_url")\",\"created_at\":\"${now}\",\"timeout_seconds\":${timeout_secs},\"runtime\":{\"seat\":\"${chosen}\",\"main_port\":${main_port}}"
    fi
  else
    printf '%b\n' "${GREEN}Allocation ready.${NC}" >&2
    draw_box "Login Link: ${login_url}" >&2
    printf '  Allocation ID: %s\n  Seat: %s (port %s)\n' "$alloc_id" "$chosen" "$main_port" >&2
    printf '  Release with: bbx fleet release %s\n' "$alloc_id" >&2
  fi
}

# ── fleet restart ───────────────────────────────────────────────────
# Restart active seats one at a time after an upgrade. Keeps the seat user,
# hostname, ports, login token, login link and browser profile. The operator
# supplies the licence through the environment exactly as acquire does, so no
# licence file is left in the seat home. BBX_CLEAN_SLATE is switched off in the
# seat's test.env for this start only; the stored bytes are put back afterwards.
_fleet_restart_seat() {
  local alloc_id="$1" seat rec port host login_url scheme te link
  rec="$(_fleet_alloc_path "$alloc_id")"
  seat="$(_fleet_record_get "$rec" SEAT_NAME 2>/dev/null || true)"
  port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
  host="$(_fleet_record_get "$rec" PUBLIC_HOSTNAME 2>/dev/null || true)"
  login_url="$(_fleet_record_get "$rec" LOGIN_URL 2>/dev/null || true)"
  scheme="https"; [[ "$FLEET_BACKEND" == "http" ]] && scheme="http"
  _fleet_enter_target "$seat"
  _fleet_apply_defaults_env
  te="$(_tu_config_dir)/test.env"
  link="$(_tu_config_dir)/login.link"
  local te_saved link_saved="" fail=""
  te_saved="$(sudo -n cat "$te" 2>/dev/null; printf x)"; te_saved="${te_saved%x}"
  [[ -n "$te_saved" ]] || fail="settings file test.env is missing"
  link_saved="$(sudo -n cat "$link" 2>/dev/null || true)"
  if [[ -z "$fail" ]]; then
    _fleet_info "[${seat}] Restarting (port ${port})..."
    _fleet_stop_seat_runtime keep-link
    # Clean slate off for this start only; restored below.
    printf '%s' "$te_saved" | sed 's/^export BBX_CLEAN_SLATE="true"$/export BBX_CLEAN_SLATE="false"/' \
      | sudo -n -u "$seat" tee "$te" >/dev/null || fail="could not prepare settings"
  fi
  local run_rc=0 run_detail=""
  if [[ -z "$fail" ]]; then
    local seat_hostname="$host"
    [[ "$FLEET_ROUTING_MODE" == "subdomain" ]] && seat_hostname="$FLEET_DOMAIN"
    BBX_HOSTNAME="$seat_hostname" BBX_NONINTERACTIVE=true _fleet_delegated_run run_detail || run_rc=$?
    if (( run_rc != 0 )); then
      fail="start failed. ${run_detail}"
    elif ! wait_for_local_ready "$port" "$scheme" 90 >/dev/null 2>&1; then
      fail="it did not answer on port ${port} within 90 seconds"
    fi
  fi
  # Put the stored settings and the login link back exactly as they were.
  if [[ -n "$te_saved" ]]; then
    printf '%s' "$te_saved" | sudo -n -u "$seat" tee "$te" >/dev/null 2>&1 || _fleet_warn "[${seat}] could not restore test.env"
  fi
  if [[ -n "$link_saved" ]]; then
    printf '%s\n' "$link_saved" | sudo -n -u "$seat" tee "$link" >/dev/null 2>&1 || true
  elif [[ -n "$login_url" ]]; then
    printf '%s\n' "$login_url" | sudo -n -u "$seat" tee "$link" >/dev/null 2>&1 || true
  fi
  if [[ -z "$fail" && -n "$login_url" ]] && ! _fleet_probe_public_url "$login_url" "$host" "$FLEET_ROUTING_MODE" "$port"; then
    fail="its login URL did not respond"
  fi
  _fleet_exit_target
  if [[ -n "$fail" ]]; then
    _fleet_fail fleet_restart_failed "Seat ${seat} did not come back: ${fail}. Seats after it were not restarted."
  fi
  _fleet_info "[${seat}] Back and answering."
}

fleet_restart() {
  local target="" all=0
  while (( $# )); do
    case "$1" in
      --json) shift ;;
      --all) all=1; shift ;;
      -*) _fleet_fail fleet_invalid_config "Unknown fleet restart option: $1" ;;
      *) [[ -z "$target" ]] && target="$1" || _fleet_fail fleet_invalid_config "Unexpected extra argument: $1"; shift ;;
    esac
  done
  if (( all )) && [[ -n "$target" ]]; then
    _fleet_fail fleet_invalid_config "Give a seat name or --all, not both."
  fi
  if (( ! all )) && [[ -z "$target" ]]; then
    _fleet_fail fleet_invalid_config "Usage: bbx fleet restart [SEAT|--all]"
  fi
  _fleet_require_ready
  _fleet_config_validate
  if [[ -z "${LICENSE_KEY:-}" ]]; then
    _fleet_fail fleet_license_unavailable "Fleet operator license key is not configured. Run 'bbx certify' interactively once as the operator."
  fi
  local -a ids=()
  local id seat state restarted=0
  if [[ -n "$target" ]]; then
    _fleet_valid_username "$target" || _fleet_fail fleet_invalid_config "Invalid seat name."
    [[ -f "$(_fleet_seat_record_path "$target")" ]] || _fleet_fail fleet_invalid_config "Unknown seat '${target}'."
    if id="$(_fleet_alloc_for_seat "$target")"; then ids+=("$id"); else
      _fleet_info "Seat ${target} is not in use; left alone."
    fi
  else
    # Seat-name order, so a run is predictable and a stop names the seat it stopped at.
    while IFS= read -r id; do
      [[ -n "$id" ]] && ids+=("$id")
    done < <(for id in $(_fleet_alloc_list); do
      printf '%s %s\n' "$(_fleet_record_get "$(_fleet_alloc_path "$id")" SEAT_NAME 2>/dev/null || true)" "$id"
    done | sort | awk '{print $2}')
  fi
  for id in "${ids[@]}"; do
    state="$(_fleet_record_get "$(_fleet_alloc_path "$id")" STATE 2>/dev/null || true)"
    seat="$(_fleet_record_get "$(_fleet_alloc_path "$id")" SEAT_NAME 2>/dev/null || true)"
    if [[ "$state" != "running" ]]; then
      _fleet_info "Seat ${seat:-?} is ${state:-unknown}, not running; left alone."
      continue
    fi
    _fleet_restart_seat "$id"
    restarted=$((restarted + 1))
  done
  if (( FLEET_JSON )); then
    _fleet_json_ok "\"restarted\":${restarted}"
  else
    printf '%b\n' "${GREEN}Restarted ${restarted} seat(s).${NC}" >&2
  fi
}

# ── fleet release ───────────────────────────────────────────────────

# Canonical allocation release primitive. Manual release, reconciliation,
# and automatic reaping all route through this function.
#
# Return codes:
#   0  released
#   10 already absent
#   11 release already in progress
#   12 allocation changed or recovered before automatic release
_fleet_release_allocation() {
  local alloc_id="$1"
  local force="${2:-0}"
  local expected_marker="${3:-}"
  local require_down="${4:-false}"
  local expected_user="${5:-}"
  local expected_port="${6:-}"
  local expected_state="${7:-}"
  local rec user main_port state record_id runtime_marker health
  FLEET_RELEASED_SEAT=""
  FLEET_RELEASE_NOTE=""
  rec="$(_fleet_alloc_path "$alloc_id")"

  _fleet_lock
  if [[ ! -f "$rec" ]]; then
    _fleet_unlock
    FLEET_RELEASE_NOTE="already released"
    return 10
  fi
  record_id="$(_fleet_record_get "$rec" ALLOCATION_ID 2>/dev/null || true)"
  user="$(_fleet_record_get "$rec" LINUX_USER 2>/dev/null || true)"
  main_port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
  state="$(_fleet_record_get "$rec" STATE 2>/dev/null || true)"
  runtime_marker="$(_fleet_record_get "$rec" RUNTIME_MARKER 2>/dev/null || true)"
  if [[ "$record_id" != "$alloc_id" || -z "$user" || -z "$main_port" || -z "$state" ]]; then
    if (( force )); then
      mv -f "$rec" "${FLEET_DIR}/diagnostics/$(basename "$rec").corrupt" 2>/dev/null || rm -f "$rec"
      _fleet_unlock
      _fleet_fail fleet_state_inconsistent "Allocation record was corrupt; quarantined (--force)."
    fi
    _fleet_unlock
    _fleet_fail fleet_state_inconsistent "Allocation record for ${alloc_id} is corrupt. Re-run with --force to quarantine it."
  fi
  if [[ -n "$expected_marker" && "$runtime_marker" != "$expected_marker" ]]; then
    _fleet_unlock
    FLEET_RELEASE_NOTE="allocation changed before release"
    return 12
  fi
  if [[ -n "$expected_user" && "$user" != "$expected_user" ]] \
     || [[ -n "$expected_port" && "$main_port" != "$expected_port" ]]; then
    _fleet_unlock
    FLEET_RELEASE_NOTE="allocation target changed before release"
    return 12
  fi
  if [[ -n "$expected_state" && "$state" != "$expected_state" ]]; then
    _fleet_unlock
    FLEET_RELEASE_NOTE="allocation state changed before release"
    return 12
  fi
  if [[ "$state" == "releasing" && "$expected_state" != "releasing" ]] && (( ! force )); then
    _fleet_unlock
    FLEET_RELEASE_NOTE="release already in progress"
    return 11
  fi
  if [[ "$require_down" == "true" ]]; then
    case "$state" in
      reserved|starting|running|releasing) ;;
      *)
        _fleet_unlock
        FLEET_RELEASE_NOTE="allocation state changed before automatic release"
        return 12
        ;;
    esac
    health="$(_fleet_alloc_health "$user" "$main_port")"
    if [[ "$health" != "down" ]]; then
      _fleet_unlock
      FLEET_RELEASE_NOTE="runtime recovered before automatic release"
      return 12
    fi
  fi
  _fleet_record_update "$rec" "STATE=releasing" "UPDATED_AT=$(_fleet_now)"
  _fleet_unlock

  # Delegated stop + clean-slate cleanup (validates the recorded user
  # against the configured seat range before any destructive action).
  _fleet_enter_target "$user"
  _fleet_stop_seat_runtime
  local wiped=0
  _fleet_wipe_seat_profile && wiped=1
  _fleet_exit_target

  local ports_free=1 p
  for p in $(_fleet_port_set "$main_port"); do
    if _fleet_port_listening "$p"; then ports_free=0; break; fi
  done

  if (( ! wiped )) && (( ! force )); then
    _fleet_lock
    [[ -f "$rec" ]] && _fleet_record_update "$rec" "STATE=failed" "UPDATED_AT=$(_fleet_now)"
    _fleet_unlock
    _fleet_fail fleet_release_failed "Could not verify clean-slate profile removal for seat ${user}. Investigate, then re-run with --force."
  fi
  if (( ! ports_free )) && (( ! force )); then
    _fleet_lock
    [[ -f "$rec" ]] && _fleet_record_update "$rec" "STATE=failed" "UPDATED_AT=$(_fleet_now)"
    _fleet_unlock
    _fleet_fail fleet_release_failed "Ports for seat ${user} are still in use after stop. Investigate, then re-run with --force."
  fi

  _fleet_lock
  if [[ -f "$rec" ]]; then
    record_id="$(_fleet_record_get "$rec" ALLOCATION_ID 2>/dev/null || true)"
    user="$(_fleet_record_get "$rec" LINUX_USER 2>/dev/null || true)"
    main_port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
    runtime_marker="$(_fleet_record_get "$rec" RUNTIME_MARKER 2>/dev/null || true)"
    state="$(_fleet_record_get "$rec" STATE 2>/dev/null || true)"
    if [[ "$record_id" != "$alloc_id" || "$state" != "releasing" \
       || ( -n "$expected_marker" && "$runtime_marker" != "$expected_marker" ) \
       || ( -n "$expected_user" && "$user" != "$expected_user" ) \
       || ( -n "$expected_port" && "$main_port" != "$expected_port" ) ]]; then
      _fleet_unlock
      _fleet_fail fleet_state_inconsistent "Allocation ${alloc_id} changed while release cleanup was running."
    fi
  fi
  rm -f "$rec"
  _fleet_unlock

  FLEET_RELEASED_SEAT="$user"
  return 0
}

fleet_release() {
  local alloc_id="" force=0
  while (( $# )); do
    case "$1" in
      --json) shift ;;
      --force) force=1; shift ;;
      -*) _fleet_fail fleet_invalid_config "Unknown fleet release option: $1" ;;
      *) [[ -z "$alloc_id" ]] && alloc_id="$1" || _fleet_fail fleet_invalid_config "Unexpected extra argument: $1"; shift ;;
    esac
  done
  [[ -n "$alloc_id" ]] || _fleet_fail fleet_invalid_config "Usage: bbx fleet release <allocation-id> [--json] [--force]"
  _fleet_valid_alloc_id "$alloc_id" || _fleet_fail fleet_allocation_not_found "Malformed allocation ID '${alloc_id}'."
  _fleet_require_init

  local release_rc=0
  if _fleet_release_allocation "$alloc_id" "$force"; then
    release_rc=0
  else
    release_rc=$?
  fi
  case "$release_rc" in
    10|11)
      if (( FLEET_JSON )); then
        _fleet_json_ok "\"allocation_id\":\"${alloc_id}\",\"released\":false,\"note\":\"$(_fleet_json_escape "$FLEET_RELEASE_NOTE")\""
      else
        _fleet_info "Allocation ${alloc_id}: ${FLEET_RELEASE_NOTE}."
      fi
      return 0
      ;;
    0) ;;
    *) _fleet_fail fleet_release_failed "Could not release allocation ${alloc_id}." ;;
  esac

  if (( FLEET_JSON )); then
    _fleet_json_ok "\"allocation_id\":\"${alloc_id}\",\"released\":true,\"seat\":\"${FLEET_RELEASED_SEAT}\""
  else
    printf '%b\n' "${GREEN}Released allocation ${alloc_id} (seat ${FLEET_RELEASED_SEAT} returned to pool).${NC}" >&2
  fi
}
# ── fleet list ──────────────────────────────────────────────────────

# Health of one allocation: "running" if main port listening and seat
# has BrowserBox processes, else "down"/"partial".
_fleet_alloc_health() {
  local user="$1" main_port="$2"
  local listening=0 procs=0 process_rc=0
  _fleet_port_listening "$main_port" && listening=1
  if _fleet_user_runtime_alive "$user"; then
    procs=1
  else
    process_rc=$?
    if (( process_rc > 1 )); then
      printf 'unknown'
      return
    fi
  fi
  if (( listening && procs )); then printf 'healthy'
  elif (( listening || procs )); then printf 'partial'
  else printf 'down'; fi
}

# Snapshot reclaimable allocation identity under the lock, then perform
# every process/socket observation outside it. The release primitive does
# the authoritative locked identity/state/health revalidation later.
_fleet_reap_candidates() {
  local id rec state seat port marker updated health age now_epoch row
  local -a snapshots=()
  _fleet_lock
  while IFS= read -r id; do
    rec="$(_fleet_alloc_path "$id")"
    state="$(_fleet_record_get "$rec" STATE 2>/dev/null || true)"
    case "$state" in
      reserved|starting|running|releasing) ;;
      *) continue ;;
    esac
    seat="$(_fleet_record_get "$rec" SEAT_NAME 2>/dev/null || true)"
    port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
    marker="$(_fleet_record_get "$rec" RUNTIME_MARKER 2>/dev/null || true)"
    updated="$(_fleet_record_get "$rec" UPDATED_AT 2>/dev/null || true)"
    [[ -n "$seat" && -n "$port" && -n "$marker" ]] || continue
    snapshots+=("$id"$'\t'"$seat"$'\t'"$port"$'\t'"$marker"$'\t'"$state"$'\t'"$updated")
  done < <(_fleet_alloc_list)
  _fleet_unlock

  now_epoch="$(_fleet_epoch)"
  for row in "${snapshots[@]:-}"; do
    [[ -n "$row" ]] || continue
    IFS=$'\t' read -r id seat port marker state updated <<< "$row"
    if [[ "$state" != "running" ]]; then
      [[ -n "$updated" ]] || continue
      age=$(( now_epoch - $(_fleet_ts_to_epoch "$updated") ))
      (( age > FLEET_STALE_RESERVE_SECS )) || continue
    fi
    health="$(_fleet_alloc_health "$seat" "$port")"
    [[ "$health" == "down" ]] || continue
    printf '%s\t%s\t%s\t%s\t%s\n' "$id" "$seat" "$port" "$marker" "$state"
  done
}

# Confirm and release fully-down running or stale transitional allocations.
# Args: <grace-seconds> <emit-result:0|1> <source>
_fleet_reap_once() {
  local grace_secs="$1"
  local emit_result="${2:-1}"
  local source="${3:-manual}"
  _fleet_valid_reap_seconds "$grace_secs" \
    || _fleet_fail fleet_invalid_config "Reap grace must be an integer from 0 to 86400 seconds."
  _fleet_valid_log_detail_limit "$FLEET_MONITOR_FAILURE_DETAIL_LIMIT" \
    || _fleet_fail fleet_invalid_config "FLEET_MONITOR_FAILURE_DETAIL_LIMIT must be an integer from 0 to 100."

  local -a candidate_ids=() candidate_seats=() candidate_ports=() candidate_markers=() candidate_states=()
  local id seat port marker state
  while IFS=$'\t' read -r id seat port marker state; do
    [[ -n "$id" ]] || continue
    candidate_ids+=("$id")
    candidate_seats+=("$seat")
    candidate_ports+=("$port")
    candidate_markers+=("$marker")
    candidate_states+=("$state")
  done < <(_fleet_reap_candidates)

  local candidate_count="${#candidate_ids[@]}"
  local reaped=0 skipped=0 failed=0
  local failure_details=0 failure_details_suppressed=0
  local reaped_json="" first=1 release_rc idx

  if (( candidate_count > 0 && grace_secs > 0 )); then
    local grace_deadline grace_now grace_remaining
    grace_deadline=$(( $(_fleet_epoch) + grace_secs ))
    while :; do
      if [[ "$source" == "monitor" ]] && (( ! _FLEET_MONITOR_RUNNING )); then
        _fleet_info "Fleet monitor pass cancelled during confirmation: candidates=${candidate_count}, no allocations released."
        return 0
      fi
      grace_now="$(_fleet_epoch)"
      (( grace_now >= grace_deadline )) && break
      grace_remaining=$(( grace_deadline - grace_now ))
      sleep "$grace_remaining" || true
    done
  fi

  for idx in "${!candidate_ids[@]}"; do
    id="${candidate_ids[$idx]}"
    seat="${candidate_seats[$idx]}"
    marker="${candidate_markers[$idx]}"
    state="${candidate_states[$idx]}"
    if (
      FLEET_JSON=0
      _fleet_release_allocation \
        "$id" \
        0 \
        "$marker" \
        true \
        "$seat" \
        "${candidate_ports[$idx]}" \
        "$state"
    ); then
      release_rc=0
    else
      release_rc=$?
    fi
    case "$release_rc" in
      0)
        reaped=$((reaped + 1))
        (( first )) || reaped_json+=","
        first=0
        reaped_json+="\"${id}\""
        ;;
      10|11|12)
        skipped=$((skipped + 1))
        ;;
      *)
        failed=$((failed + 1))
        if (( failure_details < FLEET_MONITOR_FAILURE_DETAIL_LIMIT )); then
          _fleet_warn "Automatic release failed for ${id}; the allocation remains unavailable pending operator review."
          failure_details=$((failure_details + 1))
        else
          failure_details_suppressed=$((failure_details_suppressed + 1))
        fi
        ;;
    esac
  done

  if (( failure_details_suppressed > 0 )); then
    _fleet_warn "Suppressed ${failure_details_suppressed} additional automatic-release failure detail(s) in this pass."
  fi

  if (( emit_result )); then
    if (( FLEET_JSON )); then
      local ok=true
      (( failed > 0 )) && ok=false
      _fleet_json_response "$ok" "\"source\":\"$(_fleet_json_escape "$source")\",\"candidates\":${candidate_count},\"reaped\":${reaped},\"skipped\":${skipped},\"failed\":${failed},\"allocation_ids\":[${reaped_json}]"
    else
      printf 'Fleet reap: %s candidate(s), %s released, %s skipped, %s failed.\n' \
        "$candidate_count" "$reaped" "$skipped" "$failed" >&2
    fi
  elif (( candidate_count > 0 )); then
    _fleet_info "Fleet reap source=${source}: candidates=${candidate_count}, released=${reaped}, skipped=${skipped}, failed=${failed}."
  fi

  (( failed == 0 ))
}

fleet_reap() {
  local grace_secs="$FLEET_REAP_GRACE_SECS"
  while (( $# )); do
    case "$1" in
      --json) shift ;;
      --grace) grace_secs="${2:-}"; shift 2 ;;
      *) _fleet_fail fleet_invalid_config "Unknown fleet reap option: $1" ;;
    esac
  done
  _fleet_require_init
  _fleet_reap_once "$grace_secs" 1 "reap"
}

fleet_monitor() {
  local interval_secs="$FLEET_REAP_INTERVAL_SECS"
  local grace_secs="$FLEET_REAP_GRACE_SECS"
  while (( $# )); do
    case "$1" in
      --interval) interval_secs="${2:-}"; shift 2 ;;
      --grace) grace_secs="${2:-}"; shift 2 ;;
      --json) _fleet_fail fleet_invalid_config "fleet monitor is a streaming command and does not support --json." ;;
      *) _fleet_fail fleet_invalid_config "Unknown fleet monitor option: $1" ;;
    esac
  done
  _fleet_require_init
  _fleet_valid_reap_seconds "$interval_secs" && (( interval_secs > 0 )) \
    || _fleet_fail fleet_invalid_config "Monitor interval must be an integer from 1 to 86400 seconds."
  _fleet_valid_reap_seconds "$grace_secs" \
    || _fleet_fail fleet_invalid_config "Monitor grace must be an integer from 0 to 86400 seconds."
  _fleet_valid_reap_seconds "$FLEET_MONITOR_MAX_BACKOFF_SECS" \
    && (( FLEET_MONITOR_MAX_BACKOFF_SECS > 0 )) \
    || _fleet_fail fleet_invalid_config "FLEET_MONITOR_MAX_BACKOFF_SECS must be an integer from 1 to 86400."
  _fleet_valid_log_detail_limit "$FLEET_MONITOR_FAILURE_DETAIL_LIMIT" \
    || _fleet_fail fleet_invalid_config "FLEET_MONITOR_FAILURE_DETAIL_LIMIT must be an integer from 0 to 100."

  _FLEET_MONITOR_RUNNING=1
  trap '_FLEET_MONITOR_RUNNING=0' INT TERM HUP
  local max_backoff="$FLEET_MONITOR_MAX_BACKOFF_SECS"
  (( max_backoff < interval_secs )) && max_backoff="$interval_secs"
  local retry_delay="$interval_secs" failure_streak=0
  _fleet_info "Monitoring Fleet allocations (interval ${interval_secs}s, down grace ${grace_secs}s, max error backoff ${max_backoff}s)."
  while (( _FLEET_MONITOR_RUNNING )); do
    if _fleet_reap_once "$grace_secs" 0 "monitor"; then
      if (( failure_streak > 0 )); then
        _fleet_info "Fleet monitor recovered after ${failure_streak} failed pass(es)."
      fi
      failure_streak=0
      retry_delay="$interval_secs"
    else
      failure_streak=$((failure_streak + 1))
      retry_delay=$((retry_delay * 2))
      (( retry_delay > max_backoff )) && retry_delay="$max_backoff"
      _fleet_warn "Fleet monitor pass failed (streak ${failure_streak}); retrying in ${retry_delay}s."
    fi
    (( _FLEET_MONITOR_RUNNING )) || break
    sleep "$retry_delay" || true
  done
  trap - INT TERM HUP
  _FLEET_MONITOR_RUNNING=0
  _fleet_info "Fleet monitor stopped."
}

_fleet_age_of() {
  local ts="$1" now epoch
  now="$(_fleet_epoch)"
  epoch="$(_fleet_ts_to_epoch "$ts")"
  if (( epoch == 0 )); then printf '?'; return; fi
  local s=$(( now - epoch ))
  if (( s < 120 )); then printf '%ss' "$s"
  elif (( s < 7200 )); then printf '%sm' "$((s/60))"
  else printf '%sh' "$((s/3600))"; fi
}

fleet_list() {
  local show_all=0
  while (( $# )); do
    case "$1" in
      --json) shift ;;
      --all) show_all=1; shift ;;
      *) _fleet_fail fleet_invalid_config "Unknown fleet list option: $1" ;;
    esac
  done
  _fleet_require_init

  local id rec state seat host port created health login_url
  local json_items="" first=1
  local -a rows=()
  while IFS= read -r id; do
    rec="$(_fleet_alloc_path "$id")"
    state="$(_fleet_record_get "$rec" STATE 2>/dev/null || echo '?')"
    if (( ! show_all )) && [[ "$state" == "failed" ]]; then continue; fi
    seat="$(_fleet_record_get "$rec" SEAT_NAME 2>/dev/null || echo '?')"
    host="$(_fleet_record_get "$rec" PUBLIC_HOSTNAME 2>/dev/null || echo '?')"
    port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || echo 0)"
    created="$(_fleet_record_get "$rec" CREATED_AT 2>/dev/null || echo '')"
    login_url="$(_fleet_record_get "$rec" LOGIN_URL 2>/dev/null || echo '')"
    health="down"
    [[ "$seat" != "?" && "$port" != 0 ]] && health="$(_fleet_alloc_health "$seat" "$port")"
    rows+=("$(printf '%s\t%s\t%s\t%s\t%s\t%s\t%s' "$id" "$state" "$(_fleet_age_of "$created")" "$seat" "$host" "$port" "$health")")
    if (( FLEET_JSON )); then
      (( first )) || json_items+=","
      first=0
      # login_url is included in privileged JSON mode only — never in
      # the human table.
      if [[ "$FLEET_JSON_SCHEMA" == "2" ]]; then
        json_items+="$(_fleet_allocation_json_v2 "$rec" "$health")"
      else
        json_items+="{\"allocation_id\":\"${id}\",\"state\":\"${state}\",\"created_at\":\"${created}\",\"seat\":\"$(_fleet_json_escape "$seat")\",\"public_hostname\":\"$(_fleet_json_escape "$host")\",\"main_port\":${port:-0},\"health\":\"${health}\",\"login_url\":\"$(_fleet_json_escape "$login_url")\"}"
      fi
    fi
  done < <(_fleet_alloc_list)

  if (( FLEET_JSON )); then
    _fleet_json_ok "\"allocations\":[${json_items}]"
  else
    {
      printf '%-38s %-10s %-5s %-14s %-30s %-6s %s\n' "ALLOCATION" "STATE" "AGE" "SEAT" "PUBLIC HOSTNAME" "PORT" "HEALTH"
      local row
      for row in "${rows[@]:-}"; do
        [[ -n "$row" ]] || continue
        IFS=$'\t' read -r id state created seat host port health <<< "$row"
        printf '%-38s %-10s %-5s %-14s %-30s %-6s %s\n' "$id" "$state" "$created" "$seat" "$host" "$port" "$health"
      done
      (( ${#rows[@]} == 0 )) && printf '(no active allocations)\n'
    } >&2
  fi
}

# ── fleet status ────────────────────────────────────────────────────

_fleet_vacancy_advisory() {
  # Advisory license-vacancy snapshot; never authoritative, never fatal.
  [[ -n "${LICENSE_KEY:-}" ]] || { printf 'unavailable'; return; }
  command -v jq >/dev/null 2>&1 || { printf 'unavailable'; return; }
  local resp free
  resp="$(_bbx_license_request '/v1/occupancy' GET 2>/dev/null || true)"
  free="$(printf '%s' "$resp" | jq -r '.occupancy.totals.freeNow // empty' 2>/dev/null || true)"
  if [[ "$free" =~ ^[0-9]+$ ]]; then printf '%s' "$free"; else printf 'unavailable'; fi
}

fleet_status() {
  local target_id=""
  while (( $# )); do
    case "$1" in
      --json) shift ;;
      -*) _fleet_fail fleet_invalid_config "Unknown fleet status option: $1" ;;
      *) [[ -z "$target_id" ]] && target_id="$1" || _fleet_fail fleet_invalid_config "Unexpected extra argument: $1"; shift ;;
    esac
  done
  _fleet_require_init

  if [[ -n "$target_id" ]]; then
    _fleet_valid_alloc_id "$target_id" || _fleet_fail fleet_allocation_not_found "Malformed allocation ID."
    local rec="$(_fleet_alloc_path "$target_id")"
    [[ -f "$rec" ]] || _fleet_fail fleet_allocation_not_found "No allocation ${target_id}."
    local state seat port host login_url health has_link=false clean=false route_ok=false
    state="$(_fleet_record_get "$rec" STATE 2>/dev/null || echo '?')"
    seat="$(_fleet_record_get "$rec" SEAT_NAME 2>/dev/null || echo '')"
    port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || echo 0)"
    host="$(_fleet_record_get "$rec" PUBLIC_HOSTNAME 2>/dev/null || echo '')"
    login_url="$(_fleet_record_get "$rec" LOGIN_URL 2>/dev/null || echo '')"
    health="$(_fleet_alloc_health "$seat" "$port")"
    if [[ -n "$seat" ]]; then
      _fleet_enter_target "$seat"
      sudo -n test -f "$(_tu_config_dir)/login.link" 2>/dev/null && has_link=true
      sudo -n grep -q '^export BBX_CLEAN_SLATE="true"$' "$(_tu_config_dir)/test.env" 2>/dev/null && clean=true
      _fleet_exit_target
    fi
    if [[ -n "$login_url" ]] && _fleet_probe_public_url "$login_url" "$host" "$FLEET_ROUTING_MODE" "$port"; then
      route_ok=true
    fi
    if (( FLEET_JSON )); then
      if [[ "$FLEET_JSON_SCHEMA" == "2" ]]; then
        local diagnostics allocation_json
        diagnostics="$(_fj_bool login_link_present "$has_link"),$(_fj_bool clean_slate "$clean"),$(_fj_bool public_route_ok "$route_ok")"
        allocation_json="$(_fleet_allocation_json_v2 "$rec" "$health" "$diagnostics")"
        _fleet_json_ok "\"allocation\":${allocation_json}"
      else
        _fleet_json_ok "\"allocation_id\":\"${target_id}\",\"state\":\"${state}\",\"seat\":\"$(_fleet_json_escape "$seat")\",\"main_port\":${port:-0},\"public_hostname\":\"$(_fleet_json_escape "$host")\",\"health\":\"${health}\",\"login_link_present\":${has_link},\"clean_slate\":${clean},\"public_route_ok\":${route_ok}"
      fi
    else
      {
        printf 'Allocation:      %s\n' "$target_id"
        printf 'State:           %s\n' "$state"
        printf 'Seat:            %s (port %s)\n' "$seat" "$port"
        printf 'Public hostname: %s\n' "$host"
        printf 'Runtime health:  %s\n' "$health"
        printf 'Login link file: %s\n' "$has_link"
        printf 'Clean slate:     %s\n' "$clean"
        printf 'Public route OK: %s\n' "$route_ok"
      } >&2
    fi
    return 0
  fi

  local total=0 eligible=0 active=0 running=0 starting=0 failed=0 down=0 partial=0 unknown=0
  local seat rec id state port health
  while IFS= read -r seat; do
    total=$((total + 1))
    rec="$(_fleet_seat_record_path "$seat")"
    [[ "$(_fleet_record_get "$rec" ELIGIBLE 2>/dev/null)" == "true" ]] && eligible=$((eligible + 1))
  done < <(_fleet_seat_list)
  while IFS= read -r id; do
    rec="$(_fleet_alloc_path "$id")"
    state="$(_fleet_record_get "$rec" STATE 2>/dev/null || echo failed)"
    case "$state" in
      running)
        running=$((running + 1))
        active=$((active + 1))
        seat="$(_fleet_record_get "$rec" SEAT_NAME 2>/dev/null || true)"
        port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
        if [[ -n "$seat" && -n "$port" ]]; then
          health="$(_fleet_alloc_health "$seat" "$port")"
          [[ "$health" == "down" ]] && down=$((down + 1))
          [[ "$health" == "partial" ]] && partial=$((partial + 1))
          [[ "$health" == "unknown" ]] && unknown=$((unknown + 1))
        fi
        ;;
      starting|reserved|releasing) starting=$((starting + 1)); active=$((active + 1)) ;;
      failed) failed=$((failed + 1)) ;;
    esac
  done < <(_fleet_alloc_list)
  local free=$(( eligible - active ))
  (( free < 0 )) && free=0

  local routing_env="${FLEET_DIR}/routing.env"
  local dns_valid nginx_applied cert_file cert_state="none"
  dns_valid="$(_fleet_record_get "$routing_env" DNS_VALID 2>/dev/null || echo false)"
  nginx_applied="$(_fleet_record_get "$routing_env" NGINX_APPLIED 2>/dev/null || echo false)"
  cert_file="$(_fleet_record_get "$routing_env" CERT_FILE 2>/dev/null || true)"
  if [[ -n "$cert_file" ]]; then
    if sudo -n openssl x509 -in "$cert_file" -noout -checkend 0 >/dev/null 2>&1; then
      cert_state="valid"
    else
      cert_state="expired"
    fi
  fi
  local nginx_state="inactive"
  if command -v nginx >/dev/null 2>&1 && sudo -n nginx -t >/dev/null 2>&1; then
    nginx_state="config-ok"
    sudo -n pgrep -x nginx >/dev/null 2>&1 && nginx_state="active"
  fi
  local vacancy
  load_config >/dev/null 2>&1 || true
  vacancy="$(_fleet_vacancy_advisory)"

  if (( FLEET_JSON )); then
    local vac_json="null"
    [[ "$vacancy" =~ ^[0-9]+$ ]] && vac_json="$vacancy"
    _fleet_json_ok "\"seats\":{\"configured\":${FLEET_SIZE},\"eligible\":${eligible},\"records\":${total}},\"allocations\":{\"active\":${active},\"running\":${running},\"down\":${down},\"partial\":${partial},\"unknown\":${unknown},\"starting\":${starting},\"failed\":${failed},\"locally_free\":${free}},\"routing\":{\"mode\":\"${FLEET_ROUTING_MODE}\",\"domain\":\"$(_fleet_json_escape "$FLEET_DOMAIN")\",\"subdomain_mode\":\"${FLEET_SUBDOMAIN_MODE}\",\"backend\":\"${FLEET_BACKEND}\",\"nginx\":\"${nginx_state}\",\"dns_valid\":${dns_valid},\"certificate\":\"${cert_state}\"},\"clean_slate\":${FLEET_CLEAN_SLATE},\"ports\":{\"start\":${FLEET_PORT_START},\"end\":${FLEET_PORT_END}},\"license_vacancy_advisory\":${vac_json}"
  else
    {
      printf 'Fleet status\n'
      printf '  Seats:        %s configured, %s eligible\n' "$FLEET_SIZE" "$eligible"
      printf '  Allocations:  %s active (%s running, %s starting/transitional), %s failed/stale\n' "$active" "$running" "$starting" "$failed"
      printf '  Runtime drift: %s down, %s partial, %s unknown (pending monitor/reconcile)\n' "$down" "$partial" "$unknown"
      printf '  Locally free: %s seats\n' "$free"
      printf '  Routing:      %s' "$FLEET_ROUTING_MODE"
      [[ "$FLEET_ROUTING_MODE" == "subdomain" ]] && printf ' (%s labels, domain %s)' "$FLEET_SUBDOMAIN_MODE" "$FLEET_DOMAIN"
      printf '\n'
      printf '  Nginx:        %s\n' "$nginx_state"
      printf '  DNS valid:    %s\n' "$dns_valid"
      printf '  Certificate:  %s\n' "$cert_state"
      printf '  Clean slate:  %s\n' "$FLEET_CLEAN_SLATE"
      printf '  Port range:   %s-%s\n' "$FLEET_PORT_START" "$FLEET_PORT_END"
      printf '  License vacancy (advisory): %s\n' "$vacancy"
      printf '\nNote: local free seats do not guarantee globally free license seats.\n'
    } >&2
  fi
}

# ── fleet reconcile ─────────────────────────────────────────────────

fleet_reconcile() {
  local fix=0
  while (( $# )); do
    case "$1" in
      --json) shift ;;
      --fix) fix=1; shift ;;
      *) _fleet_fail fleet_invalid_config "Unknown fleet reconcile option: $1" ;;
    esac
  done
  _fleet_require_init
  _fleet_lock 60

  local -a findings=()
  local -a release_ids=() release_markers=() release_forces=() release_seats=() release_ports=() release_states=()
  local id rec state seat port marker health user

  # Allocation state vs runtime.
  while IFS= read -r id; do
    rec="$(_fleet_alloc_path "$id")"
    state="$(_fleet_record_get "$rec" STATE 2>/dev/null || true)"
    seat="$(_fleet_record_get "$rec" SEAT_NAME 2>/dev/null || true)"
    port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
    marker="$(_fleet_record_get "$rec" RUNTIME_MARKER 2>/dev/null || true)"
    if [[ -z "$state" || -z "$seat" || -z "$port" ]]; then
      findings+=("corrupt-record ${id}")
      (( fix )) && { mv -f "$rec" "${FLEET_DIR}/diagnostics/$(basename "$rec").corrupt" 2>/dev/null || rm -f "$rec"; }
      continue
    fi
    health="$(_fleet_alloc_health "$seat" "$port")"
    case "$state" in
      starting)
        if [[ "$health" == "healthy" ]]; then
          findings+=("starting-but-healthy ${id}")
          (( fix )) && _fleet_record_update "$rec" "STATE=running" "UPDATED_AT=$(_fleet_now)"
        fi
        ;;
      running)
        if [[ "$health" == "down" ]]; then
          findings+=("running-but-dead ${id}")
          if (( fix )); then
            release_ids+=("$id")
            release_markers+=("$marker")
            release_forces+=(0)
            release_seats+=("$seat")
            release_ports+=("$port")
            release_states+=("$state")
          fi
        fi
        ;;
      releasing)
        if [[ "$health" == "down" ]]; then
          findings+=("stale-releasing ${id}")
          if (( fix )); then
            release_ids+=("$id")
            release_markers+=("$marker")
            release_forces+=(1)
            release_seats+=("$seat")
            release_ports+=("$port")
            release_states+=("$state")
          fi
        fi
        ;;
    esac
  done < <(_fleet_alloc_list)

  # Orphan runtimes: processes under managed users with no allocation.
  # Reported only — never killed automatically.
  while IFS= read -r seat; do
    user="$seat"
    if sudo -n pgrep -u "$user" -f 'browserbox|bbpro' >/dev/null 2>&1; then
      if ! _fleet_alloc_for_seat "$seat" >/dev/null 2>&1; then
        findings+=("orphan-runtime ${seat} (operator review required; not killed)")
      fi
    fi
    # Stale login.link on free seats.
    local home
    home="$(getent passwd "$seat" 2>/dev/null | cut -d: -f6)"
    if [[ "$home" == /*/"$seat" ]] && ! _fleet_alloc_for_seat "$seat" >/dev/null 2>&1; then
      if sudo -n test -f "${home}/.config/dosaygo/bbpro/login.link" 2>/dev/null; then
        findings+=("stale-login-link ${seat}")
        (( fix )) && sudo -n rm -f "${home}/.config/dosaygo/bbpro/login.link"
      fi
    fi
  done < <(_fleet_seat_list)

  # State hygiene: permissions and leftover temp files.
  local f
  for f in "${FLEET_DIR}/seats"/.rec.* "${FLEET_DIR}/allocations"/.rec.*; do
    [[ -e "$f" ]] || continue
    findings+=("incomplete-temp-file $(basename "$f")")
    (( fix )) && rm -f "$f"
  done
  local perms
  perms="$(stat -c '%a' "$FLEET_DIR" 2>/dev/null || echo 700)"
  if [[ "$perms" != "700" ]]; then
    findings+=("state-permission-drift ${FLEET_DIR} (${perms})")
    (( fix )) && chmod 700 "$FLEET_DIR"
  fi

  _fleet_unlock

  # Runtime cleanup is deliberately outside the reconciliation lock.
  # Route every repair through the same stop/profile-wipe release primitive.
  local idx release_rc
  for idx in "${!release_ids[@]}"; do
    id="${release_ids[$idx]}"
    if (
      FLEET_JSON=0
      _fleet_release_allocation \
        "$id" \
        "${release_forces[$idx]}" \
        "${release_markers[$idx]}" \
        true \
        "${release_seats[$idx]}" \
        "${release_ports[$idx]}" \
        "${release_states[$idx]}"
    ); then
      release_rc=0
    else
      release_rc=$?
    fi
    case "$release_rc" in
      0|10|11) ;;
      12) findings+=("release-skipped-changed-or-recovered ${id}") ;;
      *) findings+=("release-failed ${id}") ;;
    esac
  done

  local applied="report-only"
  (( fix )) && applied="fixes-applied"
  if (( FLEET_JSON )); then
    local items="" first=1 fnd
    for fnd in "${findings[@]:-}"; do
      [[ -n "$fnd" ]] || continue
      (( first )) || items+=","
      first=0
      items+="\"$(_fleet_json_escape "$fnd")\""
    done
    _fleet_json_ok "\"mode\":\"${applied}\",\"findings\":[${items}]"
  else
    {
      printf 'Fleet reconcile (%s): %s finding(s)\n' "$applied" "${#findings[@]}"
      local fnd
      for fnd in "${findings[@]:-}"; do
        [[ -n "$fnd" ]] && printf '  - %s\n' "$fnd"
      done
    } >&2
  fi
}

# ── fleet doctor ────────────────────────────────────────────────────

fleet_doctor() {
  while (( $# )); do
    case "$1" in
      --json) shift ;;
      *) _fleet_fail fleet_invalid_config "Unknown fleet doctor option: $1" ;;
    esac
  done

  local -a names=() states=() details=()
  local fails=0 warns=0
  _fd_check() { # <pass|warning|fail> <name> [detail]
    names+=("$2"); states+=("$1"); details+=("${3:-}")
    [[ "$1" == "fail" ]] && fails=$((fails + 1))
    [[ "$1" == "warning" ]] && warns=$((warns + 1))
    return 0
  }

  [[ "$(uname -s)" == "Linux" ]] && _fd_check pass "Linux supported" || _fd_check fail "Linux supported" "bbx fleet is Linux-only"
  if [[ "$EUID" -eq 0 ]] || sudo -n true 2>/dev/null; then _fd_check pass "Privileged operator"; else _fd_check fail "Privileged operator" "need root or an authenticated sudo session"; fi
  local tool
  for tool in flock getent pgrep pkill useradd; do
    command -v "$tool" >/dev/null 2>&1 && _fd_check pass "${tool} available" || _fd_check fail "${tool} available" "install it"
  done
  if command -v ss >/dev/null 2>&1 || command -v lsof >/dev/null 2>&1; then
    _fd_check pass "port-inspection tool (ss/lsof)"
  else
    _fd_check warning "port-inspection tool (ss/lsof)" "falling back to /dev/tcp probes"
  fi
  command -v browserbox >/dev/null 2>&1 && _fd_check pass "BrowserBox binary installed" || _fd_check fail "BrowserBox binary installed" "run the BrowserBox installer first"
  command -v setup_bbpro >/dev/null 2>&1 && _fd_check pass "Delegated lifecycle commands (setup_bbpro)" || _fd_check fail "Delegated lifecycle commands (setup_bbpro)" "BrowserBox install incomplete"
  _has_chrome && _fd_check pass "Chrome/Chromium present" || _fd_check warning "Chrome/Chromium present" "acquire will fail until a browser is installed"

  _fleet_set_dir
  if _fleet_dirs_ready; then
    _fd_check pass "Fleet initialized"
    _fleet_config_load
    local cfg_ok=1
    ( FLEET_JSON=0 _fleet_config_validate ) >/dev/null 2>&1 || cfg_ok=0
    (( cfg_ok )) && _fd_check pass "Fleet configuration valid" || _fd_check fail "Fleet configuration valid" "run bbx fleet init to repair"
    if (( cfg_ok )) && _fleet_routing_ready; then
      _fd_check pass "Fleet deployment ready for acquire"
    else
      _fd_check fail "Fleet deployment ready for acquire" "initialization did not complete; re-run fleet init with the original routing and certificate options"
    fi
    local perms
    perms="$(stat -c '%a' "$FLEET_DIR" 2>/dev/null || echo '?')"
    [[ "$perms" == "700" ]] && _fd_check pass "Fleet state permissions (0700)" || _fd_check warning "Fleet state permissions (0700)" "found ${perms}; run bbx fleet reconcile --fix"

    local present=0 missing=0 seat idx
    for (( idx=0; idx < FLEET_SIZE; idx++ )); do
      seat="$(_fleet_seat_name "$idx")"
      if id "$seat" >/dev/null 2>&1; then present=$((present + 1)); else missing=$((missing + 1)); fi
    done
    if (( missing == 0 )); then
      _fd_check pass "${present}/${FLEET_SIZE} managed users present"
    else
      _fd_check fail "${present}/${FLEET_SIZE} managed users present" "run bbx fleet init to create missing users"
    fi

    if command -v pipewire-pulse >/dev/null 2>&1; then
      if _fleet_pipewire_audio_configured; then
        _fd_check pass "PipeWire audio capture configuration installed"
      else
        _fd_check fail "PipeWire audio capture configuration installed" "run browserbox --install (normally performed by bbx update), then fleet init"
      fi
    fi

    if command -v loginctl >/dev/null 2>&1; then
      local linger_missing=0 linger_value
      for (( idx=0; idx < FLEET_SIZE; idx++ )); do
        seat="$(_fleet_seat_name "$idx")"
        id "$seat" >/dev/null 2>&1 || continue
        linger_value="$(loginctl show-user "$seat" -p Linger --value 2>/dev/null || true)"
        [[ "$linger_value" == "yes" ]] || linger_missing=$((linger_missing + 1))
      done
      if (( linger_missing == 0 )); then
        _fd_check pass "Managed seat sessions persist for audio"
      else
        _fd_check fail "Managed seat sessions persist for audio" "${linger_missing} seat user(s) need loginctl enable-linger; re-run fleet init"
      fi
    fi

    # Port-set collision audit across seat records.
    local -a mains=()
    local rec p q collision=0
    while IFS= read -r seat; do
      rec="$(_fleet_seat_record_path "$seat")"
      [[ "$(_fleet_record_get "$rec" ELIGIBLE 2>/dev/null)" == "true" ]] || continue
      p="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || true)"
      [[ -n "$p" ]] || continue
      for q in "${mains[@]:-}"; do
        [[ -n "$q" ]] || continue
        _fleet_port_sets_conflict "$p" "$q" && collision=1
      done
      mains+=("$p")
    done < <(_fleet_seat_list)
    (( collision )) && _fd_check fail "Seat port sets non-overlapping" "collision detected; re-run init" || _fd_check pass "Seat port sets non-overlapping"

    if [[ "$FLEET_ROUTING_MODE" == "subdomain" ]]; then
      command -v nginx >/dev/null 2>&1 && _fd_check pass "nginx available" || _fd_check fail "nginx available" "install nginx"
      if command -v nginx >/dev/null 2>&1; then
        if _fleet_nginx_paths && sudo -n test -f "$FLEET_NGINX_TARGET" 2>/dev/null; then
          _fd_check pass "Fleet nginx configuration installed"
          sudo -n nginx -t >/dev/null 2>&1 && _fd_check pass "nginx syntax valid" || _fd_check fail "nginx syntax valid" "nginx -t failed"
        else
          _fd_check fail "Fleet nginx configuration installed" "run bbx fleet routing apply"
        fi
      fi
      if command -v getenforce >/dev/null 2>&1 && [[ "$(getenforce 2>/dev/null || true)" == "Enforcing" ]]; then
        if command -v getsebool >/dev/null 2>&1 \
           && getsebool httpd_can_network_connect 2>/dev/null | grep -q -- '--> on'; then
          _fd_check pass "SELinux permits nginx backend connections"
        else
          _fd_check fail "SELinux permits nginx backend connections" "re-run fleet init or fleet routing apply"
        fi
      fi
      local routing_env="${FLEET_DIR}/routing.env" cert_file
      cert_file="$(_fleet_record_get "$routing_env" CERT_FILE 2>/dev/null || true)"
      if [[ -n "$cert_file" ]] && sudo -n test -r "$cert_file" 2>/dev/null; then
        if sudo -n openssl x509 -in "$cert_file" -noout -checkend 0 >/dev/null 2>&1; then
          if _fleet_cert_covers "$cert_file" "bbxfleetcheck.${FLEET_DOMAIN}"; then
            _fd_check pass "Wildcard certificate covers *.${FLEET_DOMAIN}"
          else
            _fd_check fail "Wildcard certificate covers *.${FLEET_DOMAIN}" "SAN mismatch"
          fi
        else
          _fd_check fail "Wildcard certificate valid" "expired"
        fi
      else
        _fd_check fail "Wildcard certificate configured" "run bbx fleet init with --cert-file/--key-file"
      fi
      if _fleet_is_local_domain "$FLEET_DOMAIN"; then
        _fd_check pass "Fleet domain DNS (local /etc/hosts mode)"
      else
        local dns_ok=1
        FLEET_DNS_VALID=false; FLEET_DNS_PROXIED=false
        _fleet_dns_validate "$FLEET_DOMAIN" "true" >/dev/null 2>&1 || dns_ok=0
        if (( dns_ok )); then
          if [[ "$FLEET_DNS_PROXIED" == "true" ]]; then
            _fd_check warning "Wildcard DNS resolves" "resolves, but not verifiably to this machine"
          else
            _fd_check pass "Wildcard DNS resolves to this machine"
          fi
        else
          _fd_check fail "Wildcard DNS resolves" "create *.${FLEET_DOMAIN} A record"
        fi
      fi
      # Representative public route probe against the first eligible seat.
      local probe_seat probe_rec probe_host probe_port
      probe_seat="$(_fleet_seat_list | head -n1)"
      if [[ -n "$probe_seat" ]]; then
        probe_rec="$(_fleet_seat_record_path "$probe_seat")"
        probe_host="$(_fleet_record_get "$probe_rec" HOST_MAIN 2>/dev/null || true)"
        probe_port="$(_fleet_record_get "$probe_rec" MAIN_PORT 2>/dev/null || true)"
        if [[ -n "$probe_host" ]]; then
          local code
          code="$(curl --noproxy '*' -k -s -o /dev/null -w '%{http_code}' --connect-timeout 3 --max-time 6 --resolve "${probe_host}:443:127.0.0.1" "https://${probe_host}/" 2>/dev/null || true)"
          if [[ "$code" =~ ^[0-9]{3}$ && "$code" != "000" ]]; then
            _fd_check pass "Representative public route reachable (${probe_host})"
          else
            _fd_check warning "Representative public route reachable (${probe_host})" "no backend running is normal when seat is free"
          fi
        fi
      fi
    fi

    [[ "$FLEET_CLEAN_SLATE" == "true" ]] && _fd_check pass "Clean-slate mode enabled" || _fd_check warning "Clean-slate mode enabled" "FLEET_CLEAN_SLATE=false: seats may retain browser state"

    # Allocation consistency + orphans (report-only).
    local incons=0 orphans=0 aid arec astate aseat aport
    while IFS= read -r aid; do
      arec="$(_fleet_alloc_path "$aid")"
      astate="$(_fleet_record_get "$arec" STATE 2>/dev/null || true)"
      aseat="$(_fleet_record_get "$arec" SEAT_NAME 2>/dev/null || true)"
      aport="$(_fleet_record_get "$arec" MAIN_PORT 2>/dev/null || true)"
      if [[ -z "$astate" || -z "$aseat" || -z "$aport" ]]; then incons=$((incons + 1)); continue; fi
      if [[ "$astate" == "running" && "$(_fleet_alloc_health "$aseat" "$aport")" == "down" ]]; then incons=$((incons + 1)); fi
    done < <(_fleet_alloc_list)
    while IFS= read -r seat; do
      if sudo -n pgrep -u "$seat" -f 'browserbox|bbpro' >/dev/null 2>&1 && ! _fleet_alloc_for_seat "$seat" >/dev/null 2>&1; then
        orphans=$((orphans + 1))
      fi
    done < <(_fleet_seat_list)
    (( incons == 0 )) && _fd_check pass "Allocation state consistent" || _fd_check warning "Allocation state consistent" "${incons} inconsistencies; run bbx fleet reconcile --fix"
    (( orphans == 0 )) && _fd_check pass "No orphan seat runtimes" || _fd_check warning "No orphan seat runtimes" "${orphans} orphan runtime(s) need operator review"
  else
    _fd_check warning "Fleet initialized" "run bbx fleet init"
  fi

  load_config >/dev/null 2>&1 || true
  if [[ -n "${LICENSE_KEY:-}" ]]; then
    _fd_check pass "Operator license key configured"
    local vac
    vac="$(_fleet_vacancy_advisory)"
    if [[ "$vac" =~ ^[0-9]+$ ]]; then
      _fd_check pass "License vacancy (advisory): ${vac} free"
    else
      _fd_check warning "License vacancy" "unavailable"
    fi
  else
    _fd_check warning "Operator license key configured" "run bbx certify as the operator"
  fi

  local i
  if (( FLEET_JSON )); then
    local items="" first=1
    for i in "${!names[@]}"; do
      (( first )) || items+=","
      first=0
      items+="{\"name\":\"$(_fleet_json_escape "${names[$i]}")\",\"status\":\"${states[$i]}\",\"detail\":\"$(_fleet_json_escape "${details[$i]}")\"}"
    done
    local ok=true
    (( fails > 0 )) && ok=false
    _fleet_json_response "$ok" "\"failures\":${fails},\"warnings\":${warns},\"checks\":[${items}]"
  else
    {
      for i in "${!names[@]}"; do
        case "${states[$i]}" in
          pass) printf '%b %s\n' "${GREEN}✓${NC}" "${names[$i]}" ;;
          warning) printf '%b %s%s\n' "${YELLOW}!${NC}" "${names[$i]}" "${details[$i]:+ — ${details[$i]}}" ;;
          fail) printf '%b %s%s\n' "${RED}✗${NC}" "${names[$i]}" "${details[$i]:+ — ${details[$i]}}" ;;
        esac
      done
      printf '\n%s failure(s), %s warning(s)\n' "$fails" "$warns"
    } >&2
  fi
  (( fails > 0 )) && exit 1
  return 0
}

# ── fleet config ────────────────────────────────────────────────────

fleet_config() {
  local sub="${1:-show}"
  [[ "$sub" == "--json" ]] && sub="show"
  [[ $# -gt 0 ]] && shift
  _fleet_require_init
  local f="${FLEET_DIR}/defaults.env"
  case "$sub" in
    show)
      local json_mode=0
      [[ "${1:-}" == "--json" ]] && json_mode=1
      if (( FLEET_JSON || json_mode )); then
        local items="" first=1 line key val
        if [[ -f "$f" ]]; then
          while IFS= read -r line; do
            [[ "$line" == *"="* ]] || continue
            key="${line%%=*}"; val="${line#*=}"
            _fleet_valid_envkey "$key" || continue
            (( first )) || items+=","
            first=0
            items+="\"$(_fleet_json_escape "$key")\":\"$(_fleet_json_escape "$val")\""
          done < "$f"
        fi
        _fleet_json_ok "\"defaults\":{${items}}"
      else
        {
          printf 'Fleet BrowserBox defaults (%s):\n' "$f"
          if [[ -s "$f" ]]; then cat "$f"; else printf '(none set)\n'; fi
        } >&2
      fi
      ;;
    set)
      local key="${1:-}" val="${2:-}"
      [[ -n "$key" && $# -ge 2 ]] || _fleet_fail fleet_invalid_config "Usage: bbx fleet config set <KEY> <VALUE>"
      _fleet_valid_envkey "$key" || _fleet_fail fleet_invalid_config "Invalid environment variable name '${key}'."
      case "$key" in
        LICENSE_KEY|GH_TOKEN|GITHUB_TOKEN|PATH|HOME|SUDO|BBX_FOR_USER)
          _fleet_fail fleet_invalid_config "Refusing to store ${key} in Fleet defaults." ;;
      esac
      [[ "$val" == *$'\n'* ]] && _fleet_fail fleet_invalid_config "Values must not contain newlines."
      local tmp
      tmp="$(mktemp "${FLEET_DIR}/.def.XXXXXX")"
      chmod 600 "$tmp"
      if [[ -f "$f" ]]; then grep -v -E "^${key}=" "$f" >> "$tmp" || true; fi
      printf '%s=%s\n' "$key" "$val" >> "$tmp"
      mv -f "$tmp" "$f"
      if (( FLEET_JSON )); then _fleet_json_ok "\"set\":\"$(_fleet_json_escape "$key")\""; else _fleet_info "Set ${key}."; fi
      ;;
    unset)
      local key="${1:-}"
      [[ -n "$key" ]] || _fleet_fail fleet_invalid_config "Usage: bbx fleet config unset <KEY>"
      _fleet_valid_envkey "$key" || _fleet_fail fleet_invalid_config "Invalid environment variable name '${key}'."
      if [[ -f "$f" ]]; then
        local tmp
        tmp="$(mktemp "${FLEET_DIR}/.def.XXXXXX")"
        chmod 600 "$tmp"
        grep -v -E "^${key}=" "$f" >> "$tmp" || true
        mv -f "$tmp" "$f"
      fi
      if (( FLEET_JSON )); then _fleet_json_ok "\"unset\":\"$(_fleet_json_escape "$key")\""; else _fleet_info "Unset ${key}."; fi
      ;;
    *)
      _fleet_fail fleet_invalid_config "Usage: bbx fleet config <show|set|unset>" ;;
  esac
}

# ── fleet routing ───────────────────────────────────────────────────

fleet_routing() {
  local sub="${1:-show}"
  [[ "$sub" == "--json" ]] && sub="show"
  [[ $# -gt 0 ]] && shift
  _fleet_require_init
  case "$sub" in
    show)
      local routing_env="${FLEET_DIR}/routing.env"
      local cert_file dns_valid dns_proxied nginx_applied
      cert_file="$(_fleet_record_get "$routing_env" CERT_FILE 2>/dev/null || true)"
      dns_valid="$(_fleet_record_get "$routing_env" DNS_VALID 2>/dev/null || echo false)"
      dns_proxied="$(_fleet_record_get "$routing_env" DNS_PROXIED 2>/dev/null || echo false)"
      nginx_applied="$(_fleet_record_get "$routing_env" NGINX_APPLIED 2>/dev/null || echo false)"
      local cert_state="none"
      if [[ -n "$cert_file" ]]; then
        sudo -n openssl x509 -in "$cert_file" -noout -checkend 0 >/dev/null 2>&1 && cert_state="valid" || cert_state="expired"
      fi
      local seat rec host port
      if (( FLEET_JSON )); then
        local items="" first=1
        while IFS= read -r seat; do
          rec="$(_fleet_seat_record_path "$seat")"
          [[ "$(_fleet_record_get "$rec" ELIGIBLE 2>/dev/null)" == "true" ]] || continue
          host="$(_fleet_record_get "$rec" PUBLIC_HOSTNAME 2>/dev/null || true)"
          port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || echo 0)"
          (( first )) || items+=","
          first=0
          items+="{\"seat\":\"$(_fleet_json_escape "$seat")\",\"public_hostname\":\"$(_fleet_json_escape "$host")\",\"main_port\":${port}}"
        done < <(_fleet_seat_list)
        _fleet_json_ok "\"mode\":\"${FLEET_ROUTING_MODE}\",\"domain\":\"$(_fleet_json_escape "$FLEET_DOMAIN")\",\"subdomain_mode\":\"${FLEET_SUBDOMAIN_MODE}\",\"backend\":\"${FLEET_BACKEND}\",\"certificate\":{\"path\":\"$(_fleet_json_escape "$cert_file")\",\"state\":\"${cert_state}\"},\"dns_valid\":${dns_valid},\"dns_proxied\":${dns_proxied},\"nginx_applied\":${nginx_applied},\"seats\":[${items}]"
      else
        {
          printf 'Routing mode:    %s\n' "$FLEET_ROUTING_MODE"
          printf 'Fleet domain:    %s\n' "${FLEET_DOMAIN:-'(none)'}"
          printf 'Subdomain mode:  %s\n' "$FLEET_SUBDOMAIN_MODE"
          printf 'Backend scheme:  %s\n' "$FLEET_BACKEND"
          printf 'Certificate:     %s (%s)\n' "${cert_file:-none}" "$cert_state"
          printf 'DNS validated:   %s (proxied: %s)\n' "$dns_valid" "$dns_proxied"
          printf 'Nginx applied:   %s\n' "$nginx_applied"
          printf '\nSeat routing map:\n'
          printf '  %-14s %-40s %s\n' "SEAT" "PUBLIC HOSTNAME" "UPSTREAM"
          while IFS= read -r seat; do
            rec="$(_fleet_seat_record_path "$seat")"
            [[ "$(_fleet_record_get "$rec" ELIGIBLE 2>/dev/null)" == "true" ]] || continue
            host="$(_fleet_record_get "$rec" PUBLIC_HOSTNAME 2>/dev/null || echo '?')"
            port="$(_fleet_record_get "$rec" MAIN_PORT 2>/dev/null || echo '?')"
            printf '  %-14s %-40s 127.0.0.1:%s\n' "$seat" "$host" "$port"
          done < <(_fleet_seat_list)
        } >&2
      fi
      ;;
    apply)
      local allow_active=0
      while (( $# )); do
        case "$1" in
          --json) shift ;;
          --allow-active) allow_active=1; shift ;;
          *) _fleet_fail fleet_invalid_config "Unknown fleet routing apply option: $1" ;;
        esac
      done
      [[ "$FLEET_ROUTING_MODE" == "subdomain" ]] \
        || _fleet_fail fleet_invalid_config "routing apply is only meaningful in subdomain mode."
      _fleet_lock 60
      local active_count
      active_count="$(_fleet_alloc_list | wc -l | tr -d ' ')"
      if (( active_count > 0 && ! allow_active )); then
        _fleet_unlock
        _fleet_fail fleet_active_allocations "Refusing to rewrite routing with ${active_count} active allocation(s). Pass --allow-active to proceed (already-issued login URLs may become invalid)."
      fi
      (( active_count > 0 )) && _fleet_warn "Applying routing with ${active_count} active allocation(s); issued login URLs may become invalid."
      _fleet_config_validate
      local routing_env="${FLEET_DIR}/routing.env" cert_file key_file
      cert_file="$(_fleet_record_get "$routing_env" CERT_FILE 2>/dev/null || true)"
      key_file="$(_fleet_record_get "$routing_env" KEY_FILE 2>/dev/null || true)"
      if [[ -z "$cert_file" || -z "$key_file" ]]; then
        _fleet_unlock
        _fleet_fail fleet_certificate_invalid "No certificate configured. Run bbx fleet init with --cert-file/--key-file."
      fi
      _fleet_cert_validate "$cert_file" "$key_file" "$FLEET_DOMAIN"
      if ! _fleet_is_local_domain "$FLEET_DOMAIN"; then
        _fleet_dns_validate "$FLEET_DOMAIN" "true" >/dev/null 2>&1 \
          || _fleet_warn "Wildcard DNS for *.${FLEET_DOMAIN} did not validate; continuing (routing is local to nginx)."
      fi
      _fleet_nginx_apply "$cert_file" "$key_file"
      _fleet_record_update "$routing_env" "NGINX_APPLIED=true" "CHECKED_AT=$(_fleet_now)"
      _fleet_unlock
      if (( FLEET_JSON )); then
        _fleet_json_ok "\"nginx_applied\":true,\"affected_allocations\":${active_count}"
      else
        _fleet_info "Fleet routing applied atomically (affected active allocations: ${active_count})."
      fi
      ;;
    *)
      _fleet_fail fleet_invalid_config "Usage: bbx fleet routing <show|apply>" ;;
  esac
}

# ── fleet help ──────────────────────────────────────────────────────

fleet_help() {
  {
    printf '%b\n' "${BOLD}bbx fleet${NC} — pool of ephemeral, clean-slate BrowserBox sessions (Linux only)"
    printf '\n'
  printf 'A privileged operator (root or sudo-authorized) initializes a fixed pool of\n'
    printf 'reusable OS-user seats. An external, already-authenticated application then\n'
    printf 'acquires a session, redirects its user to the returned login URL, and releases\n'
    printf 'the allocation when the session ends. Every allocation gets a fresh login\n'
    printf 'token and (by default) a clean browser profile. Login URLs are secret\n'
    printf 'capabilities — do not log them.\n'
    printf '\n'
    printf '%b\n' "${BOLD}Commands${NC}"
    printf '  fleet init [options]        Initialize/expand the seat pool and routing.\n'
    printf '  fleet acquire [--json]      Allocate a seat; returns allocation details + login URL.\n'
    printf '  fleet release <id> [--force] Return a seat to the pool (clean-slate).\n'
    printf '  fleet restart [SEAT|--all]  Restart active seats one at a time; same user, ports,\n'
    printf '                              login link and browser profile (use after an upgrade).\n'
    printf '  fleet list [--json] [--all] List active allocations.\n'
    printf '  fleet status [<id>]         Fleet summary or one allocation in depth.\n'
    printf '  fleet reconcile [--fix]     Report (and optionally repair) state drift.\n'
    printf '  fleet reap [--grace <s>]    Confirm and release dead running allocations.\n'
    printf '  fleet monitor [options]     Continuously reap dead allocations (foreground).\n'
    printf '  fleet doctor [--json]       Environment and configuration health checks.\n'
    printf '  fleet config show|set|unset Fleet-wide BrowserBox env defaults.\n'
    printf '  fleet routing show|apply    Inspect / atomically re-apply nginx routing.\n'
    printf '\n'
    printf '%b\n' "${BOLD}Init options${NC}"
    printf '  --size <n> --domain <host> --routing <subdomain|direct-port>\n'
    printf '  --subdomain-mode <port|seat|random> --backend <http|https>\n'
    printf '  --cert-file <pem> --key-file <pem> --allow-proxied-domain\n'
    printf '  --user-prefix <p> --user-width <n> --port-start <p> --port-end <p>\n'
    printf '\n'
    printf '%b\n' "${BOLD}Monitor options${NC}"
    printf '  --interval <seconds>        Delay between monitor passes (default %s).\n' "$FLEET_REAP_INTERVAL_SECS"
    printf '  --grace <seconds>           Required continuously-down window (default %s).\n' "$FLEET_REAP_GRACE_SECS"
    printf '\n'
    printf '%b\n' "${BOLD}JSON options${NC}"
    printf '  --json-schema <1|2>         Select response schema (default: 1).\n'
    printf '                              Schema 2 uses one allocation object for acquire,\n'
    printf '                              list, and status; unavailable values are null.\n'
    printf '\n'
    printf '%b\n' "${BOLD}Routing${NC}"
    printf '  subdomain (production): every seat is served through port 443 under a\n'
    printf '  stable per-seat hostname (wildcard DNS *.domain + wildcard TLS cert\n'
    printf '  required). Nginx is fully configured at init — acquire/release never\n'
    printf '  touch nginx or DNS.\n'
    printf '  direct-port: URLs use <host>:<seat-port> directly (testing, internal\n'
    printf '  deployments, or behind another routing layer).\n'
    printf '\n'
    printf '%b\n' "${BOLD}Integration example${NC}"
    printf '  session_json="$(bbx fleet acquire --json --json-schema 2)"\n'
    printf '  allocation_id="$(jq -r .allocation.id <<<"$session_json")"\n'
    printf '  login_url="$(jq -r .allocation.login_url <<<"$session_json")"\n'
    printf '  # redirect the authenticated user to $login_url ...\n'
    printf '  bbx fleet release "$allocation_id"\n'
    printf '\n'
    printf 'Wildcard DNS example:  *.browser.example.com A <machine IPv4>\n'
    printf 'Fleet is Linux-only and requires root or a sudo-authorized operator.\n'
  } >&2
}

# ── fleet dispatcher ────────────────────────────────────────────────

fleet_main() {
  local sub="${1:-help}"
  [[ $# -gt 0 ]] && shift
  BBX_SKIP_POLICY_FOOTER=1
  # nginx and user-management tools live in sbin on Debian-family
  # systems; non-root operators do not have sbin on PATH by default.
  case ":$PATH:" in
    *:/usr/sbin:*) ;;
    *) PATH="$PATH:/usr/sbin:/sbin" ;;
  esac

  # JSON purity: when --json is requested, everything incidental goes
  # to stderr; only the final JSON document reaches real stdout.
  local arg
  for arg in "$sub" "$@"; do
    if [[ "$arg" == "--json" ]]; then
      FLEET_JSON=1
      break
    fi
  done
  if (( FLEET_JSON )); then
    exec {_FLEET_STDOUT_FD}>&1
    exec 1>&2
  fi

  FLEET_JSON_SCHEMA="${BBX_FLEET_JSON_SCHEMA:-1}"
  local -a fleet_args=()
  while (( $# )); do
    case "$1" in
      --json-schema)
        [[ -n "${2:-}" ]] || _fleet_fail fleet_invalid_config "--json-schema requires 1 or 2."
        FLEET_JSON_SCHEMA="$2"
        shift 2
        ;;
      --json-schema=*)
        FLEET_JSON_SCHEMA="${1#--json-schema=}"
        shift
        ;;
      *) fleet_args+=("$1"); shift ;;
    esac
  done
  set -- "${fleet_args[@]}"
  if [[ "$FLEET_JSON_SCHEMA" != "1" && "$FLEET_JSON_SCHEMA" != "2" ]]; then
    FLEET_JSON_SCHEMA=1
    _fleet_fail fleet_invalid_config "Fleet JSON schema must be 1 or 2."
  fi

  case "$sub" in
    help|--help|-h)
      fleet_help
      return 0
      ;;
  esac

  _fleet_require_linux
  _fleet_require_priv

  case "$sub" in
    init) fleet_init "$@" ;;
    acquire) fleet_acquire "$@" ;;
    release) fleet_release "$@" ;;
    restart) fleet_restart "$@" ;;
    list) fleet_list "$@" ;;
    status) fleet_status "$@" ;;
    reconcile) fleet_reconcile "$@" ;;
    reap) fleet_reap "$@" ;;
    monitor) fleet_monitor "$@" ;;
    doctor) fleet_doctor "$@" ;;
    config) fleet_config "$@" ;;
    routing) fleet_routing "$@" ;;
    *)
      _fleet_fail fleet_invalid_config "Unknown fleet subcommand '${sub}'. See: bbx fleet help"
      ;;
  esac
}

# ═══ end FLEET ══════════════════════════════════════════════════════


# run-as subcommand
run_as() {
    local caller_home="${BBX_ADMIN_OPERATOR_HOME:-$HOME}"
    # Initial checks for the calling user
    if [[ "$(id -u)" -eq 0 && "${BBX_ADMIN_BOUNDARY:-}" != 1 ]]; then
        printf "${RED}ERROR: Direct root execution is unsupported. Run 'bbx run-as' as an authorized operator.${NC}\n"
        exit 1
    fi
    if ! command -v node >/dev/null 2>&1 || ! [ -d "$caller_home/.nvm" ]; then
        printf "${RED}ERROR: Calling user must have exact Node.js 24.23.0 and nvm installed through an approved operator process.${NC}\n"
        exit 1
    fi
    if [[ "$(id -u)" -ne 0 ]] && ! sudo -v; then
        printf "${RED}ERROR: Calling operator must authenticate with sudo.${NC}\n"
        exit 1
    fi
    if [ -f /etc/debian_version ]; then
        os_type="debian"
    elif [ -f /etc/redhat-release ]; then
        os_type="redhat"
    elif [ "$(uname -s)" = "Darwin" ]; then
        os_type="darwin"
        printf "\n${RED}${BOLD}run-as is not currently supported on Darwin/macOS at the moment.${NC}\n"
        printf "  Instead you can manually switch to the user you want to run BrowserBox, and use ${GREEN}bbx${NC} from that account.\n\n"
        exit 1
    fi

    load_config
    ensure_deps || return $?
    local user=""
    local port="${PORT:-$(find_free_port_block)}"
    local hostname="${BBX_HOSTNAME:-$(get_system_hostname)}"
    hostname="$(normalize_hostname_for_local_use "$hostname")"
    local temporary=false
    local port_explicit="" free_port=""

    # Parse arguments with named flags
    while [ $# -gt 0 ]; do
        case "$1" in
            --temporary)
                temporary=true
                shift
                ;;
            --port|-p)
                if [ -z "$2" ]; then
                    printf "${RED}Error: Option $1 requires an argument${NC}\n"
                    printf "Usage: bbx run-as [--temporary] [--port|-p <port> | --free-port] <username>${NC}\n"
                    exit 1
                fi
                port="$2"
                port_explicit=true
                shift 2
                ;;
            --free-port)
                free_port=true
                shift
                ;;
            *)
                if [ -z "$user" ]; then
                    user="$1" # First non-flag argument is the username
                else
                    printf "${RED}Unknown or extra argument: $1${NC}\n"
                    printf "Usage: bbx run-as [--temporary] [--port|-p <port> | --free-port] <username>${NC}\n"
                    exit 1
                fi
                shift
                ;;
        esac
    done
    if [[ -n "$free_port" ]]; then
        port="$(_bbx_free_port_choice "$port_explicit")" || { printf "%s\n" "$port"; exit 1; }
    fi

    # Generate username if none provided or handle --temporary
    local epoch=$(date +%s)
    local rand=$(openssl rand -hex 4)
    if [ -z "$user" ]; then
        if $temporary; then
            user="bbusert${epoch}-${rand}"
        else
            user="bbuser${epoch}-${rand}"
        fi
        printf "${YELLOW}No username provided. Generated: $user${NC}\n"
        create_user "$user"
    else
        if $temporary; then
            printf "${YELLOW}Ignoring provided username '$user' due to --temporary. Generating temporary user.${NC}\n"
            user="bbusert${epoch}-${rand}"
            create_user "$user"
        else
            if id "$user" >/dev/null 2>&1; then
                printf "${GREEN}Using existing user: $user${NC}\n"
            else
                printf "${YELLOW}Creating specified user: $user${NC}\n"
                create_user "$user"
            fi
        fi
    fi

    PORT="$port"
    BBX_HOSTNAME="$hostname"
    local HOME_DIR=$(get_home_dir "$user")

    # Ensure config directory exists with proper ownership
    $SUDO -u "$user" mkdir -p "$HOME_DIR/.config/dosaygo/bbpro" || { printf "${RED}Failed to create config dir for $user${NC}\n"; exit 1; }

    # Extract as the target principal: root may read a private operator nvm,
    # but a target-controlled destination can affect only paths that target
    # could already write.
    printf "${YELLOW}Copying nvm and Node.js from $caller_home/.nvm to $HOME_DIR/.nvm...${NC}\n"
    $SUDO -u "$user" mkdir -p "$HOME_DIR/.nvm" || { printf "${RED}Failed to create target nvm directory${NC}\n"; exit 1; }
    /usr/bin/tar -C "$caller_home/.nvm" --exclude='.git' -cf - . \
      | $SUDO -u "$user" /usr/bin/tar -C "$HOME_DIR/.nvm" -xf - \
      || { printf "${RED}Failed to copy nvm directory${NC}\n"; exit 1; }
    NODE_VERSION="v24.23.0"
    $SUDO -i -u "$user" bash -c "source ~/.nvm/nvm.sh; nvm use $NODE_VERSION; nvm alias default $NODE_VERSION;" || { printf "${RED}Failed to set up nvm for $user${NC}\n"; exit 1; }

    # Test port accessibility
    pkill ncat &>/dev/null
    for i in {-2..2}; do
        test_port_access $((port+i)) || { printf "${RED}Quit software using these ports or adjust firewall for $user to allow ports $((port-2))-$((port+2))/tcp${NC}\n"; exit 1; }
    done
    test_port_access $((port-3000)) || { printf "${RED}CDP endpoint port $((port-3000)) is blocked for $user${NC}\n"; exit 1; }

    # Generate fresh token
    TOKEN=$(openssl rand -hex 16)

    # Run setup_bbpro with explicit PATH and fresh token, redirecting output as the target user
    $SUDO -u "$user" bash -c 'PATH=/usr/local/bin:$PATH BBX_MINIMAL_MODE="$1" BBX_DISABLE_DOCS="$2" BBX_DOC_SERVICE="$3" BBX_SERVICES="$4" LICENSE_KEY="$5" setup_bbpro --port "$6" --token "$7" > ~/.config/dosaygo/bbpro/setup_output.txt 2>&1' _ "${BBX_MINIMAL_MODE:-}" "${BBX_DISABLE_DOCS:-}" "${BBX_DOC_SERVICE:-}" "${BBX_SERVICES:-}" "${LICENSE_KEY:-}" "$port" "$TOKEN" || { printf "${RED}Setup failed for $user${NC}\n"; $SUDO cat "$HOME_DIR/.config/dosaygo/bbpro/setup_output.txt"; exit 1; }

    # Use caller's LICENSE_KEY
    if [ -z "$LICENSE_KEY" ]; then
        printf "${RED}No product key set in LICENSE_KEY env var. Run 'bbx activate' or go to dosaygo.com to get a valid product key.${NC}\n"
        exit 1
    fi
    $SUDO -u "$user" bash -c 'PATH=/usr/local/bin:$PATH; export LICENSE_KEY="$1" BBX_MINIMAL_MODE="$2" BBX_DISABLE_DOCS="$3" BBX_DOC_SERVICE="$4" BBX_SERVICES="$5"; bbcertify && bbpro' _ "${LICENSE_KEY}" "${BBX_MINIMAL_MODE:-}" "${BBX_DISABLE_DOCS:-}" "${BBX_DOC_SERVICE:-}" "${BBX_SERVICES:-}" || { printf "${RED}Failed to run BrowserBox as $user${NC}\n"; exit 1; }
    sleep 2

    # Retrieve token
    if $SUDO test -f "$HOME_DIR/.config/dosaygo/bbpro/test.env"; then
        TOKEN=$($SUDO -u "$user" bash -c "source ~/.config/dosaygo/bbpro/test.env && echo \$LOGIN_TOKEN") || { printf "${RED}Failed to source test.env for $user${NC}\n"; exit 1; }
    fi
    if [ -z "$TOKEN" ] && $SUDO test -f "$HOME_DIR/.config/dosaygo/bbpro/login.link"; then
        TOKEN=$($SUDO cat "$HOME_DIR/.config/dosaygo/bbpro/login.link" | grep -oE 'token=[^&]+' | sed 's/token=//')
    fi
    [ -n "$TOKEN" ] || { printf "${RED}Failed to retrieve login token for $user${NC}\n"; exit 1; }

    draw_box "Login Link: https://$hostname:$port/login?token=$TOKEN"
    draw_box "Username: $user"
    save_config
}

# Helper: Test if an IP is reachable for Win9x
test_ip_connectivity() {
  local ip=$1
  local port=$2
  local timeout_seconds=2
  # Use curl with a short timeout to test HTTP connectivity
  if timeout "$timeout_seconds" curl --silent --connect-timeout "$timeout_seconds" "http://$ip:$port" &>/dev/null; then
    return 0
  fi
  return 1
}

# Helper: Find best LAN IP for Win9x compatibility
find_best_ip() {
  local port="$1"

  # Get all IPv4 addresses, excluding loopback initially
  local ips=""
  if command -v ip >/dev/null 2>&1; then
    # Linux: Use `ip addr show` to get IPv4 addresses
    ips=$(ip addr show | grep 'inet ' | awk '{print $2}' | cut -d'/' -f1 | grep -v '^127\.0\.0\.1')
  elif command -v ifconfig >/dev/null 2>&1; then
    # macOS/BSD: Use `ifconfig` to get IPv4 addresses
    ips=$(ifconfig | grep 'inet ' | awk '{print $2}' | grep -v '^127\.0\.0\.1')
  fi

  # Append 127.0.0.1 last to prioritize LAN IPs
  ips="$ips 127.0.0.1"

  # Test each IP and use the first one that works
  local best_ip=""
  for ip in $ips; do
    if test_ip_connectivity "$ip" "$port"; then
      best_ip="$ip"
      break
    fi
  done

  # If no connectable IP found, return the first non-loopback or fallback to localhost
  if [[ -z "$best_ip" ]]; then
    for ip in $ips; do
      if [[ "$ip" != "127.0.0.1" ]]; then
        best_ip="$ip"
        break
      fi
    done
    [[ -z "$best_ip" ]] && best_ip="127.0.0.1"
  fi

  echo "$best_ip"
}

# Helper: Show animated Windows flag
show_win9x_flag() {
  # Windows flag colors: red, green, blue, yellow
  cat <<EOF
[?25l[5C[49m         [38;5;232;48;5;232m▄[38;5;232;48;5;16m▄[49m                                      [0m
[5C[49m        [49m [49m [49m [49m [38;5;232;48;5;16m▄[38;5;232;48;5;16m▄[38;5;232;48;5;232m▄[49m [49m  [49m                               [0m
[5C[49m        [38;5;232;48;5;131m▄[49m  [49m [49m [49m [38;5;232;49m▄[38;5;16;48;5;16m▄[38;5;16m▄[38;5;232;48;5;232m▄[38;5;16;49m▄[38;5;16m▄[38;5;16m▄[49m [49m                           [0m
[5C[49m      [49m [38;5;95;49m▄[49m [49m [49m [38;5;16;48;5;203m▄[38;5;232;48;5;95m▄[49m [49m [49m [49m [38;5;16;48;5;232m▄[38;5;16;48;5;16m▄[38;5;16m▄[38;5;232;48;5;16m▄[38;5;16;49m▄[38;5;16;48;5;16m▄[48;5;16m▄[48;5;16m▄[38;5;232;48;5;232m▄[38;5;16;49m▄[48;5;232m▄[48;5;232m▄[38;5;16;48;5;232m▄[38;5;16;49m▄[38;5;16;48;5;16m▄[48;5;16m▄[48;5;16m▄[48;5;232m▄[49m▄[49m▄[38;5;16;49m▄[38;5;16;49m▄[38;5;16m▄[49m [49m        [0m
[5C[49m         [49m [38;5;95;49m▄[49m [49m [38;5;52;48;5;95m▄[38;5;52;48;5;203m▄[38;5;16;48;5;95m▄[49m [38;5;131;49m▄[38;5;167m▄[38;5;95m▄[49m [38;5;232;48;5;16m▄[38;5;232m▄[38;5;232m▄[38;5;232;48;5;16m▄[38;5;16;48;5;16m▄[48;5;16m  [38;5;16m▄[38;5;52;48;5;16m▄[38;5;232;48;5;232m▄[38;5;16;48;5;16m▄         [38;5;16;48;5;16m▄[48;5;232m▄[38;5;16;49m▄[49m [49m    [0m
[5C[49m    [49m [38;5;16;49m▄[38;5;232m▄  [38;5;232;48;5;95m▄[48;5;95m▄[49m [38;5;52;49m▄[38;5;59m▄[49m [49m [38;5;16;48;5;131m▄[38;5;16;48;5;203m▄[38;5;16m▄[49m [38;5;167;49m▄[38;5;203;48;5;95m▄[48;5;95m▄[38;5;52;48;5;52m▄[38;5;16;49m▄[38;5;16;48;5;16m▄[48;5;16m▄[48;5;16m▄[38;5;52;49m▄[38;5;203;48;5;167m▄[48;5;203m▄[48;5;203m  [48;5;167m▄[48;5;131m▄[38;5;131;48;5;95m▄[38;5;16;48;5;16m▄[48;5;16m [38;5;58m▄[38;5;59m▄[38;5;16m▄    [38;5;16;48;5;16m▄[38;5;16;49m▄[49m [49m [0m
[5C[49m     [38;5;232;48;5;16m▄[49m [49m [38;5;16;49m▄[38;5;16m▄ [49m [38;5;232;48;5;203m▄[48;5;167m▄[49m [38;5;167;49m▄[38;5;203;49m▄[38;5;167;49m▄[49m [49m [38;5;232;48;5;131m▄[38;5;16;48;5;131m▄[38;5;16;48;5;95m▄[38;5;16;49m▄[38;5;16;48;5;16m▄[38;5;16m▄[38;5;16m▄[38;5;16;48;5;16m▄[38;5;203;48;5;131m▄[48;5;203m     [38;5;167m▄[38;5;16;48;5;52m▄[48;5;16m [38;5;16m▄[38;5;150;48;5;107m▄[48;5;150m [48;5;150m▄[48;5;65m▄[38;5;150;48;5;16m▄[38;5;59;48;5;16m▄[38;5;16m▄  [38;5;16;48;5;16m▄[38;5;16;49m▄[0m
[5C[49m   [38;5;59m▄[38;5;67m▄  [38;5;232;48;5;232m▄[48;5;16m▄[49m [38;5;16;49m▄[38;5;16m▄[38;5;16m▄[49m [49m [38;5;232;48;5;131m▄[48;5;131m▄[48;5;58m▄[38;5;95;49m▄[38;5;203;48;5;167m▄[48;5;167m▄[38;5;95;48;5;167m▄[38;5;16;49m▄[38;5;16;48;5;16m▄[48;5;16m▄[48;5;16m▄[38;5;16;48;5;16m▄[38;5;167;48;5;95m▄[48;5;203m     [38;5;203m▄[38;5;16;48;5;95m▄[48;5;16m [38;5;16m▄[38;5;150;48;5;65m▄[48;5;150m     [38;5;108m▄[38;5;16;48;5;22m▄[48;5;16m  [38;5;16m▄[38;5;232;48;5;16m▄[0m
[5C[49m      [38;5;66m▄[38;5;67m▄[49m [49m [38;5;232;48;5;16m▄[48;5;16m▄[38;5;232;48;5;232m▄[38;5;16;49m▄[38;5;16;48;5;232m▄[48;5;232m▄[38;5;232;49m▄[49m [38;5;232;48;5;58m▄[38;5;232;48;5;52m▄[38;5;232;49m▄[49m [38;5;16;48;5;16m▄[38;5;16;48;5;16m▄[38;5;16m▄[38;5;232;48;5;16m▄[38;5;131;48;5;52m▄[48;5;203m      [38;5;52;48;5;131m▄[48;5;16m [38;5;16m▄[38;5;107;48;5;59m▄[48;5;150m     [38;5;150m▄[38;5;16;48;5;59m▄[48;5;16m   [38;5;232;48;5;16m▄[49m [0m
[5C[49m [49m [38;5;67;49m▄[49m [49m    [49m [38;5;67;49m▄[38;5;67m▄[49m [49m [38;5;232;48;5;16m▄[48;5;16m▄[48;5;16m▄[38;5;16;48;5;232m▄[48;5;16m   [38;5;232;48;5;16m▄[38;5;16;48;5;16m▄[48;5;16m▄[48;5;16m [38;5;16m▄[38;5;17;48;5;16m▄[38;5;16;48;5;52m▄[48;5;52m▄[48;5;52m▄[48;5;52m▄[48;5;52m▄[48;5;95m▄[48;5;95m▄[48;5;232m▄[48;5;16m [38;5;58;48;5;22m▄[38;5;107;48;5;150m▄     [38;5;16;48;5;101m▄[48;5;16m   [38;5;232;48;5;16m▄[49m  [0m
[5C[49m    [49m [38;5;74;49m▄[49m [49m  [38;5;232;48;5;60m▄[48;5;23m▄[49m [38;5;74;48;5;59m▄[48;5;60m▄[38;5;60;48;5;60m▄[49m [38;5;17;48;5;232m▄[38;5;23;48;5;232m▄[38;5;23;48;5;232m▄[49m [38;5;16;48;5;16m▄[38;5;16;48;5;16m▄[38;5;16m▄[38;5;16m▄[38;5;59;48;5;16m▄[38;5;74;48;5;16m▄[48;5;23m▄[48;5;23m▄[48;5;23m▄[48;5;16m▄[48;5;16m▄[38;5;60;48;5;16m▄  [38;5;16m▄ [38;5;16;48;5;16m▄[48;5;58m▄[48;5;101m▄[38;5;58;48;5;150m▄[38;5;108m▄[38;5;59;48;5;107m▄[38;5;16;48;5;16m▄[48;5;16m  [38;5;16;48;5;16m▄[49m   [0m
[5C[38;5;16;49m▄[38;5;16;48;5;16m▄[49m     [38;5;67;49m▄[38;5;74;49m▄[38;5;59m▄[49m  [38;5;232;48;5;23m▄[49m [49m [38;5;73;48;5;59m▄[48;5;74m [38;5;74m▄[38;5;23;48;5;67m▄[38;5;16;48;5;232m▄[48;5;16m   [38;5;17;48;5;16m▄[38;5;74;48;5;67m▄[48;5;74m     [38;5;67m▄[38;5;16;48;5;16m▄[48;5;16m [38;5;58;48;5;16m▄[38;5;220;48;5;184m▄[48;5;136m▄[48;5;16m▄[38;5;178;48;5;16m▄[38;5;52m▄ [38;5;16;48;5;16m▄[48;5;16m▄[48;5;16m  [38;5;16;48;5;16m▄[49m    [0m
[5C[49m  [49m [38;5;16;48;5;16m▄[38;5;16;48;5;16m▄[49m [49m   [49m [38;5;73;48;5;59m▄[38;5;74;48;5;67m▄[38;5;74;48;5;74m▄[38;5;16;48;5;23m▄[38;5;59;49m▄[38;5;60;49m▄[38;5;66;49m▄[49m [38;5;232;49m▄[38;5;16;48;5;16m▄[38;5;16;48;5;16m▄[38;5;16;48;5;16m▄[38;5;16;48;5;16m▄[38;5;74;48;5;66m▄[48;5;74m     [38;5;74m▄[38;5;16;48;5;23m▄[48;5;16m [38;5;16m▄[38;5;220;48;5;178m▄[48;5;220m    [48;5;220m▄[38;5;178;48;5;100m▄[38;5;16;48;5;16m▄[48;5;16m  [38;5;16m▄[49m [49m    [0m
[5C[49m    [49m [38;5;16;49m▄[38;5;16;48;5;16m▄[38;5;16;48;5;16m▄[49m [49m [49m [49m [49m [49m [38;5;66;48;5;74m▄[38;5;66;48;5;74m▄[38;5;59;48;5;74m▄[38;5;16;49m▄[38;5;16;48;5;16m▄[48;5;16m  [38;5;16;48;5;16m▄[38;5;74;48;5;59m▄[48;5;74m     [38;5;74m▄[38;5;16;48;5;60m▄[48;5;16m [38;5;16m▄[38;5;220;48;5;100m▄[48;5;220m     [38;5;220m▄[38;5;16;48;5;58m▄[48;5;16m  [38;5;16m▄[38;5;232;48;5;232m▄[49m     [0m
[5C[49m       [49m [38;5;16;48;5;16m▄[48;5;16m▄[38;5;16m▄[38;5;232;48;5;16m▄[38;5;16;49m▄[38;5;16;49m▄[49m▄[38;5;16;49m▄[38;5;232;49m▄[38;5;16;48;5;16m▄[38;5;16;48;5;16m▄[38;5;16;48;5;16m▄[38;5;16m▄[38;5;16;48;5;23m▄[38;5;16;48;5;74m▄▄[38;5;16m▄[38;5;16m▄[38;5;23m▄[38;5;59m▄[38;5;17;48;5;67m▄[48;5;16m [38;5;16m▄[38;5;178;48;5;58m▄[48;5;220m      [38;5;16;48;5;100m▄[48;5;16m  [38;5;16m▄[38;5;232;48;5;16m▄[49m      [0m
[5C[49m           [38;5;232;49m▄[38;5;16;48;5;16m▄[38;5;16m▄[38;5;232m▄[38;5;232;48;5;16m▄[38;5;16;48;5;16m▄[48;5;16m  [38;5;16m▄[38;5;16;48;5;16m▄[48;5;16m         [38;5;16;48;5;16m▄[48;5;94m▄[38;5;16;48;5;184m▄[38;5;58;48;5;220m▄[38;5;178m▄  [38;5;58;48;5;142m▄[48;5;16m   [38;5;232;48;5;16m▄[49m       [0m
[5C[49m               [38;5;232;48;5;232m▄[48;5;16m▄[48;5;16m▄[48;5;16m▄[49m [48;5;232m▄[48;5;16m▄[48;5;16m▄[48;5;16m▄[48;5;16m▄[38;5;232;48;5;16m▄[38;5;232;48;5;16m▄[38;5;232m▄[38;5;16m▄[38;5;16m▄    [38;5;16;48;5;16m▄[48;5;94m▄[38;5;16;48;5;178m▄[38;5;16;48;5;16m▄[48;5;16m  [38;5;232;48;5;16m▄[49m        [0m
[5C[49m                              [38;5;232;48;5;232m▄[38;5;232;48;5;16m▄[38;5;232;48;5;16m▄[38;5;16m▄     [38;5;16;48;5;16m▄[49m         [0m
[5C[49m                                  [38;5;232;48;5;16m▄[38;5;232;48;5;16m▄[38;5;16;48;5;16m▄ [38;5;16m▄[49m          [0m
[5C[49m                                     [38;5;232;48;5;16m▄[49m [49m          [0m
[?25h
EOF
}

# Win9x compatibility run
win9x_run() {
  banner
  show_win9x_flag
  _bbx_adopt_config win9x
  load_config
  ensure_deps || return $?

  # Trigger setup if not fully configured
  if [ -z "$PORT" ] || [ -z "$BBX_HOSTNAME" ] || [[ ! -f "${BB_CONFIG_DIR}/test.env" ]] ; then
    printf "${YELLOW}BrowserBox not fully set up. Running 'bbx setup' first...${NC}\n"
    setup "$@" || return $? # Pass any arguments like --port to setup
    load_config
  fi

  [ -n "$TOKEN" ] || TOKEN=$(openssl rand -hex 16)
  printf "${YELLOW}Starting BrowserBox in Win9x Compatibility Mode...${NC}\n"

  # Set Win9x compatibility mode environment variable
  export WIN9X_COMPATIBILITY_MODE="true"
  export BBX_DONT_KILL_CHROME_ON_STOP="true"

  # Setup with explicit token. This runs unconditionally, so it regenerates an
  # existing test.env - preserving port and token, but dropping anything appended
  # to it (TOR_PROXY, BBX_FLIPBOOK_DIR) and resetting the backend.
  local setup_cmd="setup_bbpro --port $PORT --token $TOKEN"
  BBX_MINIMAL_MODE="${BBX_MINIMAL_MODE:-}" BBX_DISABLE_DOCS="${BBX_DISABLE_DOCS:-}" \
    BBX_DOC_SERVICE="${BBX_DOC_SERVICE:-}" BBX_SERVICES="${BBX_SERVICES:-}" \
    LICENSE_KEY="${LICENSE_KEY}" $setup_cmd &>/dev/null || { printf "${RED}Setup failed${NC}\n"; exit 1; }
  _bbx_own_config win9x
  
  # Reload config to get updated values
  source "${BB_CONFIG_DIR}/test.env" && PORT="${APP_PORT:-$PORT}" && TOKEN="${LOGIN_TOKEN:-$TOKEN}" || { printf "${YELLOW}Warning: test.env not found${NC}\n"; }
  
  # Validate license key
  export LICENSE_KEY
  certout="$(bash -c "export LICENSE_KEY=\"$LICENSE_KEY\"; bbcertify 2>&1")"
  if [[ "$?" -ne 0 ]]; then
    printf "${RED}License key invalid or missing. Run 'bbx activate' or go to dosaygo.com to get a valid key.${NC}\n"
    echo "Certification output: $certout"
    exit 1
  else
    printf "${GREEN}Certification complete.${NC}\n"
    if [[ -f "$CERT_META_FILE" ]]; then
      # shellcheck disable=SC1090
      source "$CERT_META_FILE"
      export BBX_RESERVATION_CODE BBX_RESERVED_SEAT_ID BBX_TICKET_ID BBX_TICKET_SLOT
    fi
  fi

  # Start bbpro in background, redirecting output to suppress banner
  printf "${YELLOW}Starting BrowserBox server (silent mode)...${NC}\n"
  export WIN9X_COMPATIBILITY_MODE="true"
  export BBX_DONT_KILL_CHROME_ON_STOP="true"
  nohup bbpro > /dev/null 2>&1 &
  
  # Wait for server to start (allows time for initialization and login.link generation)
  local startup_wait=8
  printf "${YELLOW}Waiting for Win9x Compatibility server to initialize...${NC}\n"
  sleep "$startup_wait"

  # Extract login link and modify for Win9x
  local login_link=""
  if [[ -f "${BB_CONFIG_DIR}/login.link" ]]; then
    login_link=$(cat "${BB_CONFIG_DIR}/login.link")
  else
    login_link="http://$BBX_HOSTNAME:$PORT/login?token=$TOKEN"
  fi

  # Extract path and replace /login with /win9x in one operation
  local rest="${login_link#*://*/}"
  rest="/${rest//login?/win9x/?}"
  
  # Find best IP for Win9x compatibility
  printf "${YELLOW}Detecting best LAN IP address...${NC}\n"
  local best_ip=$(find_best_ip "$PORT")
  
  if [[ -z "$best_ip" ]]; then
    printf "${RED}Could not find a connectable IP address on port $PORT${NC}\n"
    best_ip="127.0.0.1"
  fi

  # Generate Win9x compatibility login link (HTTP, not HTTPS)
  local win9x_link="http://${best_ip}:${PORT}${rest}"

  echo "$best_ip" > "${BB_CONFIG_DIR}/win9x.best.ip"
  _bbx_publish_login_link "$win9x_link" || return 1

  printf "${GREEN}BrowserBox Win9x Compatibility Mode is running!${NC}\n"
  draw_box "Win9x Login Link: $win9x_link"
  printf "\n${YELLOW}Note: This link uses HTTP (not HTTPS) and /win9x/ path for legacy browser compatibility.${NC}\n"
  printf "${YELLOW}Use this link from your Windows 9x machine with Internet Explorer 4+.${NC}\n\n"
}

version() {
    printf "${GREEN}bbx version ${VERSION}${NC}\n"
}

# bbx use-chrome <version|url|stable> — download + install a specific Chrome-type
# browser and persist it as this install's browser (written to user.env as
# CHROME_PATH, which survives `bbx setup` and is honored everywhere via the
# BBX_BROWSER_PATH/CHROME_PATH normalization). Linux + macOS; Windows is a
# future (use BBX_BROWSER_PATH there for now). System packages cross only the
# typed bbxdo host profile; Chrome-for-Testing installs are per-user.
use_chrome() {
    local arg="${1:-}"
    if [[ -z "$arg" ]]; then
        printf "${YELLOW}Usage:${NC} bbx use-chrome <version|url|stable>\n"
        printf "  ${BOLD}<version>${NC}  e.g. 131 or 131.0.6778.85 — installs that Chrome-for-Testing build (per-user, no self-updater)\n"
        printf "  ${BOLD}<url>${NC}      direct link to a per-user .zip browser bundle\n"
        printf "  ${BOLD}stable${NC}     install the supported system browser from authenticated package repositories\n"
        return 1
    fi

    local cft_dir="${BB_CONFIG_DIR}/chrome-for-testing"

    # unzip is required for the Chrome-for-Testing / .zip paths but isn't on a
    # bare system — install it up front (best-effort, platform-appropriate).
    ensure_unzip() {
        command -v unzip >/dev/null 2>&1 && return 0
        printf "${DIM}Installing 'unzip' (required to extract the browser)…${NC}\n"
        if [[ "$(uname -s)" == Darwin ]] && command -v brew >/dev/null 2>&1; then
          brew install unzip >/dev/null 2>&1
        elif [[ "${BBX_SUDOLESS:-false}" == true ]]; then
          printf "${RED}unzip is unavailable and BBX_SUDOLESS forbids host provisioning.${NC}\n" >&2
          return 77
        else
          _bbx_bbxdo host.ensure core >/dev/null
        fi
        command -v unzip >/dev/null 2>&1
    }

    # Persist the resolved browser path into user.env (create/replace the line).
    persist_chrome_path() {
        local chrome_path="$1"
        local uenv="${BB_CONFIG_DIR}/user.env"
        mkdir -p "$BB_CONFIG_DIR"
        touch "$uenv"
        # Drop any prior CHROME_PATH line, then append the new one.
        grep -v '^export CHROME_PATH=' "$uenv" > "${uenv}.tmp" 2>/dev/null || true
        mv "${uenv}.tmp" "$uenv"
        printf 'export CHROME_PATH=%q\n' "$chrome_path" >> "$uenv"
        export CHROME_PATH="$chrome_path"
        printf "${GREEN}✓ Set CHROME_PATH → ${chrome_path}${NC}\n"
        printf "  ${DIM}Persisted to ${uenv}; takes effect on the next ${BOLD}bbx start${NC}${DIM}.${NC}\n"
    }

    # Chrome-for-Testing platform token + the binary path inside the zip.
    cft_platform() {
        local os arch
        os="$(uname -s)"; arch="$(uname -m)"
        if [[ "$os" == "Linux" ]]; then echo "linux64"; return 0; fi
        if [[ "$os" == "Darwin" ]]; then
            [[ "$arch" == "arm64" ]] && echo "mac-arm64" || echo "mac-x64"; return 0
        fi
        return 1
    }
    cft_binary_in() {
        # $1 = extract root, $2 = platform
        case "$2" in
            linux64) echo "$1/chrome-linux64/chrome" ;;
            mac-arm64) echo "$1/chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing" ;;
            mac-x64) echo "$1/chrome-mac-x64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing" ;;
        esac
    }

    # Resolve a milestone (e.g. 131) or full version to a full CfT version.
    resolve_cft_version() {
        local want="$1"
        if [[ "$want" =~ ^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$ ]]; then echo "$want"; return 0; fi
        # Milestone → latest known-good full version for that milestone.
        local api="https://googlechromelabs.github.io/chrome-for-testing/latest-versions-per-milestone.json"
        local json
        json="$(curl -fsSL --max-time 30 "$api" 2>/dev/null)" || return 1
        # Extract .milestones["<want>"].version without a JSON dep.
        printf '%s' "$json" \
          | tr -d '\n' \
          | grep -oE "\"${want}\"[[:space:]]*:[[:space:]]*\{[^}]*\"version\"[[:space:]]*:[[:space:]]*\"[0-9.]+\"" \
          | grep -oE '"version"[[:space:]]*:[[:space:]]*"[0-9.]+"' \
          | grep -oE '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' | head -1
    }

    install_from_zip_cft() {
        local version="$1" platform="$2"
        local url="https://storage.googleapis.com/chrome-for-testing-public/${version}/${platform}/chrome-${platform}.zip"
        local dest="${cft_dir}/${version}"
        printf "${CYAN}Downloading Chrome for Testing ${version} (${platform})…${NC}\n"
        printf "  ${DIM}${url}${NC}\n"
        ensure_unzip || { printf "${RED}'unzip' is required but could not be installed.${NC}\n"; return 1; }
        rm -rf "$dest"; mkdir -p "$dest"
        local zip="${dest}/chrome.zip"
        if ! curl -fSL --max-time 300 -o "$zip" "$url"; then
            printf "${RED}Download failed — is ${version} a real Chrome-for-Testing version?${NC}\n"
            printf "  ${DIM}Browse available versions: https://googlechromelabs.github.io/chrome-for-testing/${NC}\n"
            rm -rf "$dest"; return 1
        fi
        if ! unzip -q -o "$zip" -d "$dest"; then
            printf "${RED}Failed to unzip the download.${NC}\n"; rm -rf "$dest"; return 1
        fi
        rm -f "$zip"
        local bin; bin="$(cft_binary_in "$dest" "$platform")"
        if [[ ! -f "$bin" ]]; then
            printf "${RED}Chrome binary not found in the extracted archive.${NC}\n"; return 1
        fi
        chmod +x "$bin" 2>/dev/null || true
        # macOS: strip the quarantine bit so it launches without a Gatekeeper prompt.
        [[ "$(uname -s)" == "Darwin" ]] && xattr -dr com.apple.quarantine "$dest" 2>/dev/null || true
        persist_chrome_path "$bin"
    }

    install_from_url() {
        local url="$1"
        local tmp; tmp="$(mktemp -d)"
        local file="${tmp}/$(basename "${url%%\?*}")"
        printf "${CYAN}Downloading ${url}…${NC}\n"
        if ! curl -fSL --max-time 300 -o "$file" "$url"; then
            printf "${RED}Download failed.${NC}\n"; rm -rf "$tmp"; return 1
        fi
        case "$file" in
            *.zip)
                # Assume a Chrome-for-Testing-style zip: extract per-user and point at its chrome.
                ensure_unzip || { printf "${RED}'unzip' is required but could not be installed.${NC}\n"; rm -rf "$tmp"; return 1; }
                local dest="${cft_dir}/from-url-$(date +%s 2>/dev/null || echo url)"
                rm -rf "$dest"; mkdir -p "$dest"
                unzip -q -o "$file" -d "$dest" || { printf "${RED}Unzip failed.${NC}\n"; rm -rf "$tmp" "$dest"; return 1; }
                local bin
                bin="$(find "$dest" -type f \( -name chrome -o -name 'Google Chrome*' -o -name chromium -o -name brave -o -name 'Microsoft Edge*' \) -perm -u+x 2>/dev/null | head -1)"
                [[ -z "$bin" ]] && bin="$(find "$dest" -type f -name chrome 2>/dev/null | head -1)"
                if [[ -z "$bin" ]]; then printf "${RED}No browser binary found in the zip.${NC}\n"; rm -rf "$tmp"; return 1; fi
                chmod +x "$bin" 2>/dev/null || true
                persist_chrome_path "$bin"
                ;;
            *)
                printf "${RED}Refusing privileged or opaque browser package: ${file}.${NC}\n" >&2
                printf 'Direct URLs are limited to per-user .zip bundles; use `bbx use-chrome stable` for system packages.\n' >&2
                rm -rf "$tmp"; return 1
                ;;
        esac
        local rc=$?
        rm -rf "$tmp"
        return $rc
    }

    # Install the supported system browser from authenticated package sources.
    # Clears any per-user CHROME_PATH override so the system browser is used.
    install_stable_system() {
        printf "${CYAN}Installing the supported system browser…${NC}\n"
        if [[ "$(uname -s)" == "Darwin" ]]; then
            command -v brew >/dev/null 2>&1 || { printf "${RED}Homebrew required on macOS.${NC}\n"; return 1; }
            brew install --cask google-chrome || return 1
        elif [[ "$(uname -s)" == Linux ]]; then
            [[ "${BBX_SUDOLESS:-false}" != true ]] || {
              printf "${RED}System browser installation is unavailable with BBX_SUDOLESS=true.${NC}\n" >&2
              return 77
            }
            _bbx_bbxdo host.ensure browserbox external || return $?
        else
            printf "${RED}No supported authenticated browser package source.${NC}\n"; return 1
        fi
        # Drop the override so chrome-finder falls back to the freshly-installed system Chrome.
        local uenv="${BB_CONFIG_DIR}/user.env"
        [[ -f "$uenv" ]] && { grep -v '^export CHROME_PATH=' "$uenv" > "${uenv}.tmp" 2>/dev/null; mv "${uenv}.tmp" "$uenv"; }
        printf "${GREEN}✓ Supported system browser installed; CHROME_PATH override cleared.${NC}\n"
    }

    # Dispatch on the argument shape.
    if [[ "$arg" == "stable" || "$arg" == "latest" ]]; then
        install_stable_system
        return $?
    elif [[ "$arg" =~ ^https?:// ]]; then
        install_from_url "$arg"
        return $?
    elif [[ "$arg" =~ ^[0-9]+(\.[0-9]+){0,3}$ ]]; then
        local platform; platform="$(cft_platform)" || { printf "${RED}Unsupported OS for Chrome-for-Testing (use a <url> or BBX_BROWSER_PATH).${NC}\n"; return 1; }
        local full; full="$(resolve_cft_version "$arg")"
        if [[ -z "$full" ]]; then printf "${RED}Could not resolve version '${arg}' to a Chrome-for-Testing build.${NC}\n"; return 1; fi
        install_from_zip_cft "$full" "$platform"
        return $?
    else
        printf "${RED}Unrecognized argument '${arg}'.${NC} Expected a version (131), a URL, or 'stable'.\n"
        return 1
    fi
}

usage() {
    banner
    printf "${BLUE}\t\t\t\t Welcome to the ${CYAN}bbx${BLUE} CLI for BrowserBox!${NC}\n\n"
    printf "${BOLD}Usage:${NC}\n"
    printf "  bbx <command> [options]\n\n"

    printf "${BOLD}SETUP & MANAGEMENT${NC}\n"
    printf "  ${GREEN}uninstall${NC}      Remove all BrowserBox components.\n"
    printf "  ${GREEN}setup${NC}          Configure core options. ${BOLD}bbx setup [--port|-p <p> | --free-port] [--hostname|-h <h>] [--token|-t <t>] [--zeta|-z] [--backend <http|https>] [--flipbook-record <dir>] [--flipbook-description <text>]${NC}\n"
    printf "  ${CYAN}activate${NC}       Activate a license for more users. ${BOLD}bbx activate [number_of_users]${NC}\n"
    printf "  ${GREEN}certify${NC}        Validate your current license status.\n"
    printf "  ${GREEN}update${NC}         Update BrowserBox to a specific or latest version. ${BOLD}bbx update [<version>|--latest-rc]${NC}\n"
    printf "  ${GREEN}use-chrome${NC}     Install a specific browser and use it. ${BOLD}bbx use-chrome <version|url|stable>${NC}\n"
    printf "  ${GREEN}status${NC}         Check the running status of BrowserBox.\n"
    printf '%b\n' "  ${GREEN}vacancy${NC}        Show the current license vacancy snapshot."
    printf "  ${GREEN}logs${NC}           View the logs for the BrowserBox service.\n"
    printf "  ${GREEN}gui${NC}            Install and open the desktop app; prints where it lives. ${BOLD}bbx gui [--reinstall]${NC}\n\n"

    printf "${BOLD}CORE ACTIONS${NC}\n"
    printf "  ${GREEN}start${NC}           Start BrowserBox for the current user. ${BOLD}bbx start [--port|-p <port> | --free-port] [--hostname|-h <hostname>]${NC}\n"
    printf "  ${GREEN}stop${NC}            Stop BrowserBox; [--deploy-flipbook] publishes the entire recording directory.\n"
    printf "  ${GREEN}flipbook-deploy${NC} Publish an existing flipbook directory: bbx flipbook-deploy <dir>.\n"
    printf "                  BBX_FLIPBOOK_DEPLOY_CF=1 also opts in on stop.\n"
    printf "  ${GREEN}start-as${NC}        Run a new instance as a different OS user. ${BOLD}bbx start-as [--temporary] [--port <p> | --free-port] [username]${NC}\n"
    printf "  ${GREEN}stop-user${NC}       Stop a BrowserBox instance for a specific user. ${BOLD}bbx stop-user <username> [delay_seconds]${NC}\n"
    printf "  ${GREEN}fleet${NC}           Allocate and release clean-slate BrowserBox sessions from a Linux user pool. ${BOLD}bbx fleet help${NC}\n\n"

    printf "${BOLD}CROSS-USER EXECUTION${NC}\n"
    printf "  ${CYAN}--for <user>${NC}    Run any supported command on behalf of another user.\n"
    printf "                  The operator provides privilege; the target user owns runtime.\n"
    printf "                  ${BOLD}bbx <command> --for <user> [args...]${NC}\n"
    printf "                  Supported: setup, start, stop, status, ng-start, policy\n\n"

    printf "${BOLD}ADVANCED RUNNERS & TUNNELS${NC}\n"
    printf "  ${GREEN}docker${NC}          Manage a named Docker deployment. ${BOLD}bbx docker help${NC}\n"
    printf "  ${CYAN}cf-start${NC}        Run BrowserBox securely through a Cloudflare tunnel. ${BOLD}bbx cf-start [--port|-p <port> | --free-port]${NC}\n"
    printf "  ${BLUE}zt-start${NC}        Expose BrowserBox on your ZeroTier network.\n"
    printf "  ${PURPLE}tor-start${NC}       Serve BrowserBox as a Tor hidden service. ${BOLD}bbx tor-start [--no-darkweb] [--no-onion]${NC}\n"
    printf "  ${GREEN}ng-start${NC}        Proxy BrowserBox with Nginx.\n"
    printf "  ${GREEN}ng-config${NC}       Print, validate, or safely apply an external Nginx configuration. ${BOLD}bbx ng-config [print|validate|apply]${NC}\n"
    printf "  ${YELLOW}win9x-start${NC}     Run in Windows 9x compatibility mode.\n\n"

    printf "${BOLD}OTHER COMMANDS${NC}\n"
    printf "  --help-json    Machine-readable command catalogue.\n"
    printf "  ${BLUE}${BOLD}automate${NC}       Drive BrowserBox with scripts (coming soon).\n"
    printf "  ${GREEN}policy${NC}         Manage canonical policy bundle. ${BOLD}bbx policy <subcommand>${NC}\n"
    printf "  ${GREEN}--faq${NC}           Display frequently asked questions.\n"
    printf "  ${GREEN}--version${NC}       Show the version of the bbx CLI.\n"
    printf "  ${GREEN}--help${NC}          Show this help screen.\n\n"
    printf "  ${NC}bbx CLI version ${VERSION}  |  © DOSAYGO Corp 2018-2026${NC}\n"
}

# Dispatcher arms that can rewrite /usr/local/bin/bbx finish here instead of
# returning to the file. The install is atomic (see cp_commands_only.sh), so
# the running shell keeps a consistent inode — this is belt and braces against
# any installer that still replaces the script in place.
_bbx_finish_after_self_replace() {
  local rc=$?
  show_policy_footer >&2
  exit $rc
}

_policy_footer_parse() {
    local policy_output
    policy_output=$(cat)
    local flat
    flat=$(printf '%s' "$policy_output" | tr '\n\r\t' '   ')
    if [[ -z "${flat//[[:space:]]/}" || ! "$flat" =~ ^[[:space:]]*\{ ]]; then
      return 1
    fi

    if command -v jq >/dev/null 2>&1; then
      printf '%s' "$policy_output" | jq -r '
        def clean: if . == null or . == "" then "-" else tostring end;
        (
          .status // (if (.policy != null or .baselineId != null or .featureControls != null) then "ready" else "unknown" end)
        ) as $st |
        (.policy // .) as $p |
        (($p.baselineId // .baselineId // "") | clean) as $bl |
        ([($p.featureControls // {}) | to_entries[] | select(.key != "browserChrome" and .value == "deny") | .key] | sort | join(",") | clean) as $dn |
        (([((.resolution.navigationSources // []) | map(.policy.mode // empty)), [($p.navigation.mode // empty)]] | add | unique | map(select(. != "" and . != "open")) | sort | join(",")) | clean) as $nm |
        (($p.featureControls.browserChrome // "") | clean) as $bc |
        (([(.resolution.activeScopes // [])[]] | join("+")) | clean) as $sc |
        ($st | clean), $bl, $dn, $nm, $bc, $sc
      ' 2>/dev/null
      return $?
    fi

    local st="unknown"
    if [[ "$flat" =~ \"policy\"[[:space:]]*:[[:space:]]*\{ ]]; then
      st="ready"
    elif [[ "$flat" =~ \"status\"[[:space:]]*:[[:space:]]*\"invalid\" ]]; then
      st="invalid"
    elif [[ "$flat" =~ \"status\"[[:space:]]*:[[:space:]]*\"absent\" ]]; then
      st="absent"
    elif [[ "$flat" =~ \"baselineId\"[[:space:]]*:[[:space:]]*\"[^\"]+\" ]]; then
      st="ready"
    fi

    local bl
    bl=$(printf '%s' "$flat" | grep -o '"baselineId"[[:space:]]*:[[:space:]]*"[^"]*"' 2>/dev/null | head -n1 | sed 's/.*"\([^"]*\)"$/\1/')
    [[ -n "$bl" ]] || bl="-"

    local dn="" k
    for k in audio automation contextMenu copy devtools downloads paste uploads; do
      if [[ "$flat" =~ \"$k\"[[:space:]]*:[[:space:]]*\"deny\" ]]; then
        dn="${dn:+${dn},}$k"
      fi
    done
    [[ -n "$dn" ]] || dn="-"

    local nav_flat nm=""
    nav_flat=$(printf '%s' "$flat" | sed 's/"privateNetwork"[[:space:]]*:[[:space:]]*{[^}]*}//g')
    if [[ "$nav_flat" =~ \"mode\"[[:space:]]*:[[:space:]]*\"allowlist\" ]]; then
      nm="allowlist"
    fi
    if [[ "$nav_flat" =~ \"mode\"[[:space:]]*:[[:space:]]*\"blocklist\" ]]; then
      nm="${nm:+${nm},}blocklist"
    fi
    [[ -n "$nm" ]] || nm="-"

    local bc
    bc=$(printf '%s' "$flat" | grep -o '"browserChrome"[[:space:]]*:[[:space:]]*"[^"]*"' 2>/dev/null | head -n1 | sed 's/.*"\([^"]*\)"$/\1/')
    [[ -n "$bc" ]] || bc="-"

    local scopes_raw sc=""
    scopes_raw=$(printf '%s' "$flat" | grep -o '"activeScopes"[[:space:]]*:[[:space:]]*\[[^]]*\]' 2>/dev/null | head -n1)
    if [[ "$scopes_raw" == *'"global"'* ]]; then
      sc="global"
    fi
    if [[ "$scopes_raw" == *'"user"'* ]]; then
      sc="${sc:+${sc}+}user"
    fi
    [[ -n "$sc" ]] || sc="-"

    printf '%s\n%s\n%s\n%s\n%s\n%s\n' "$st" "$bl" "$dn" "$nm" "$bc" "$sc"
}

show_policy_footer() {
    # Single place that decides whether the advisory footer prints. Callers
    # just call it; they do not re-test the flag.
    if [[ -n "${BBX_SKIP_POLICY_FOOTER:-}" ]]; then
      return 0
    fi
    local status="unknown"
    local baseline=""
    local denied=""
    local nav_modes=""
    local browser_chrome=""
    local scopes=""
    local color=""
    local label=""
    local desc=""
    
    # Check if browserbox supports policy command
    if command -v bbpolicy >/dev/null 2>&1 || command -v browserbox >/dev/null 2>&1; then
      local policy_output=""
      local policy_rc=0
      if _bbx_for_active; then
        if command -v bbpolicy >/dev/null 2>&1; then
          policy_output=$(_tu_run bbpolicy show 2>&1) || policy_rc=$?
        else
          policy_output=$(_tu_run browserbox policy show 2>&1) || policy_rc=$?
        fi
      elif command -v bbpolicy >/dev/null 2>&1; then
        policy_output=$(bbpolicy show 2>&1) || policy_rc=$?
      else
        policy_output=$(browserbox policy show 2>&1) || policy_rc=$?
      fi
      
      if [[ $policy_rc -ne 0 || ! "$policy_output" =~ ^[[:space:]]*\{ ]] && \
         printf '%s' "$policy_output" | grep -q "Unknown command\|not found\|unavailable"; then
        # Policy not supported in this version
        color="${RED}"
        label="unsupported"
        desc="policy not available in this BrowserBox version"
        printf "\n"
        printf "  ${color}■${NC} Policy: ${color}${label}${NC} — ${desc}\n"
        printf "    Update BrowserBox to enable policy controls: ${BOLD}bbx update${NC}\n\n"
        return
      fi
      
      local parsed_footer=""
      if [[ $policy_rc -eq 0 ]]; then
        parsed_footer=$(printf '%s' "$policy_output" | _policy_footer_parse) || policy_rc=$?
      fi
      if [[ $policy_rc -eq 0 && -n "$parsed_footer" ]]; then
        {
          IFS= read -r status
          IFS= read -r baseline
          IFS= read -r denied
          IFS= read -r nav_modes
          IFS= read -r browser_chrome
          IFS= read -r scopes
        } <<< "$parsed_footer"
        [[ "$baseline" == "-" ]] && baseline=""
        [[ "$denied" == "-" ]] && denied=""
        [[ "$nav_modes" == "-" ]] && nav_modes=""
        [[ "$browser_chrome" == "-" ]] && browser_chrome=""
        [[ "$scopes" == "-" ]] && scopes=""
      fi
    else
      # browserbox not installed
      color="${YELLOW}"
      printf "\n"
      printf "  ${color}■${NC} Policy: ${color}not installed${NC} — install BrowserBox to enable policy controls\n\n"
      return
    fi
    
    # Determine color and label from the resolved policy state, not baselineId alone
    if [[ "$status" == "absent" ]]; then
      color="${YELLOW}"
      label="no policy"
      desc="default allow-all"
    elif [[ "$status" == "invalid" ]]; then
      color="${RED}"
      label="invalid"
      desc="policy invalid; enforcing fail-closed"
    elif [[ "$status" == "ready" ]]; then
      local denied_count=0
      if [[ -n "$denied" ]]; then
        local _d_rest="$denied"
        denied_count=1
        while [[ "$_d_rest" == *,* ]]; do
          denied_count=$((denied_count + 1))
          _d_rest="${_d_rest#*,}"
        done
      fi

      local restrictions_desc=""
      if [[ -n "$nav_modes" ]]; then
        restrictions_desc="navigation ${nav_modes//,/\/}"
      fi
      if [[ $denied_count -gt 0 ]]; then
        local denied_part
        if [[ $denied_count -le 3 ]]; then
          denied_part="${denied//,/, } denied"
        else
          denied_part="${denied_count} features denied"
        fi
        restrictions_desc="${restrictions_desc:+${restrictions_desc}, }${denied_part}"
      fi
      if [[ "$browser_chrome" == "always-hide" ]]; then
        restrictions_desc="${restrictions_desc:+${restrictions_desc}, }chrome hidden"
      fi

      if [[ "$baseline" == *"regulated"* && "$nav_modes" == "allowlist" && $denied_count -ge 8 && "$browser_chrome" != "always-hide" ]]; then
        color="${PURPLE}"
        label="regulated"
        desc="navigation restricted, features locked"
      elif [[ "$baseline" == *"regulated"* && -n "$restrictions_desc" ]]; then
        color="${PURPLE}"
        label="regulated"
        desc="$restrictions_desc"
      elif [[ "$baseline" == *"compat"* && -z "$restrictions_desc" ]]; then
        color="${GREEN}"
        label="compat"
        desc="open navigation, all features enabled"
      elif [[ -n "$restrictions_desc" ]]; then
        color="${BLUE}"
        label="custom"
        desc="$restrictions_desc"
      else
        color="${BLUE}"
        label="custom"
        desc="custom policy active"
      fi

      if [[ "$scopes" == *global* ]]; then
        desc="${desc} (${scopes})"
      fi
    else
      color="${YELLOW}"
      label="unknown"
      desc="could not read policy state"
    fi
    
    printf "\n"
    local policy_principal="${BBX_FOR_USER:-$(id -un)}"
    printf "  ${color}■${NC} Policy for ${BOLD}%s${NC}: ${color}${label}${NC} — ${desc}\n" "$policy_principal"
    printf "    Run ${BOLD}bbx policy${NC} to view or change what's allowed.\n\n"
}

# Override: AR-R4 — The 4000-Line File
# Reason: bbx.sh is the shipped standalone Unix CLI and already owns sudo and
#         --for principal switching; scoped policy dispatch must cross that
#         boundary without adding a parallel launcher.
# Risk: Adds policy-specific routing to an already oversized shell file.
# Mitigation: Keep only argument/principal routing here; policy storage,
#             resolution, validation, and enforcement remain in focused JS
#             modules with direct tests.
_policy_scope_arg() {
  local previous="" arg
  for arg in "$@"; do
    if [[ "$previous" == "--scope" ]]; then
      printf '%s' "$arg"
      return 0
    fi
    case "$arg" in
      --scope=*) printf '%s' "${arg#--scope=}"; return 0 ;;
    esac
    previous="$arg"
  done
  printf 'user'
}

_run_policy_cli() {
  local -a policy_command=()
  if command -v bbpolicy >/dev/null 2>&1; then
    policy_command=("$(command -v bbpolicy)")
  elif command -v browserbox >/dev/null 2>&1; then
    policy_command=("$(command -v browserbox)" policy)
  else
    printf "${RED}Policy command unavailable: install BrowserBox first.${NC}\n"
    return 1
  fi

  local scope subcommand
  scope="$(_policy_scope_arg "$@")"
  subcommand="${1:-help}"

  if _bbx_for_active; then
    if [[ "$scope" == "global" ]]; then
      printf "${RED}Error: --for cannot be combined with --scope global; global policy is not user-owned.${NC}\n"
      return 1
    fi

    # Managed Chrome policy is a host mutation for one exact target account.
    # The typed admin.for.policy grammar has already bound --user to that
    # target; perform the mutation in the authenticated root wrapper rather
    # than asking the runtime account to acquire host authority.
    if [[ "$subcommand" == managed-profile ]]; then
      local -a managed_args=("$@")
      local managed_has_user="" managed_arg
      for managed_arg in "${managed_args[@]}"; do
        [[ "$managed_arg" == --user || "$managed_arg" == -u ]] && managed_has_user=true
      done
      [[ -n "$managed_has_user" ]] || managed_args+=(--user "$BBX_FOR_USER")
      "${policy_command[@]}" "${managed_args[@]}"
      return $?
    fi

    # A policy file commonly lives in the operator's private home. Stream it
    # to the target CLI so user-scoped set/validate does not depend on the
    # target account being able to read the operator's path.
    if [[ "$subcommand" == "set" || "$subcommand" == "validate" ]]; then
      local -a delegated_args=("$@")
      local source_file="" index
      for (( index=0; index < ${#delegated_args[@]}; index++ )); do
        if [[ "${delegated_args[$index]}" == "--file" || "${delegated_args[$index]}" == "-f" ]]; then
          source_file="${delegated_args[$((index + 1))]:-}"
          if [[ -n "$source_file" && "$source_file" != "-" ]]; then
            [[ -r "$source_file" ]] || {
              printf "${RED}Error: policy source is not readable: %s${NC}\n" "$source_file"
              return 1
            }
            delegated_args[$((index + 1))]="-"
            _tu_run "${policy_command[@]}" "${delegated_args[@]}" < "$source_file"
            return $?
          fi
          break
        fi
      done
    fi
    _tu_run "${policy_command[@]}" "$@"
    return $?
  fi

  case "$subcommand:$scope" in
    init:global|reset:global|set:global)
      if (( EUID == 0 )); then
        "${policy_command[@]}" "$@"
      elif [[ -n "$SUDO" ]]; then
        $SUDO env "PATH=${BBX_DELEGATE_PATH_PREFIX:-/usr/local/bin:/usr/bin:/bin}" \
          "${policy_command[@]}" "$@"
      else
        "${policy_command[@]}" "$@"
      fi
      ;;
    *) "${policy_command[@]}" "$@" ;;
  esac
}

faq() {
    printf "${BOLD}${CYAN}BrowserBox CLI - Frequently Asked Questions${NC}\n\n"

    printf "${BOLD}1) How do I run multiple BrowserBox instances?${NC}\n"
    printf "   First, ensure your license has enough seats for multiple users.\n"
    printf "   Then use the ${GREEN}start-as${NC} command to run a new instance under a different OS user.\n"
    printf "   Example: ${BOLD}bbx start-as browserbox_user2 8081${NC}\n"
    printf "   ${YELLOW}Important:${NC} Make sure the ports you specify for each instance are unique and do not overlap.\n\n"

    printf "${BOLD}2) How do I see whether a license seat is currently available?${NC}\n"
    printf '%b\n' "   Run ${BOLD}bbx vacancy${NC}. It queries the current license-server vacancy snapshot and prints any local reservation metadata."
    printf "   It reports occupancy totals when supplied by the authority; a vacancy-only fallback cannot identify current holders or lease expiry.\n\n"

    # Add more FAQs here as needed
    # printf "${BOLD}2) Another question?${NC}\n"
    # printf "   Answer to the other question.\n\n"
}

activate() {
  local seats="${1:-1}"
  local session_id=$(openssl rand -hex 16)
  local metadata=$(printf '{"session_id":"%s"}' "$session_id")
  local client_ref_id=$(echo -n "$metadata" | base64 | tr '+/' '-_' | tr -d '=')
  local buy_url="https://browse.cloudtabs.net/l?cri=$client_ref_id&quantity=$seats"

  banner
  printf "${YELLOW}Launching Stripe Pricing Table to buy a license for $seats seat(s)...${NC}\n"
  printf "Visit this URL if the browser doesn't open:\n"
  draw_box "$buy_url"

  if command -v xdg-open >/dev/null 2>&1; then
    xdg-open "$buy_url" 2>/dev/null
  elif command -v open >/dev/null 2>&1; then
    open "$buy_url" 2>/dev/null
  else
    printf "${RED}Couldn’t open browser. Please visit the URL above manually.${NC}\n"
  fi

  printf "${YELLOW}Waiting for payment and provisioning (this may take a few minutes)...${NC}\n"

  local attempts=0
  local max_attempts=240
  local poll_interval=10  # 5 seconds
  local spinner_interval=1  # 0.5 seconds
  local spinner_chars=$(printf "|/-\|")
  local spinner_idx=0
  local counter=0
  local state="unvisited"
  local license_key=""
  local seats_provisioned=0
  local total_seats=0

  trap 'printf "\nInterrupted\n"; exit 1' INT TERM

  while [ $attempts -lt $max_attempts ]; do
    if [ $((counter % spinner_interval)) -eq 0 ]; then
      spinner_idx=$(( (spinner_idx + 1) % 4 ))
      local spinner="${spinner_chars:$spinner_idx:1}"
    fi

    if [ $((counter % poll_interval)) -eq 0 ]; then
      local response=$(curl --connect-timeout 7 -s "https://browse.cloudtabs.net/api/license-status?session_id=$session_id")
      state=$(echo "$response" | jq -r '.state // "unvisited"')
      license_key=$(echo "$response" | jq -r '.license_key // ""')
      seats_provisioned=$(echo "$response" | jq -r '.seats_provisioned // 0')
      total_seats=$(echo "$response" | jq -r '.total_seats // 0')
      attempts=$((attempts + 1))
    fi

    case "$state" in
      "unvisited")
        printf "\r${BLUE}Status: Waiting for you to visit the payment page [${attempts}/${max_attempts}]${NC} %s                " "$spinner"
        ;;
      "visited_unpaid")
        printf "\r${BLUE}Status: Awaiting payment confirmation [${attempts}/${max_attempts}]${NC} %s                " "$spinner"
        ;;
      "paid_unprovisioned")
        printf "\r${BLUE}Status: Payment received, provisioning $total_seats seats [${attempts}/${max_attempts}]${NC} %s                " "$spinner"
        ;;
      "provisioned_complete")
        printf "\n"
        LICENSE_KEY="$license_key"
        SEATS="$total_seats"
        save_config
        printf "${GREEN}Success! License key: $LICENSE_KEY, $SEATS seats fully provisioned.${NC}\n"
        draw_box "BrowserBox is ready to use with $SEATS seats!"
        trap - INT TERM
        return 0
        ;;
      *)
        printf "\n${RED}Error: Unknown state (${state})${NC}\n"
        trap - INT TERM
        return 1
        ;;
    esac

    sleep 0.5
    counter=$((counter + 1))
  done

  printf "\n${RED}Timeout: Provisioning took too long. Check your email for updates.${NC}\n"
  trap - INT TERM
  return 1
}

# Chrome guard: commands that launch BrowserBox require a browser
_needs_chrome() {
  case "$1" in
    run|start|restart|run-as|start-as|ng-run|ng-start|tor-run|tor-start|zt-run|zt-start|cf-run|cf-start|win9x-run|win9x-start)
      return 0 ;;
    *) return 1 ;;
  esac
}

_has_chrome() {
  if [[ -n "${CHROME_PATH:-}" && -x "${CHROME_PATH}" ]]; then
    return 0
  fi
  local candidates=(
    google-chrome-stable google-chrome chromium-browser chromium
    /Applications/Google\ Chrome.app/Contents/MacOS/Google\ Chrome
  )
  for c in "${candidates[@]}"; do
    command -v "$c" >/dev/null 2>&1 && return 0
  done
  return 1
}

# Library mode: expose the complete function surface to focused tests without
# running the agreement check, update check, or command dispatch.
if [[ -n "${BBX_LIB_MODE:-}" ]]; then
  return 0 2>/dev/null || exit 0
fi

# fleet handles the agreement itself (interactively at init; JSON-safe
# machine paths must not block on the interactive prompt).
[ "$1" != "uninstall" ] && [ "$1" != "fleet" ] && check_agreement

# System-changing commands belong to an operator, not the Internet-facing
# runtime principal. `--for` authenticated that operator during argument
# normalization; ordinary run/start/status paths deliberately do not require
# blanket sudo and keep only their separately reviewed audio capability.
if ! _bbx_for_active; then
  case "${1:-}" in
    uninstall|update|tor-run|tor-start|zt-run|zt-start)
      _bbx_require_operator_sudo || exit 1
      ;;
    ng-config)
      # print/validate only read the caller-owned BrowserBox configuration.
      # Applying the rendered config crosses into host nginx authority.
      [[ "${2:-print}" != apply ]] || _bbx_require_operator_sudo || exit 1
      ;;
  esac
fi
# Call check_and_prepare_update with the first argument.
#
# Updating is two-phase by design. Phase one (download and prepare) runs in a
# background fork and installs nothing. Phase two (install the prepared build)
# runs here — foreground, ahead of the dispatcher, so it is never concurrent
# with the command the user typed. `bbx update` is the one path that does both
# in one go, by explicit request.
#
# On a successful phase two this re-execs the freshly installed wrapper with
# the original argv, so the requested command runs wholly on the new version
# rather than old-script-drives-new-binary. If the re-exec cannot happen the
# call simply returns and the command runs on this script, which stays coherent
# because every executable is replaced by rename, never written in place.
if [[ -z "$BBX_NO_UPDATE" && "${BBX_SUDOLESS:-false}" != true ]]; then
  # The updater installs signed bytes into root-owned locations. A runtime user
  # with only the narrow renice rule cannot stage an update; a root or
  # authenticated operator can. Existing operator-managed installs retain
  # their update behavior without restoring unrestricted runtime sudo.
  if [[ "$EUID" -eq 0 ]] || { command -v sudo >/dev/null 2>&1 && sudo -n true 2>/dev/null; }; then
    check_and_prepare_update "$1"
  fi
fi

if _needs_chrome "${1:-}"; then
  load_config
  if ! _has_chrome; then
    printf "${RED}Chrome/Chromium is not installed.${NC}\n"
    printf "BrowserBox requires a Chrome-family browser to run.\n"
    printf "Install it with:  ${BOLD}browserbox --full-install <hostname> <email>${NC}\n"
    exit 1
  fi
fi

if _bbx_for_active; then
  case "${1:-}" in
    setup|run|start|stop|status|ng-run|ng-start|policy) ;;
    *)
      printf "${RED}Error: --for is not supported by command '%s'.${NC}\n" "${1:-}"
      printf "  Supported: setup, start, stop, status, ng-start, policy.\n"
      exit 1
      ;;
  esac
fi

case "$1" in
    install)
      printf "${YELLOW}Installation now uses the standalone installer:${NC}\n"
      printf "  ${BOLD}curl --proto '=https' --tlsv1.2 -fsSLO https://browserbox.io/install.sh && bash install.sh${NC}\n"
      exit 0
      ;;
    uninstall) shift 1; uninstall "$@";;
    setup) shift 1; _bbx_setup_explicit=1; setup "$@";;
    certify) shift 1; certify "$@";;
    run|start) shift 1; run "$@";;
    restart) shift 1; restart "$@";;
    stop) shift 1; stop "$@";;
    flipbook-deploy)
      shift
      if [[ $# -ne 1 || -z "$1" ]]; then
        printf '%s\n' 'Usage: bbx flipbook-deploy <dir>' >&2
        exit 2
      fi
      BBX_FLIPBOOK_DIR="$1" flipbook_deploy_cf_pages
      ;;
    stop-user) shift 1; stop_user "$@";;
    logs) shift 1; logs "$@";;
    update) shift 1; update "$@"; _bbx_finish_after_self_replace;;
    update-background) shift 1; update_background "$@";;
    use-chrome) shift 1; use_chrome "$@";;
    activate) shift 1; activate "$@";;
    status) shift 1; status "$@";;
    vacancy) shift 1; vacancy "$@";;
    run-as|start-as) shift 1; run_as "$@";;
    fleet) shift 1; fleet_main "$@";;
    gui) shift 1; gui "$@" || exit $?;;
    help)
      shift 1
      case "${1:-}" in
        fleet) fleet_help;;
        *) usage;;
      esac
      ;;
    tor-run|tor-start) shift 1; banner_color=$PURPLE; tor_run "$@";;
    zt-run|zt-start) shift 1; banner_color=$BLUE; zt_run "$@";;
    cf-run|cf-start) shift 1; banner_color=$CYAN; cf_run "$@";;
    ng-run|ng-start) shift 1; banner_color=$GREEN; ng_run "$@";;
    ng-config) shift 1; banner_color=$GREEN; ng_config "$@";;
    # Docker commands intentionally disabled while BrowserBox is distributed
    # as a binary-first product. Keep the implementation above for a future re-enable.
    # docker-run|docker-start) shift 1; docker_run "$@";;
    # docker-stop) shift 1; docker_stop "$@";;
    win9x-run|win9x-start) shift 1; banner_color=$YELLOW; win9x_run "$@";;
    policy)
      shift 1
      BBX_SKIP_POLICY_FOOTER=1
      _run_policy_cli "$@" || exit $?
      ;;
    --version|-v) shift 1; version "$@";;
    --help|-h) shift 1; usage "$@";;
    --faq) shift 1; faq "$@";; 
    "") usage;;
    *) printf "${RED}Unknown command: $1${NC}\n"; usage; exit 1;;
esac
# The command's own status is bbx's status; the advisory footer below must not
# replace it (it used to turn every returned failure into 0).
bbx_command_status=$?

# Always show policy status footer (except for fleet, whose paths are
# non-interactive). Policy status is advisory, so keep command stdout clean.
show_policy_footer >&2
exit "$bbx_command_status"

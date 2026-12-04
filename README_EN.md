# The CompanyS - **Version 1.5.15**

[Tiếng Việt](README_VN.md) | [English](README_EN.md)

If you have a personal account, a work account, and a freelance/side-project account, and you waste valuable time signing in and out whenever switching accounts—this tool is built for you.

### **When accounts switch automatically, all active work continues smoothly without interruption or manual intervention.**

### **Safe and compliant with account switching mechanisms permitted by the IDEs. No modification to IDE source code (Antigravity, ChatGPT app, Claude Code, ...), no API wrapping.**

A native Windows application written in **Go** that lets you manage multiple accounts, monitor quotas in real time, and switch active sessions across supported IDEs (**Antigravity, ChatGPT app, Claude Code, ...**) smoothly and securely. Built with a modern, intuitive **Fyne** desktop GUI, it provides a seamless Zero-Console experience installed cleanly via an official Windows Installer package with automatic background updates.

The application features a built-in **Autonomous Multi-Account Switcher & Failover Daemon** powered by an advanced 3-stage pipeline (v1.0.3.2) with strict anti-thrashing safety guards. You can easily choose between manual switching (via the **Switch** button on the GUI) and fully autonomous switching (AutoSwitch). When AutoSwitch is enabled, the daemon monitors quota availability, detects exhaustion, performs in-memory backoff retries, filters out marginal candidates, and seamlessly fails over to the most optimal backup account using the **Burn-down Sorter** algorithm—keeping your coding flow uninterrupted.

## Key Highlights & User Experience

- **Native Frameless Window & Graceful Exit:**
  - Native Windows frameless window controls (instant first-click response, Aero Snap, edge resizing, and Windows 11 rounded corners/dark frame).
  - Ensures background monitoring stops safely and preferences are flushed to disk cleanly whenever closing the main window.
- **Instant Quota Synchronization at Startup (t = 0):**
  - Eliminates the 60-second cold-start delay by pulling fresh, live quota metrics directly from each supported IDE's provider (**Antigravity, ChatGPT app, Claude Code, ...**) in the first second of launching the application.
  - Operates unconditionally whether AutoSwitch is enabled or disabled, immediately populating accurate quota bars and status indicators across all account cards.
  - Instantly triggers autonomous account failover at launch if the active account is already depleted, ensuring seamless, zero-delay recovery without requiring manual user intervention.
- **Intelligent 3-Stage AutoSwitch Algorithm (v1.0.3.2):**
  - **Stage 1 (Detection):** Continuous real-time detection of 429 quota exhaustion errors and proactive background telemetry evaluations.
  - **Stage 2 (Candidate Screening & Anti-Thrashing Guard):** Enforces a strict **> 2%** weekly quota threshold (strictly rejecting all accounts <= 2%) and mandatory "AND" health condition (**5h > 2% AND Weekly > 2%**), completely eliminating rapid oscillating account switching loops (**Thrashing / Flapping Loop**).
  - **Stage 3 (Burn-down Sorter & Safe Preflight):** Rotates to the optimal backup account prioritizing the lowest healthy weekly quota (`w1 < w2`), with preflight quota validation ensuring the account is active and fresh before switching.
- **Intuitive Account Grid:** View your accounts at a glance with clear, distinctive status badges:
  - `[Active]`: Currently active account inside the corresponding IDE (**Antigravity, ChatGPT app, Claude Code, ...**).
  - `[Switch]`: Switch to this account instantly with a single click.
  - `[Needs OAuth]`: Reminds you to log into the IDE to grant authorization.
- **Safe Delete Button:** Clean up inactive accounts easily. Includes a danger confirmation dialog to protect against accidentally deleting the active account.
- **Autonomous AutoSwitch Toggle:** Seamlessly toggle automated account failover when quota is exhausted, ensuring non-stop developer productivity.
- **Real-Time Status Bar:** Live updates of the system state (`IDLE`, `EVALUATING`, `SWITCHING`, `SWITCHED`...).
- **Comprehensive Quota Dashboard:** Visually track remaining quota percentages across supported IDEs and AI providers (**Antigravity, ChatGPT app, Claude Code, ...**) for both 5-hour and Weekly reset windows. Progress bars dynamically shift color based on availability (green: plentiful, yellow: moderate, red: near exhaustion).
- **Instant Quota & Account Refresh:** Refresh the entire list or individual accounts in a split second.
- **3 Modern Themes:** Switch between **Dark**, **Light**, and **Warm** themes to suit your viewing preference.
- **Always-on-Top Pinning:** Keep the switcher floating on top while working to keep an eye on quotas.
- **Taskbar Minimization:** Minimize directly to the Windows Taskbar (with automatic quote-strip pause while minimized) and restore cleanly without losing maximized state.

## Installation & Getting Started

### 1. Official Windows Distribution (MSI Installer)

The application is distributed via official GitHub Releases as a versioned Windows Installer (`The_CompanyS_<version>-windows-amd64.msi`) with a Zero-Console desktop experience:
- Download `The_CompanyS_<version>-windows-amd64.msi` from the official **Releases** page and verify SHA-256 against `checksums.txt`.
- Run the installer to install cleanly (preserving user settings on upgrades) and launch the GUI.
- Subsequent updates check and install automatically via GitHub Releases.

### 2. Quick Start Guide

1. **Save an Account:** Sign in to your account inside your target IDE (**Antigravity**, **ChatGPT app**, **Claude Code**, ...), open The CompanyS, and click **Account List** to capture the active session. Repeat for any additional accounts.
2. **Switch Manually:** Click the **Switch** button on any saved account card to switch your active working account.
3. **Switch Automatically:** Turn on the **AutoSwitch** toggle. The application will monitor your quota and automatically rotate to the best available backup account when limits are reached—without manual input.

## Safety, Security & License

- **Local Account Privacy:** All account session data and OAuth tokens are stored securely on your local machine and never sent to third-party servers. Network checks are used strictly for IDE/account quota operations and official application updates via GitHub Releases.
- **Standard-Compliant:** The switching mechanism complies with the account switching conventions permitted by the supported IDEs (**Antigravity, ChatGPT app, Claude Code, ...**). It does not alter IDE source code or binaries and does not use API proxy wrappers.
- **Commercial License:** Copyright (c) 2026 Tam Nguyen / CheapApp. All Rights Reserved. Proprietary commercial software (not open-source or freeware). See [`LICENSE`](LICENSE).

## 📜 Release History

## [Version 1.5.15] - 2026-12-04
- **Integrated `ceo-kit` multi-agent workflow engine (`cmd/ceo-kit`):** Bundles the standalone `ceo-kit` CLI and MCP server inside **The CompanyS** installers across Windows, macOS, and Linux with embedded workflow skills, templates, and references plus automatic IDE MCP/instruction provisioning.
- **`ModuleHome`, 3D Raised Keycap tabs & `Company → Software Room` interactive guide UI:** Adds the new `ModuleHome` landing screen, clickable `BrandHomeButton`, tactile **3D Raised Keycap** module switcher tabs (`Accounts Manager` & `Company — Software Room`), and an interactive 4-tab bilingual EN/VI **Software Room** guide workspace (including the bilingual reference-only notice in Tab 4).
- **Pre-release auto-update, legacy upgrade & provisioning hardening:** Replaces nested `msiexec /x` with native WiX v5 `<Upgrade>` clean removal of legacy `CEO Plugin` MSI plus `RetireLegacyEngine` (preventing `1618` hangs and preserving active IDE MCP sessions), isolates provisioning errors per IDE and shell RC with `provision.log` (routed outside `.app` on macOS to preserve `codesign`), makes Windows `PATH` broadcast timeouts non-fatal, syncs POSIX `~/.local/bin/ceo-kit` symlinks immediately on in-place updates, and enforces `"ceo-kit-"` Unix lock hygiene.
- **Release packages:** Canonical Windows (`The_CompanyS_1.5.15-windows-amd64.msi`), Linux (x64 / ARM64), macOS (Apple Silicon / Intel), plus `1.5.14`–`1.5.16` legacy auto-updater alias packages (`AS_Auto_Switcher_1.5.15-*`), installation script, and unified checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.14] - 2026-12-02
- **Rebrand to `The CompanyS` & Rev-4 zero-data-loss Hop-1 OS cutover:** Rebrands **AS Auto Switcher** to **The CompanyS** across the app, executable, installers, data paths, and public release channel (`CheapApp-The-CompanyS-releases`), with **3-layer SHA-256 verified zero-data-loss backup & migration** (plus automatic next-version backup retirement), **Hop-1 POSIX OS cutover** via hardened single-SSOT `install.sh`, and a **3-version compatibility alias bridge (`1.5.14`–`1.5.16`)** for seamless auto-updates from `<= 1.5.13`.
- **Multi-Module Application Shell & 22px Module Tab Bar:** Adds the Option A Multi-Module Shell with a 22px Module Tab Bar (`[ The CompanyS ]` | `[ Accounts Manager ]`) under the Topbar, Keep-Alive viewport switching between the centered `The CompanyS` home workspace and `Accounts Manager`, contextual Mask toggle visibility, shell-owned version SSOT, footer isolation, and Dark/Light/Warm + EN/VI sync.
- **`the_life` 145 shuffled bilingual quotes & anti-repeat startup:** Expands the ambient quote strip to 145 English/Vietnamese quotes with canonical `QuoteIdentity` mapping and crypto-seeded anti-repeat random startup (`quote_state.json`).
- **Modular architecture (Waves 1–5) & `ui/compat.go` / QA cleanup:** Completes package modularization across `internal/engines/antigravity` and `ui/*`, removes 16 zero-caller `ui/compat.go` facades plus verified dead helpers/re-exports, repairs i18n tray coverage keys, and cleans up 21 obsolete UI probes.
- **Release packages:** Canonical Windows (`The_CompanyS_1.5.14-windows-amd64.msi`), Linux (x64 / ARM64), macOS (Apple Silicon / Intel), plus `1.5.14`–`1.5.16` legacy auto-updater alias packages (`AS_Auto_Switcher_1.5.14-*`), installation script, and unified checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.13] - 2026-11-29
- **Centered Topbar Telegram support button (`Support:` / `Hỗ trợ:`):** Adds a quick-access Telegram community & support button right in the window Topbar that opens `https://t.me/Cheap_App_group` in your default browser on click, with bilingual labels, Dark/Light/Warm theme adaptation, compact-width layout support, native Windows titlebar drag/hit-test cutouts (`NativeFrame` & `PopupCompat`), and clean hover/tooltip dismissal when the mouse leaves the window.
- **Continuous `the_life` quote marquee while unfocused:** Keeps the ambient quote strip scrolling smoothly while the window is visible in the background as you work in other apps, while keeping Smart Pause active when minimized, hidden in the System Tray, resizing, or showing a modal dialog.
- **Release tooling consolidation:** Moves `publish_release_github.ps1` cleanly into `scripts/` alongside the rest of the release automation scripts.
- **Release packages:** Windows (`AS_Auto_Switcher_1.5.13-windows-amd64.msi`), Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.12] - 2026-11-28
- **Discrete-first GPU priority on Windows (`Discrete GPU -> Onboard iGPU -> Mesa Software`):** Exports native `NvOptimusEnablement` and `AmdPowerXpressRequestHighPerformance` flags in the Windows executable so dual-GPU laptops and hybrid desktops prioritize discrete NVIDIA/AMD GPUs first, falling back automatically to onboard integrated graphics when no discrete GPU is present and to offline Mesa3D `llvmpipe` on virtual machines.
- **Fixed Windows 10 `+31px` button/mouse click offset & modular window strategy split:** Introduces a fail-safe startup frameless mode dispatcher backed by 6 dedicated window modules—retaining native `WS_THICKFRAME | WS_CAPTION` Snap/DWM framing on Windows 11 and discrete-NVIDIA Windows 10 monitors while routing Windows 10 Intel/AMD integrated graphics, MUX-less Optimus laptop panels, virtual machines, and Remote Desktop to a zero-offset `WS_POPUP` compatibility strategy (`0px` render/click offset) with native 8-edge/4-corner border resizing, double-click titlebar maximize (including auto-hide Taskbar support), Always-on-Top, Taskbar/System Tray controls, and instant click responsiveness.
- **Release packages:** Windows (`AS_Auto_Switcher_1.5.12-windows-amd64.msi`), Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.11] - 2026-11-28
- **Direct Chrome OAuth button on `[Needs OAuth]` Antigravity cards:** Turns `[Needs OAuth]` (`[Cần OAuth]`) into a clickable flat amber button that opens Google Chrome directly in the matching Chrome profile (`--profile-directory`, with default-browser fallback and zero intermediate modal), completes isolated Google OAuth2 Loopback + PKCE (`S256`) sign-in with email-mismatch protection straight into the backup account store (without touching active `Antigravity 2.0` Desktop or `agy` CLI sessions), switches the card in place to `[Switch]` + `[ON]`, and refreshes live quota immediately (`0s`).
- **Native Windows frameless surface sync (Intel/AMD/Optimus fix):** Synchronizes the Win32 frameless `WGL–GLFW–Fyne` surface to fix duplicate topbar artifacts and `(+8px, +31px)` right/bottom viewport clipping while keeping native Windows Snap, smooth border resize, rounded corners, and instant first-click response.
- **Offline Mesa3D `llvmpipe` (`26.3.1`) fallback for Proxmox & Windows VMs:** Bundles standalone Mesa3D `llvmpipe` (`26.3.1`) offline inside the Windows `.msi` installer (`bin\mesa\opengl32.dll`) so Proxmox and Windows VMs without hardware OpenGL >= 2.1 launch the GUI automatically offline, with zero impact on physical-GPU PCs, automatic GPU self-healing, `Local\` single-instance fallback, and clean non-zombie startup error exit.
- **Updated Codex empty-state guidance:** Replaces legacy Tab Codex empty-state placeholder text with clear English and Vietnamese onboarding instructions while preserving initialization-error notices across language switches.
- **Release packages:** Windows (`AS_Auto_Switcher_1.5.11-windows-amd64.msi`), Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.10] - 2026-11-27
- **Full Antigravity CLI (`agy`) support (Windows, macOS & Linux):** Captures sessions, switches accounts manually or automatically (Proactive and Reactive AutoSwitch), and continues interrupted CLI work across Windows (`Windows Terminal` / Console), macOS (`Terminal.app` / `iTerm2`), and Linux—working seamlessly whether Antigravity Desktop is closed, not installed, or running alongside the CLI.
- **Unified CLI credential sync, OAuth identity & multi-tab Terminal recovery:** Decodes `"go-keyring-base64:"` keyring payloads, syncs `~/.gemini/antigravity-cli/antigravity-oauth-token` fallback storage, resolves CLI emails once via OAuth into the account store, reads CLI model slugs from `gen_metadata`, detects CLI quota/account errors (`step_type == 17`), protects multi-tab Terminal windows, and relaunches tabs in `Children -> Standalone -> Parents` order with natural stabilization pacing.
- **Instant switch on baseline quota refresh & AI Credit overages notices:** Classifies long-cycle plan baseline quota refresh notices (with a refresh date/time and no short retry countdown) and `enable AI Credit overages` prompts as immediate hard limits (`HardImmediate`), switching accounts right away without wasted retries.
- **Release packages:** Windows (`AS_Auto_Switcher_1.5.10-windows-amd64.msi`), Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.9] - 2026-11-27
- **Antigravity 2.0 session capture (Windows, macOS & Linux):** Captures and switches Antigravity 2.0 sessions across the system keyring and `~/.gemini/jetski-standalone-oauth-token` storage (including large enterprise/OIDC tokens and offline detection when Antigravity is closed), while keeping existing saved credentials compatible.
- **Clean startup & first-action capture:** Fresh launches start cleanly without importing uninvited accounts; clicking **+ Add** or **Refresh List** captures your signed-in Antigravity 2.0 account right away and keeps Chrome-discovered `[Needs OAuth]` accounts separate from signed-in accounts.
- **Instant `0s` quota & accurate card status:** Newly captured Antigravity accounts load live quota percentages immediately, `[Needs OAuth]` cards are never falsely marked active, and accounts deleted while Antigravity is closed do not reappear.
- **Release packages:** Windows (`AS_Auto_Switcher_1.5.9-windows-amd64.msi`), Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.8] - 2026-11-26
- **Close Action Popup:** Clicking `X` or pressing `Alt+F4` opens a themed popup to choose **Minimize to Tray** or **Exit Completely** (`Esc` or clicking outside cancels); the minimize button (`-`) still minimizes directly to the Taskbar.
- **Dynamic System Tray (Windows, macOS & Linux):** The tray icon shows only while hidden in the tray and disappears when restored or exited, with **Open Auto Switcher tool** / **Exit** menu actions, automatic quote-strip pause, and improved Linux tray stability.
- **Single-instance restore from tray:** Launching the app while already running in the tray or minimized restores and focuses the existing window without losing its maximized state.
- **English & Vietnamese support:** Close popup and tray menu follow the active theme and language seamlessly.
- **Release packages:** Windows (`AS_Auto_Switcher_1.5.8-windows-amd64.msi`), Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.7] - 2026-11-25
- **Native Windows frameless window & instant first-click response:** Dragging, resizing, Windows Snap, maximize/restore, and Windows 11 rounded corners/dark frame now run natively on Windows, making controls respond immediately on the first click.
- **Taskbar minimize (System Tray removed):** Minimizing keeps the app directly on the Taskbar, closing exits cleanly, and reopening brings back your existing window without un-maximizing it.
- **Smoother UI, tooltips & quote strip:** Hover tooltips no longer block clicks; account cards refresh smoothly in place with background saving; and the quote strip pauses automatically while minimized, inactive, or resizing.
- **Unified Windows installer naming & one-time manual upgrade:** The Windows installer is now named `AS_Auto_Switcher_1.5.7-windows-amd64.msi`. Windows users on `1.5.6` or earlier need to install `1.5.7` manually once (keeping all accounts and settings); from `1.5.7` onward, automatic updates follow the new naming format seamlessly.
- **Release packages:** Windows (`AS_Auto_Switcher_1.5.7-windows-amd64.msi`), Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.6] - 2026-11-24
- **Instant switch on Terms of Service warnings & long quota limits:** AutoSwitch immediately moves to a healthy backup account on Terms of Service warnings or long-term `429` quota exhaustion, keeps 3 automatic retries for brief `429` spikes, and avoids switching back to flagged accounts.
- **Bold red `WARNING` notice on flagged cards:** Accounts with a Terms of Service warning show a bold red `WARNING` line below the quota table while keeping all action buttons usable, with card height adjusting smoothly.
- **Clearer sign-in status:** Accounts with `401` sign-in errors automatically switch to `[Needs OAuth]`, and the warning line stays hidden when a card is turned off or requires sign-in again.
- **Compact 2-row Antigravity cards:** All current Gemini models are grouped into one `Gemini` row so cards stay compact with 2 rows (`Gemini` and `Claude`), while still opening a dedicated row automatically for any new models that appear in the future.
- **Release packages:** Windows, Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.5] - 2026-11-23
- **Clearer release notes:** The changelog and README release history (English and Vietnamese) are rewritten in plain language focused on what you see in the app.
- **No feature changes** in this version.
- **Release packages:** Windows, Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.4] - 2026-11-23
- **Accurate "LOCKED" labels on Antigravity cards:** All quota rows (Gemini, Claude, Argon, Carbon) now follow the same lock rules, with identical display at startup and after refresh.
- **Fixed false locks:** PRO accounts with 0% Claude weekly quota no longer show a false "LOCKED" in the 5-hour column; Gemini 4 Carbon on PRO without access and Argon/Carbon on FREE correctly show "-- | LOCKED"; outdated data shows "-- | --" instead of a false lock.
- **Release packages:** Windows, Linux (x64 / ARM64), macOS (Apple Silicon / Intel), installation script, and checksums. Note: direct desktop integration on macOS is still awaiting verification on real Mac hardware.

## [Version 1.5.3] - 2026-11-22
- **Smarter auto-continue:** After an Antigravity account switch, only conversations that were running or stopped by quota in the last 5 minutes are resumed; finished or cancelled ones no longer receive "Continue...". Multi-step tasks resume in the right order.
- **Antigravity and Codex work independently:** Auto-continue for each tool runs separately; Codex behavior is unchanged.
- **Release packages:** Windows, Linux, macOS, installation script, and checksums.

## [Version 1.5.2] - 2026-11-22
- **Complete releases for all systems:** Every release ships Windows, Linux (x64 / ARM64), and macOS (Apple Silicon / Intel) packages together, verified with checksums.
- **More reliable installer:** The Linux/macOS installation script verifies the package before downloading, preventing failed downloads.
- **Better stability** of updates across Windows, Linux, and macOS.

## [Version 1.5.1] - 2026-11-22
- **Instant switch when personal quota runs out**, without wasting time on retries.
- **Each conversation keeps its own model** during retries and auto-continue instead of being forced onto the default model.
- **Checks every active conversation** so a depleted model in use is never hidden, and prefers backups that support the needed model.

## [Version 1.5.0] - 2026-11-22
- **More accurate quota & AutoSwitch** for Antigravity and Codex, with clearer separation of 5-hour/weekly limits and FREE/paid accounts. AutoSwitch waits instead of stopping when backups are temporarily unavailable.
- **Codex improvements:** Faster switching when sign-in is required, skips accounts with errors, stops safely when no backup is left.
- **macOS and Linux support (preview)** with a one-line installer that needs no administrator rights, and safer update installation.

## [Version 1.4.11] - 2026-11-21
- **Support for Antigravity 2.34.0+** while staying compatible with older versions.
- **Recognizes new models** such as Gemini 4 Neon and Gemini 3.8 Flash.
- **Recovers the correct active model** when Antigravity's saved settings are out of date.

## [Version 1.4.10] - 2026-11-20
- **Cleaner quote strip:** Removed the top border line and made the strip slightly slimmer, on all themes and tabs.

## [Version 1.4.9] - 2026-11-20
- **More accurate 5-hour + weekly quota** for Claude, and models stay tracked after an in-session switch.
- **Standby wait mode:** AutoSwitch stays on and shows a bilingual footer notice when backups exist but cannot be used yet. Layout fixes for footer notices and language switching.

## [Version 1.4.8] - 2026-11-19
- **Smarter backup selection:** Only backups that support your current model are chosen, preferring the same or a higher plan (ULTRA > PRO > FREE).
- **Better error recognition** for quota, payment, and permission errors, without unnecessary switching on request errors. FREE accounts no longer stall AutoSwitch, and all switching situations are covered.

## [Version 1.4.7] - 2026-11-19
- **Gemini 4 Neon joins the shared Gemini quota row**, keeping account cards simple; Gemini 4 Carbon keeps its own row.

## [Version 1.4.6] - 2026-11-18
- **Real quota for FREE accounts:** Shows actual usage matching Antigravity settings instead of a fixed 100%.

## [Version 1.4.5] - 2026-11-18
- **One quote at a time:** The quote strip shows a single quote at a time and stays smooth when resizing, switching language/theme, or using the tray.

## [Version 1.4.4] - 2026-11-18
- **Bilingual quote strip:** 45 built-in English/Vietnamese quotes scroll above the footer with theme-matched colors, pausing while in the tray.

## [Version 1.4.3] - 2026-11-18
- **Live Codex status** in the Codex tab footer, and the app version shown on both tabs.

## [Version 1.4.2] - 2026-11-18
- **Weekly quota for FREE accounts** with the 7-day reset time for Gemini and Claude.
- **Cleaner "Need OAuth" badge** in the top-right corner of the card.

## [Version 1.4.1] - 2026-11-18
- **Gemini 4 Carbon quota on ULTRA accounts**, clean "--" for unavailable models on PRO/FREE, and AutoSwitch recognizes Carbon.

## [Version 1.4.0] - 2026-11-16
- **Codex chat recovery:** Quota-limited chats are picked up for continuation when switching manually, and recent activity is recognized more reliably.
- **Note:** Live Desktop switching and auto-continue are still awaiting verification in real sessions.

## [Version 1.3.9] - 2026-11-15
- **Single versioned Windows installer** with automatic updates that keep your accounts and settings.
- **One-time manual upgrade:** Users on 1.3.6–1.3.8 need to run the 1.3.9 installer once; later updates are automatic.

## [Version 1.3.8] - 2026-11-14
- **More reliable auto-update:** Hourly checks, automatic retry after network problems, protection for slow connections, and compact logs without personal information.

## [Version 1.3.7] - 2026-11-14
- **License, branding & documentation update** covering supported AI tools and IDEs in English and Vietnamese.

## [Version 1.3.6] - 2026-11-14
- **Built-in auto-update** with a one-click Update button in the title bar.
- **New CA logo** and clearer model quota groups.

## [Version 1.3.5] - 2026-11-10
- **Official Windows installer & system tray** with clean uninstall and quick restore.
- **Codex / ChatGPT Desktop account management** with independent switching and seamless session continuation.
- **Better Antigravity quota tracking** with weekly reset times and more stable failover.

# 📋 Changelog - The CompanyS

All notable changes, new features, improvements, and bug fixes across releases of **The CompanyS** are documented in this file.

---

## [Version 1.5.17] - 2026-12-05

### Visual Product & Architecture Illustrations in Public READMEs, Zero-Code Image Publishing & Legacy Alias Sunset
- **Visual product & architecture illustrations (`assets/readme/*`):** Embeds 4 high-clarity static illustrations across `README.md`, `README_EN.md`, and `README_VN.md`—highlighting the unified **The CompanyS** main interface (`app_home.png`), the **CEO-Kit** multi-agent execution battle formation & lane coordination matrix (`ceo_workflow.png`), the orchestration architecture diagram (`ceo_architecture.png`), and the **Accounts Manager** multi-account quota dashboard (`accounts_manager.jpg`).
- **Zero-Code public image publishing & strict allowlist gates:** Upgrades `scripts/publish_release_github.ps1` (`Get-ReadmeStaticImagePaths`, `Assert-ReadmeReleasePolicy`, `Assert-ZeroCodeReleaseTree`) and `internal/core/version` test suites to verify cross-README image parity and bundle strictly whitelisted lowercase static images under `assets/readme/` into the public Zero-Code release repository with zero source-code exposure and zero broken image links.
- **Completion of `1.5.14`–`1.5.16` legacy alias sunset:** Retires temporary `AS_Auto_Switcher_*` compatibility alias packages now that the 3-version migration bridge (`1.5.14`–`1.5.16`) has completed, streamlining releases from `v1.5.17` onward to canonical `The_CompanyS` packages only.
- **Release packages:** Canonical installers (`The_CompanyS_1.5.17-windows-amd64.msi`, Linux x64/ARM64, macOS Apple Silicon/Intel), installation script (`install.sh`), unified checksum file (`checksums.txt`), and changelog (`change.md`). **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.16] - 2026-12-05

### Dual-Feature Product Documentation (`Company` & `Accounts Manager`) & Single-Changelog SSOT Release Gates
- **Restructured dual-feature `README` documentation (`README.md`, `README_EN.md`, `README_VN.md`):** Highlights both core pillars of **The CompanyS**—**Company (`CEO-Kit` — Multi-Agent AI Orchestration)** (bundled `ceo-kit` CLI & MCP server, 9 specialist lanes, interactive 4-tab Software Room guide) and **Accounts Manager** (instant `t = 0` quota sync, 3-stage Anti-Thrashing AutoSwitch, intuitive account grid)—alongside a clear unified desktop experience overview and step-by-step Quick Start guides for `Company`, Antigravity (5-step setup), and Codex in both English and Vietnamese.
- **Single-Changelog SSOT (`change.md` only) & clean README policy:** Removes duplicated Release History sections from `README.md`, `README_EN.md`, and `README_VN.md` so all release history lives exclusively in `change.md`, keeping all three READMEs concise, up to date on version header sync, and byte-identical between `README.md` and `README_EN.md`.
- **Fail-fast release automation & version test guards:** Enforces Single-Changelog SSOT and clean README policy gates (`Test-ReadmeDocPolicy`, `Test-ReadmeEnglishParity`, `Assert-ReadmeReleasePolicy`) directly inside `scripts/bump_version.ps1`, `scripts/publish_release_github.ps1`, and Go unit/script test suites (`internal/core/version`).
- **Release packages:** Canonical installers (`The_CompanyS_1.5.16-windows-amd64.msi`, Linux x64/ARM64, macOS Apple Silicon/Intel) plus the final `1.5.14`–`1.5.16` legacy auto-updater alias packages (`AS_Auto_Switcher_1.5.16-*`) for seamless upgrade from `<= 1.5.13`, installation script (`install.sh`), and unified checksum file (`checksums.txt`). **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.15] - 2026-12-04

### Integrated `ceo-kit` Workflow Engine, ModuleHome & 3D Raised Keycap Navigation, Company Software Room Guide UI & Auto-Update Hardening
- **Integrated `ceo-kit` multi-agent workflow engine (`cmd/ceo-kit`):** Bundles the standalone `ceo-kit` CLI and MCP server directly inside **The CompanyS** installers across Windows, macOS, and Linux, shipping embedded multi-agent workflow skills, templates, and references with automatic IDE MCP/instruction provisioning (`Antigravity`, `Codex`, `Claude Code`, ...) and unified cross-OS lifecycle management.
- **`ModuleHome` landing screen, 3D Raised Keycap tabs & `Company → Software Room` interactive guide UI:** Introduces the new `ModuleHome` landing hub, clickable `BrandHomeButton`, and tactile **3D Raised Keycap** module switcher tabs (`Accounts Manager` and `Company — Software Room`) alongside an interactive 4-tab bilingual English/Vietnamese **Software Room** guide workspace (Overview, Quick Start, Architecture & Workflow visuals, and Lanes & Commands reference with a bilingual reference-only notice in Tab 4).
- **Pre-release auto-update, legacy upgrade & provisioning hardening:** Uses native WiX v5 `<Upgrade>` clean removal for legacy `CEO Plugin` MSI installations paired with `RetireLegacyEngine` (eliminating nested `msiexec /x` `1618` hangs while preserving active IDE MCP sessions), adds per-IDE and per-shell-RC fail-isolated provisioning with `provision.log` (written outside `.app` on macOS to keep `codesign` intact), makes Windows `PATH` broadcast timeouts non-fatal, synchronizes POSIX `~/.local/bin/ceo-kit` symlinks immediately during in-place updates, and standardizes `"ceo-kit-"` Unix lock hygiene.
- **Release packages:** Canonical installers (`The_CompanyS_1.5.15-windows-amd64.msi`, Linux x64/ARM64, macOS Apple Silicon/Intel) plus `1.5.14`–`1.5.16` legacy auto-updater alias packages (`AS_Auto_Switcher_1.5.15-*`) for seamless upgrade from `<= 1.5.13`, installation script (`install.sh`), and unified checksum file (`checksums.txt`). **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.14] - 2026-12-02

### Rebrand to The CompanyS, Multi-Module Shell & 22px Module Tab Bar, 145 Shuffled Quotes & Modular Architecture Cleanup
- **Rebrand to `The CompanyS` & Rev-4 zero-data-loss Hop-1 OS cutover:** Rebrands **AS Auto Switcher** to **The CompanyS** across the desktop UI, executable (`The_CompanyS.exe` / `The_CompanyS`), installers (`The_CompanyS_1.5.14-windows-amd64.msi`, macOS `The CompanyS.app`, Linux `the-company-s`), registry/data paths, and public release repository (`CheapApp-The-CompanyS-releases`). Protects all existing accounts, credentials, and preferences with **3-layer SHA-256 verified backup & migration** (with automatic next-version backup retirement), **Hop-1 POSIX OS cutover** via a hardened single-SSOT `scripts/install.sh` (LF-only, no `eval`, curl timeouts, Linux icon/desktop cache refresh), and a **3-version compatibility alias bridge (`1.5.14`–`1.5.16`)** so existing `<= 1.5.13` installations auto-update smoothly without manual steps.
- **Multi-Module Application Shell & 22px Module Tab Bar (`[ The CompanyS ]` | `[ Accounts Manager ]`):** Introduces the Option A Multi-Module Application Shell with a compact 22px Module Tab Bar directly beneath the Topbar, separating the centered `The CompanyS` workspace from the `Accounts Manager` workspace (`Antigravity` & `Codex` tabs) inside a Keep-Alive viewport that preserves live state and quotas across switches—with contextual Topbar Mask toggle visibility, shell-owned version SSOT, footer isolation, Dark/Light/Warm theme sync, bilingual English/Vietnamese labels, and clean hover cleanup.
- **`the_life` 145 shuffled bilingual quotes & anti-repeat random startup:** Expands the ambient `the_life` quote marquee to 145 bilingual English/Vietnamese quotes backed by canonical `QuoteIdentity` mapping and cryptographically seeded (`crypto/rand`) shuffle + persisted startup state (`quote_state.json`) so every launch begins on a fresh quote without repeating the previous startup quote.
- **Repository modularization (Waves 1–5) & `ui/compat.go` / dead-code / QA cleanup:** Completes full package modularization across `internal/engines/antigravity` and `ui` (`ui/shared`, `ui/shell`, `ui/updater`, `ui/codex`, `ui/antigravity`, thin root composition), removes 16 zero-caller exported `*App` compat facades in `ui/compat.go` along with verified dead helpers/re-exports, repairs i18n tray coverage keys, and prunes 21 obsolete internal UI probes.
- **Release packages:** Canonical installers (`The_CompanyS_1.5.14-windows-amd64.msi`, Linux x64/ARM64, macOS Apple Silicon/Intel) plus `1.5.14`–`1.5.16` legacy auto-updater alias packages (`AS_Auto_Switcher_1.5.14-*`) for seamless upgrade from `<= 1.5.13`, installation script (`install.sh`), and unified checksum file (`checksums.txt`). **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.13] - 2026-11-29

### Topbar Telegram Support Button & Continuous Unfocused Quote Marquee
- **Centered Topbar Telegram support button (`Support:` / `Hỗ trợ:`):** Adds a quick-access Telegram community & support button directly in the window Topbar that opens `https://t.me/Cheap_App_group` in your default browser on click, with bilingual English/Vietnamese labels, Dark/Light/Warm theme styling, responsive compact layout on narrow windows, native Win32 titlebar drag/hit-test cutouts (`NativeFrame` and `PopupCompat`), and automatic hover/tooltip cleanup when the cursor leaves the window.
- **Continuous `the_life` quote marquee while unfocused:** Keeps the ambient quote strip scrolling smoothly while the window remains visible in the background as you work in other apps, while still pausing automatically when minimized to the Taskbar, hidden in the System Tray, resizing the window, or displaying a modal dialog.
- **Release tooling consolidation:** Consolidates the GitHub release publisher script (`scripts/publish_release_github.ps1`) cleanly under `scripts/` alongside existing release automation scripts.
- **Release packages:** Windows installer (`AS_Auto_Switcher_1.5.13-windows-amd64.msi`), Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.12] - 2026-11-28

### Discrete-First Windows GPU Priority & Zero-Offset Windows 10 Frameless Window Fix
- **Discrete-first GPU priority on Windows (`Discrete GPU -> Onboard iGPU -> Mesa Software`):** Exports native `NvOptimusEnablement` and `AmdPowerXpressRequestHighPerformance` flags in the Windows executable so dual-GPU laptops and hybrid desktops prioritize discrete NVIDIA/AMD GPUs first, falling back automatically to onboard integrated graphics when no discrete GPU is present and to offline Mesa3D `llvmpipe` on virtual machines.
- **Fixed Windows 10 `+31px` button/mouse click offset & modular window strategy split:** Introduces a fail-safe startup frameless mode dispatcher backed by 6 dedicated window modules—retaining native `WS_THICKFRAME | WS_CAPTION` Snap/DWM framing on Windows 11 and discrete-NVIDIA Windows 10 monitors while routing Windows 10 Intel/AMD integrated graphics, MUX-less Optimus laptop panels, virtual machines, and Remote Desktop to a zero-offset `WS_POPUP` compatibility strategy (`0px` render/click offset) with native 8-edge/4-corner border resizing, double-click titlebar maximize (including auto-hide Taskbar support), Always-on-Top, Taskbar/System Tray controls, and instant click responsiveness.
- **Release packages:** Windows installer (`AS_Auto_Switcher_1.5.12-windows-amd64.msi`), Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.11] - 2026-11-28

### Direct Chrome Sign-In on `[Needs OAuth]` Cards, Native Windows Frameless Surface Sync & Offline Mesa3D `llvmpipe` VM Support
- **Direct Chrome OAuth button on `[Needs OAuth]` Antigravity cards:** Turns `[Needs OAuth]` (`[Cần OAuth]`) on Antigravity cards into a clickable flat amber button that opens Google Chrome directly in the matching Chrome profile (`--profile-directory`, with automatic default-browser fallback and zero intermediate modal), completes isolated Google OAuth2 Loopback + PKCE (`S256`) sign-in with email-mismatch protection straight into the backup account store (without disturbing active `Antigravity 2.0` Desktop or `agy` CLI sessions), updates the card in place to `[Switch]` + `[ON]`, and refreshes live quota immediately (`0s`).
- **Fixed duplicate topbar & right/bottom clipping on Intel/AMD/Optimus GPUs:** Synchronizes the Win32 frameless `WGL–GLFW–Fyne` rendering surface on Windows to eliminate duplicate topbar artifacts and `(+8px, +31px)` right/bottom viewport clipping while preserving native Windows Snap, smooth border resizing, rounded corners, and instant first-click response.
- **Offline Mesa3D `llvmpipe` (`26.3.1`) fallback for Proxmox & Windows VMs:** Bundles standalone Mesa3D `llvmpipe` (`26.3.1`) offline inside the Windows `.msi` installer (`bin\mesa\opengl32.dll`) so Proxmox and Windows virtual machines without hardware OpenGL >= 2.1 launch the GUI automatically offline—with zero impact on physical-GPU PCs, automatic GPU self-healing when hardware OpenGL recovers, `Local\` single-instance fallback, and clean non-zombie startup error exit when graphics cannot initialize.
- **Clearer Codex empty-state onboarding guidance:** Replaces legacy Tab Codex empty-state placeholder text with clear English and Vietnamese onboarding instructions while preserving initialization-error notices across language switches.
- **Release packages:** Windows installer (`AS_Auto_Switcher_1.5.11-windows-amd64.msi`), Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.10] - 2026-11-27

### Full Antigravity CLI (`agy`) Support, Multi-Tab Terminal Recovery & Instant Baseline Quota / AI Credit Overages Failover
- **Full Antigravity CLI (`agy`) support across Windows, macOS & Linux:** Captures sessions, switches accounts manually or automatically (Proactive and Reactive AutoSwitch), and automatically continues interrupted CLI work across Windows (`Windows Terminal` and standalone Console), macOS (`Terminal.app` and `iTerm2`), and Linux—working seamlessly whether Antigravity Desktop is closed, not installed, or running side by side with the CLI on the same `Antigravity` tab.
- **Unified CLI credential sync & one-time OAuth identity resolution:** Decodes `"go-keyring-base64:"` keyring entries, keeps the `~/.gemini/antigravity-cli/antigravity-oauth-token` fallback file synchronized when present, resolves CLI account emails via one-time OAuth identity lookup persisted cleanly into the account store, reads active CLI model slugs directly from `gen_metadata`, and detects CLI quota/account limit errors (`step_type == 17`) in real time.
- **Safe multi-tab Terminal protection & ordered session relaunch:** Protects multi-tab Terminal windows and IDE host shells while stopping only active `agy` sessions, then relaunches tabs in `Children -> Standalone -> Parents` order (resuming active tasks automatically and reopening idle sessions cleanly) with natural stabilization pacing.
- **Instant switch on baseline quota refresh & AI Credit overages notices:** Classifies long-cycle plan baseline quota refresh messages (showing a refresh date/time without a short retry countdown) and `enable AI Credit overages` prompts as immediate hard quota limits (`HardImmediate`), switching to a healthy backup account right away with zero wasted retries.
- **Release packages:** Windows installer (`AS_Auto_Switcher_1.5.10-windows-amd64.msi`), Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.9] - 2026-11-27

### Antigravity 2.0 Session Capture, Clean First-Action Onboarding & Instant Quota Display
- **Antigravity 2.0 composite session support (Windows, macOS & Linux):** Captures and switches Antigravity 2.0 sign-in sessions across the system keyring and `~/.gemini/jetski-standalone-oauth-token` composite token storage—including large enterprise/OIDC tokens above Windows Credential Manager's 2,560-byte limit and offline account detection when Antigravity is closed—while preserving existing saved credentials on upgrade.
- **Clean cold startup & first-action session capture:** Opening AS Auto Switcher on a fresh setup starts cleanly with zero uninvited accounts imported automatically; clicking **+ Add** or **Refresh List** captures your signed-in Antigravity 2.0 session right away, updates the open Add Account dialog, and keeps Chrome-discovered `[Needs OAuth]` accounts cleanly separated from signed-in accounts.
- **Instant `0s` quota display on newly captured accounts:** Newly captured Antigravity accounts immediately fetch and display their live quota percentages without waiting for the next background refresh cycle, with quota checks staying aligned to the running Antigravity daemon version.
- **Accurate card status & offline delete protection:** Unauthenticated `[Needs OAuth]` cards are never falsely shown as active, and accounts deleted while Antigravity is closed stay removed instead of reappearing from lingering credentials.
- **Release packages:** Windows installer (`AS_Auto_Switcher_1.5.9-windows-amd64.msi`), Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.8] - 2026-11-26

### Close Action Popup, Dynamic System Tray & Seamless Restore
- **Choose Minimize to Tray or Exit when closing:** Clicking the close button (`X`) or pressing `Alt+F4` opens a themed popup letting you choose **Minimize to Tray** or **Exit Completely** (press `Esc` or click outside to cancel). Using the minimize button (`-`) still minimizes directly to the Taskbar.
- **Dynamic System Tray (Windows, macOS & Linux):** The tray icon appears only while the app is hidden in the system tray and disappears automatically once restored or exited. Restore your window via the tray icon or **Open Auto Switcher tool**, exit cleanly via **Exit**, and enjoy automatic quote-strip pause while hidden in the tray.
- **Restore from tray on relaunch:** Opening AS Auto Switcher while an instance is already running in the system tray or minimized to the Taskbar automatically restores and focuses the existing window without losing its maximized state.
- **Bilingual & theme-aware UI, plus Linux tray stability:** The close popup and tray menu adapt to Dark, Light, and Warm themes and switch cleanly between English and Vietnamese, with improved Linux D-Bus tray label update reliability and post-1.5.7 internal cleanup.
- **Release packages:** Windows installer (`AS_Auto_Switcher_1.5.8-windows-amd64.msi`), Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.7] - 2026-11-25

### Smoother Native Windows Window, Faster First-Click Response & Unified Windows Installer Naming
- **Native Windows frameless window & instant first-click response:** Dragging, edge/corner resizing, Windows Snap, maximize/restore, and Windows 11 rounded corners/dark frame now use native Windows window handling, so controls respond immediately on the first click without flickering or misclicks.
- **Minimize directly to Taskbar (System Tray removed):** Minimizing now keeps the app cleanly on the Windows Taskbar, closing the window exits cleanly, and launching a second instance restores your existing window without un-maximizing it.
- **Smoother cards, tooltips & quote strip:** Hover tooltips no longer steal clicks or leave lingering overlays; account cards update smoothly in place with lighter rendering and background saving; and the quote strip automatically pauses while minimized, hidden, inactive, or resizing.
- **Unified Windows installer naming (`AS_Auto_Switcher_1.5.7-windows-amd64.msi`):** Standardized the Windows MSI package name to match the `-os-arch` convention of Linux and macOS packages, along with stricter sequential versioning and updater verification.
- **One-time manual upgrade (Windows `1.5.6` and earlier):** Users currently on Windows `1.5.6` or older should download and run `AS_Auto_Switcher_1.5.7-windows-amd64.msi` once (all saved accounts and settings are preserved). From `1.5.7` onward, automatic in-app updates work seamlessly with the new installer filename.
- **Release packages:** Windows installer (`AS_Auto_Switcher_1.5.7-windows-amd64.msi`), Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.6] - 2026-11-24

### Faster Recovery from Account Warnings & Cleaner 2-Row Antigravity Cards
- **Instant switch on Terms of Service warnings & long quota limits:** AutoSwitch immediately detects Terms of Service warnings and long-term `429` quota exhaustion and switches to a healthy backup account right away, while keeping up to 3 automatic retries for brief `429` traffic spikes and preventing AutoSwitch from jumping back to flagged accounts.
- **Bold red `WARNING` notice on flagged cards:** Accounts flagged with a Terms of Service warning display a bold red `WARNING` line right below the quota table while keeping all action buttons intact, with card height smoothly expanding and collapsing as needed.
- **Clearer sign-in & card status handling:** Accounts returning a `401` sign-in error automatically switch to `[Needs OAuth]` so they are easy to sign back into, and the warning line is hidden whenever a card is turned off or needs sign-in again.
- **Simpler 2-row Antigravity cards:** All current Gemini models are combined into a single `Gemini` quota row so account cards stay compact with just two rows (`Gemini` and `Claude`), while automatically opening a dedicated row for any new models with separate quotas in the future.
- **Release packages:** Windows installer, Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.5] - 2026-11-23

### Clearer Release Notes
- **Easier-to-read release history:** The changelog and the release history in the README (English and Vietnamese) have been rewritten in plain language, focusing on what you see and use in the app.
- **No feature changes:** This version does not change how the app works; it only improves the release notes.
- **Release packages:** Windows installer, Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.4] - 2026-11-23

### Accurate "LOCKED" Labels on Antigravity Account Cards
- **Consistent lock display:** All quota rows (Gemini, Claude, Argon, Carbon) now follow the same rules to decide whether a model is locked, and the display is identical at startup and after every refresh.
- **No more false lock on Claude (PRO):** PRO accounts whose Claude weekly quota reaches 0% no longer show a false "LOCKED" in the 5-hour column.
- **Correct lock for unavailable models:** Gemini 4 Carbon on PRO accounts without access, and Argon/Carbon on FREE accounts, now show "-- | LOCKED" as expected.
- **Outdated data is not treated as locked:** When quota information is outdated or incomplete, the card shows "-- | --" instead of a false lock.
- **Unchanged:** Cards that are turned off, not signed in, or denied access still show "N/A | N/A".
- **Release packages:** Windows installer, Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.3] - 2026-11-22

### Smarter Auto-Continue After Switching Accounts
- **Only resumes work that was really interrupted:** After an Antigravity account switch, the app only resumes conversations that were running or stopped by a quota limit within the last 5 minutes. Finished or cancelled conversations no longer receive an unwanted "Continue..." message.
- **Correct order for multi-step tasks:** Conversations made of sub-tasks are resumed in the right order (sub-tasks first, then the main conversation).
- **Antigravity and Codex work independently:** Auto-continue for Antigravity and Codex now run fully separately, so changes to one never affect the other. Codex behavior stays exactly the same.
- **Release packages:** Windows, Linux (x64 and ARM64), macOS (Apple Silicon and Intel), installation script, and checksum file. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.2] - 2026-11-22

### Complete Releases for Windows, Linux, and macOS
- **Full package set every release:** Each release now ships installers for Windows, Linux (x64 and ARM64), and macOS (Apple Silicon and Intel) together, all verified with checksums.
- **More reliable Linux/macOS installer:** The installation script checks that a package exists for your system and verifies it before downloading, preventing failed downloads.
- **Better stability across systems:** Improved updater and overall reliability on Windows, Linux, and macOS.
- **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.5.1] - 2026-11-22

### Each Conversation Keeps Its Own Model & Faster Switching
- **Instant switch when personal quota runs out:** When Google reports that your personal quota is exhausted, the app switches accounts right away instead of wasting time on retries.
- **Each conversation keeps its model:** During retries and auto-continue, every conversation keeps the exact model it was using instead of being forced onto the default model. Conversations whose model is not available are skipped.
- **Checks every active conversation:** AutoSwitch now looks at the models of all running conversations, so a depleted model in use is no longer hidden by a healthy default model, and it prefers backup accounts that support the model you need.
- **Release packages:** Windows installer and installation script, with checksums. Windows auto-update remains fully compatible.

---

## [Version 1.5.0] - 2026-11-22

### More Accurate Quota & AutoSwitch, Plus First Steps to macOS and Linux
- **More accurate quota reading:** Better separation between 5-hour and weekly limits and between FREE and paid accounts, for both Antigravity and Codex.
- **AutoSwitch waits instead of stopping:** If backup accounts are only temporarily unavailable, AutoSwitch stays on and waits rather than shutting off.
- **Codex improvements:** Switches faster when an account requires sign-in again, skips accounts with errors, stops safely when no backup is left, and clears tasks stuck for more than 24 hours.
- **macOS and Linux support (preview):** The app, its updater, and installation packages now work on macOS and Linux, including a one-line installer that does not need administrator rights. Updates are installed more safely.
- **Release packages:** Windows installer and installation script, with checksums. Windows auto-update remains fully compatible. **Note:** Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

---

## [Version 1.4.11] - 2026-11-21

### Support for Antigravity 2.34.0 and Newer
- **Works with Antigravity 2.34.0+:** The app reliably detects and connects to newer Antigravity versions while staying compatible with older ones.
- **Recognizes new models:** New models such as Gemini 4 Neon and Gemini 3.8 Flash are now identified correctly.
- **Recovers the correct active model:** When Antigravity's saved settings are out of date, the app still finds the model you are really using for AutoSwitch, retries, and auto-continue.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.10] - 2026-11-20

### Cleaner Quote Strip
- **No top border line:** The quote strip above the footer now blends smoothly into the window without a line on top, and is slightly slimmer. The divider above the status bar is kept, on all themes and both tabs.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.9] - 2026-11-20

### More Accurate Dual Quota, Standby Mode & Layout Fixes
- **More accurate 5-hour + weekly quota:** Claude quota is read correctly regardless of data order, and weekly values no longer hide an exhausted 5-hour limit.
- **Models stay tracked after switching:** Models that temporarily disappear after an in-session switch are still checked by AutoSwitch.
- **Standby wait mode:** When backup accounts exist but cannot be used yet, AutoSwitch stays on and shows a bilingual notice in the footer instead of stopping completely.
- **Layout fixes:** Footer notices are no longer cut off on first display, and switching between English and Vietnamese rearranges toolbars and account cards without overlapping.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.8] - 2026-11-19

### Smarter Backup Account Selection
- **Only compatible backups:** AutoSwitch only picks backup accounts that can use the model you are working with. FREE accounts are excluded from premium-only models, and depleted accounts are skipped.
- **Prefers the same or higher plan:** AutoSwitch prefers backup accounts on the same or a higher plan (ULTRA > PRO > FREE), falling back to other accounts when needed.
- **Better error recognition:** Quota, payment, and permission errors from Google are recognized more reliably, while errors caused by the request itself no longer trigger unnecessary switching.
- **FREE accounts no longer stall AutoSwitch** when some weekly models are disabled.
- **Covers all switching situations:** quota errors while working, low remaining quota (2% or less), active model not supported by the current account, permanent sign-in failure, trying the next backup if one fails, and doing nothing when AutoSwitch is off.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.7] - 2026-11-19

### Gemini 4 Neon Joins the Shared Gemini Quota
- **Simpler account cards:** Gemini 4 Neon now shares the main Gemini quota row instead of getting a separate extra row. Old cached data is cleaned up automatically, while models with their own quota (such as Gemini 4 Carbon) keep their dedicated row.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.6] - 2026-11-18

### Real Quota for Antigravity FREE Accounts
- **Accurate usage display:** FREE / personal accounts now show their real quota usage, matching Antigravity settings, instead of a fixed 100%.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.5] - 2026-11-18

### One Quote at a Time
- **Sequential quotes:** The quote strip now shows only one quote at a time; the next quote appears only after the current one has fully scrolled away.
- **Smooth behavior:** Scrolling stays smooth when resizing the window, switching language or theme, and when minimizing to or restoring from the system tray.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.4] - 2026-11-18

### Bilingual Quote Strip
- **Inspirational quote strip:** A new strip above the footer scrolls 45 built-in quotes in English and Vietnamese, with colors that adapt to the Dark, Warm, and Light themes and no immediate repeats.
- **Language and tray sync:** Quotes switch language instantly, pause while the app is in the system tray, and resume when restored.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.3] - 2026-11-18

### Codex Status & Version in the Footer
- **Live Codex status:** The Codex tab footer now shows whether the ChatGPT Desktop app is running ("Codex: Active" / "Codex: Inactive").
- **Version display:** Both tabs show the app version in the bottom-right corner when no notification is shown.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.2] - 2026-11-18

### Weekly Quota for FREE Accounts & Cleaner OAuth Badge
- **Weekly quota on FREE accounts:** FREE accounts now show weekly quota and the 7-day reset time for Gemini and Claude. The 5-hour and Gemini 4 Carbon columns show "--" and Gemini 4 Argon shows "LOCKED". Old cached errors are fixed automatically at startup.
- **Cleaner "Need OAuth" badge:** The sign-in reminder now appears in the top-right corner of the account card, and the warning banner at the bottom of the card was removed.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.1] - 2026-11-18

### Gemini 4 Carbon Quota for ULTRA Accounts
- **Carbon quota on ULTRA:** ULTRA accounts now show weekly quota and reset time for Gemini 4 Carbon.
- **Clean display on PRO / FREE:** Models not available on PRO and FREE accounts keep showing "--".
- **AutoSwitch recognizes Carbon:** AutoSwitch now evaluates Gemini 4 Carbon quota correctly.
- **Windows installer** available through the normal update channel.

---

## [Version 1.4.0] - 2026-11-16

### Codex Chat Selection & Activity Tracking
- **Recovering quota-limited chats:** When switching accounts manually, the latest chats stopped by a quota limit are now picked up for continuation, while finished, interrupted, waiting, and unrelated failed chats are left alone.
- **Recent activity tracking:** Recent work is recognized more reliably for continuation.
- **Windows installer** available through the normal update channel.
- **Note:** Live account switching, quota recovery, and automatic chat continuation on the Desktop app are still awaiting verification in real sessions.

---

## [Version 1.3.9] - 2026-11-15

### Versioned Windows Installer & Auto-Update
- **Single versioned installer:** Each release now ships one Windows installer labeled with its version number, plus a checksum file and release notes.
- **Automatic updates:** Installed copies find, verify, and install new versions automatically while keeping your accounts and settings.
- **One-time manual upgrade (1.3.6–1.3.8):** Users on versions 1.3.6 to 1.3.8 need to download and run the 1.3.9 installer once. From 1.3.9 onward, updates are fully automatic.

---

## [Version 1.3.8] - 2026-11-14

### More Reliable Auto-Update
- **Smart retry:** Checks for new versions every hour and retries automatically after temporary network problems instead of waiting hours.
- **Slow-connection protection:** Large downloads get enough time to finish, stalled downloads are cancelled cleanly, and an already downloaded update stays ready even if a later check fails.
- **Compact update logs:** Small, self-rotating update logs that never contain personal or account information.
- **Consistent packaging:** Version-labeled Windows installer and portable packages with structured release notes.

---

## [Version 1.3.7] - 2026-11-14

### 📄 License & Documentation
- **Commercial license & branding:** Updated commercial license terms and product branding across documentation and the Windows installer.
- **Multi-IDE documentation:** English and Vietnamese guides now cover the supported AI tools and IDEs (Antigravity, ChatGPT app, Claude Code, and compatible workflows).
- **Consistent version numbers** across the app, the installer, and checksum files.

---

## [Version 1.3.6] - 2026-11-14

### 🔄 Built-In Auto-Update
- **Automatic update checks:** The app checks the official release channel for new versions and verifies them before installing.
- **One-click Update button:** An Update button appears in the title bar when a new version is ready. Updating is blocked while an account switch is in progress.

### 🎨 New Logo & Model Grouping
- **New CA logo** on the app, title bar, system tray, and Windows installer.
- **Clearer model quota groups** on Antigravity account cards.

---

## [Version 1.3.5] - 2026-11-10

### 📦 Windows Installer & System Tray
- **Official Windows installer:** Installs and uninstalls cleanly through Windows Settings without touching your other files.
- **Minimize to tray:** Closing the main window keeps the app running in the system tray, with quick restore.
- **Unified local storage:** Settings and accounts are stored in one standard per-user location.

### 🤖 Codex & ChatGPT Desktop
- **Independent switching on both tabs:** Manual and automatic switching work separately for Antigravity and Codex.
- **Seamless session continuation:** Active Codex conversations continue smoothly after switching accounts.
- **Account safety:** New installations no longer accidentally save unintended accounts, and sign-in refresh is more reliable during switches.

### 📊 Antigravity Quota & Failover
- **More models and reset times:** Support for current Gemini models and weekly reset times, with clear locked indicators.
- **Instant refresh after switching** and more stable failover so valid backup accounts are not skipped.

---

## [Version 1.0.3.5] - 2026-11-02

### 🛡️ Codex Account Privacy
- **Instant masking:** Hiding email addresses on the Codex tab now updates smoothly without flicker.
- **Hover preview & shared toggle:** Hovering a hidden email shows it in full, and one privacy toggle controls both tabs.
- **Protected confirmations:** Delete confirmations also hide email addresses when masking is on.

---

## [Version 1.0.3.4] - 2026-11-01

### 🎨 Codex Grid, Live Quota & Stability
- **3-column account grid** on the Codex tab, matching the Antigravity tab.
- **Live Codex quota** with clear notifications after refreshing.
- **Reliable startup:** No more freezes when loading Codex accounts, and closed chats are no longer reopened by mistake.

---

## [Version 1.0.3.3] - 2026-10-31

### 🤖 Codex Support
- **Separate account lists** for Antigravity and Codex, with automatic migration of existing accounts and protection against running the app twice.
- **Codex account sign-in & switching:** Sign in, add accounts, and switch ChatGPT / Codex Desktop accounts with one click.
- **Dynamic quota display** with color-coded Active, Depleted, and N/A badges.
- **Reliable chat reactivation:** Recent chats are reactivated after failover while closed conversations are left alone.

---

## [Version 1.0.3.2] - 2026-10-30

### 🪟 Tray Exit, Instant Startup Sync & Smarter Failover
- **Clean tray exit:** Only one "Exit" item in the tray menu, and settings are saved properly on quit.
- **Instant quota at startup:** Quota is loaded right when the app opens, switching immediately if the active account is already exhausted.
- **No back-and-forth switching:** Backup accounts must have more than 2% left on both 5-hour and weekly limits, preventing rapid switching loops.

---

## [Version 1.0.3.1] - 2026-10-29

### ✨ Sidebar & Shared Settings
- **Sidebar navigation** between the Antigravity and Codex tabs.
- **Shared title bar settings:** Theme and account masking apply to all tabs.
- **Longer chat preservation** during failover and consistent bilingual status tags.

---

## [Version 1.0.3.0] - 2026-10-24

### 🏷️ Subscription Plan Badges
- **Live plan badges (PRO, ULTRA, FREE, BIZ):** Color-coded plan badges on every account card.
- **Compatibility fix** for reading plan details from newer IDE versions.

---

## [Version 1.0.2.0] - 2026-10-23

### 🌐 Multilingual Documentation
- **Vietnamese & English guides** with links between languages.
- **Consistent version numbers** across documentation and the app.

---

## [Version 1.0.1.0] - 2026-10-21

### ⚡ Faster & Lighter
- **Faster startup and lower memory:** Launches in under half a second and uses over 40% less memory when idle.
- **Safer account handling:** Better IDE detection and protection against deleting or overwriting the account currently in use.

---

## [Version 1.0.0.0] - 2026-10-18

### 🚀 Initial Release
- **Standalone Windows app** that runs without any console window.
- **Account card dashboard** showing account status with 5-hour and weekly quota bars.
- **AutoSwitch mode** that switches to the best healthy backup account when quota runs out.
- **Everyday utilities:** Dark, Light, and Warm themes, always-on-top mode, and system tray support.

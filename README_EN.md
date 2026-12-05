# The CompanyS - **Version 1.5.17**

[Tiếng Việt](README_VN.md) | [English](README_EN.md)

**The CompanyS** is a native desktop application written in **Go** with a modern **Fyne** GUI (supporting **Windows**, **macOS**, and **Linux** with clean installation and automatic background updates) that unifies **2 major capabilities** for AI-assisted software development in one workspace:

1. **Company (`CEO-Kit` — Software Engineering Room):** A standardized Multi-Agent AI Orchestration Engine (`ceo-kit` CLI + MCP Server) paired with an interactive built-in operating guide inside the app.
2. **Accounts Manager:** A real-time multi-account manager, quota monitor, and uninterrupted autonomous account switcher for AI IDEs (**Antigravity, ChatGPT app, Claude Code, ...**).

![The CompanyS Main Interface](assets/readme/app_home.png)

---

## Feature Details

### 1. Company (`CEO-Kit` — Multi-Agent AI Orchestration)

Organizes AI software development around a disciplined, transparent, independently verified department model—starting with the **Software Engineering Room (`CEO-Kit`)** and architected to expand with additional specialist rooms.

- **Bundled `ceo-kit` CLI & MCP Server:**
  - Shipped directly inside official **The CompanyS** installers across Windows, macOS, and Linux with no separate installation required.
  - Automatically provisions the `"ceo-kit"` MCP server (exposing 4 standard tools: `ceo_kit`, `get_lane_skill`, `get_lane_reference`, `ceo_command`) across supported IDEs and CLIs: **Antigravity**, **Codex**, **Cursor**, **Claude Desktop**, and **Claude Code**.
  - Automatically initializes and synchronizes `AGENTS.md` / `CLAUDE.md` operational context from a single embedded binary source of truth (SSOT); performs session-safe upgrades without interrupting active IDE MCP sessions.
- **9 Specialist Lanes & Zero-Trust Handoffs:**
  - Enforces strict separation of concerns across the **Owner**, **CEO Command Hub**, the **Strategic Branch** (`System Architect`, `Strategic Planner`), and **6 Specialist Execution Tiers** (`Engineer → Coder → QA → Supervisor → Mechanical Planner → Release`).
  - Every task runs under an explicit contract, locked Touch-Map implementation, real runtime QA verification, and independent Zero-Trust audit by `Supervisor`, supported by the in-flight **FAST BLOCK / FAST REJECT** emergency rescue protocol.
- **Interactive `Company → Software Room` Guide Workspace Inside the App:**
  - Includes 4 bilingual English/Vietnamese guide sections synchronized with the active theme:
    1. **Overview & Architecture:** Battle-formation coordination matrix and orchestration diagrams (click to enlarge directly).
    2. **Quick Start & Prompts:** Ready-to-use CEO appointment prompts for first-time repository setup and subsequent sessions with 1-click **Copy** buttons.
    3. **5-Step Architect Workflow:** End-to-end alignment, specification authoring, and zero-drift codebase cross-check audit before execution handoff.
    4. **Lanes & Command Reference:** Complete reference catalog of all 9 specialist lanes, 4 MCP tools, and CLI discovery commands.

![Execution Battle Formation — CEO Lane Coordination Matrix](assets/readme/ceo_workflow.png)

![CEO-Kit Orchestration Architecture](assets/readme/ceo_architecture.png)

---

### 2. Accounts Manager (Multi-Account Management & Autonomous Switching)

If you have a personal account, a work account, and a freelance/side-project account, and you waste valuable time signing in and out whenever switching accounts—this feature is built for you.

#### **When accounts switch automatically, all active work continues smoothly without interruption or manual intervention.**

#### **Safe and compliant with account switching mechanisms permitted by the IDEs. No modification to IDE source code (Antigravity, ChatGPT app, Claude Code, ...), no API wrapping.**

Features a built-in **Autonomous Multi-Account Switcher & Failover Daemon** powered by an advanced 3-stage pipeline with strict anti-thrashing safety guards (**Anti-Thrashing Guard**). Choose freely between manual switching (via the **`[Switch]`** button on the GUI) and fully autonomous switching (**AutoSwitch**). When AutoSwitch is enabled, the daemon continuously monitors quota availability, detects exhaustion, performs safe in-memory retries, filters out marginal candidates, and automatically fails over to the most optimal backup account using the **Burn-down Sorter** algorithm—keeping your coding flow uninterrupted.

![Accounts Manager — Multi-Account Grid & Quota Dashboard](assets/readme/accounts_manager.jpg)

- **Instant Quota Synchronization at Startup (t = 0):**
  - Eliminates cold-start delay by pulling fresh, live quota metrics directly from supported IDEs (**Antigravity, ChatGPT app, Claude Code, ...**) within the first second of launch.
  - Operates immediately whether **Auto Switch** is enabled or disabled, populating accurate quota metrics across all account cards.
  - Instantly triggers autonomous account failover at launch if the active account is already depleted, ensuring zero-delay recovery without manual intervention.
- **Intelligent 3-Stage AutoSwitch Algorithm:**
  - **Stage 1 (Detection):** Continuous real-time detection of `429` quota exhaustion, hard limit notices, and proactive background telemetry evaluations.
  - **Stage 2 (Candidate Screening & Anti-Thrashing Guard):** Enforces a strict **> 2%** weekly quota threshold (rejecting all accounts `<= 2%`) and mandatory "AND" health condition (**5h > 2% AND Weekly > 2%**), eliminating rapid oscillating switching loops (**Thrashing / Flapping Loop**); automatically holds **Standby** mode when backup accounts are temporarily cooling down.
  - **Stage 3 (Burn-down Sorter & Safe Preflight):** Rotates to the optimal backup account prioritizing the lowest healthy weekly quota (`w1 < w2`), with live preflight quota validation before committing the switch.
- **Intuitive Account Grid:** Clean card grid with clear status and action badges:
  - `[✔ Active]`: Currently active account inside the corresponding IDE (**Antigravity, ChatGPT app, Claude Code, ...**).
  - `[Switch]`: Switch to this account instantly with a single click.
  - `[Need OAuth]`: Account pending OAuth authorization—sign in to that account in the IDE or click directly on the card to complete browser OAuth without disturbing active sessions.
- **Comprehensive Quota Dashboard & Instant Refresh:** Visually tracks remaining quota percentages across both **5h** and **Weekly** reset windows with dynamic color progress bars (green: plentiful, yellow: moderate, red: near exhaustion); refresh the entire list or individual accounts in a split second.
- **Flexible Controls & Action Guards:** **Auto Switch** toggle, **Mask Accounts** privacy mode, **Safe Delete** button with a Danger confirmation dialog protecting the active account, and a **Real-Time Status Bar** (`IDLE`, `EVALUATING`, `SWITCHING`, `SWITCHED`...).

---

### 3. Unified Desktop Experience

- **Tactile 3D Raised Keycap Module Bar:** Switch smoothly between the **The CompanyS** home screen, **Company**, and **Accounts Manager** while keeping background workspaces alive.
- **Native Frameless Window & Close Action Popup:** Native Windows frameless window controls (instant first-click response, Aero Snap, edge resizing, plus offline fallback for virtual machines without hardware GPU), paired with a close dialog to choose **Minimize to Tray** (dynamic system tray) or **Exit Completely** while flushing preferences cleanly.
- **3 Modern Themes & Bilingual EN/VI:** Switch instantly between **Dark**, **Light**, **Warm** themes and **EN / VN** languages across the entire app.
- **Productivity Utilities:** **Always-on-Top** pinning, ambient `the_life` quote strip with smart auto-pause while minimized or hidden in tray, and a quick-access Telegram **Support** button right in the topbar.

---

## Installation & Getting Started

### 1. Official Releases

**The CompanyS** is distributed officially via **GitHub Releases** with unified SHA-256 `checksums.txt` verification and automatic background updates:

- **Windows (MSI Installer):**
  - Download `The_CompanyS_<version>-windows-amd64.msi` from the official **Releases** page and verify SHA-256 against `checksums.txt`.
  - Run the installer for a clean Zero-Console experience (preserving accounts and settings on upgrades) and launch the app.
- **macOS & Linux (`install.sh`):**
  - Download and run the `install.sh` installer script from the official **Releases** page (user-space install requiring no `sudo`, automatically fetching the matching `darwin-arm64/amd64` or `linux-amd64/arm64` package with SHA-256 verification).
  - *Note:* Direct desktop integration on macOS is still awaiting verification on real Mac hardware.

### 2. Quick Start Guide

#### Using `Company` (`CEO-Kit`)
1. **Restart Open IDEs:** After installing or upgrading **The CompanyS**, restart any open IDEs so they load the latest `"ceo-kit"` MCP configuration.
2. **Open the In-App Guide:** Switch to the **Company** tab (`Software Engineering Room — CEO-Kit`) to inspect architecture diagrams and click **Copy** on the standard CEO appointment prompt.
3. **Start Orchestrating:** Paste the prompt into your repository's AI chat and follow the **5-Step Architect Workflow** directly inside the app.

#### Using `Accounts Manager`

Simply install and open **The CompanyS** (shortcut available on your Desktop), then switch to the **Accounts Manager** tab:

- **Antigravity Environment:**
  1. Sign in to the accounts you use for Antigravity in **Chrome**.
  2. Click **Add**, choose **Scan Chrome**, and click **Add** on each account you want to use.
  3. Any account without OAuth authorization displays **`[Need OAuth]`**, meaning you need to sign in to that account in Antigravity (or click **`[Need OAuth]`** directly on the card to complete browser OAuth). The app automatically detects signed-in accounts.
  4. To add another account, sign out of Antigravity and sign in to the next account—repeat until all accounts you want to use are added.
  5. Turn on the **Auto Switch** toggle and you are done *(or click **`[Switch]`** on any card for manual switching)*.
- **Codex Environment:** The workflow is essentially the same—switch to the **Codex** tab, click **+ Add Codex account** (or open Codex to sync your active session), add your backup accounts, and enable **Auto Switch**.

---

## Safety, Security & License

- **Local Account Privacy:** All account session data and OAuth tokens are stored securely on your local machine and never sent to third-party servers. Network checks are used strictly for official IDE/account quota operations and application updates via GitHub Releases.
- **Standard-Compliant:** The switching mechanism complies with the account switching conventions permitted by the supported IDEs (**Antigravity, ChatGPT app, Claude Code, ...**). It does not alter IDE source code or binaries and does not use API proxy wrappers.
- **Commercial License:** Copyright (c) 2026 Tam Nguyen / CheapApp. All Rights Reserved. Proprietary commercial software (not open-source or freeware). See [`LICENSE`](LICENSE).

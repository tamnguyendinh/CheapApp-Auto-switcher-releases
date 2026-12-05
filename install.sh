#!/bin/sh
# scripts/install.sh
# The CompanyS - POSIX User-Space Installer for macOS and Linux
# Single SSOT installer & Hop-1 OS identity cutover with 3-Layer Zero-Data-Loss protection
# (Stop legacy process -> Non-piped SHA-256 verification + sync -> Untouched Safety Backup).
set -eu

REPO="${TCS_INSTALL_REPO:-${AS_INSTALL_REPO:-tamnguyendinh/CheapApp-The-CompanyS-releases}}"
VERSION="${TCS_INSTALL_VERSION:-${AS_INSTALL_VERSION:-}}"
BASE_URL="${TCS_INSTALL_BASE_URL:-${AS_INSTALL_BASE_URL:-}}"
INSTALL_DIR="${TCS_INSTALL_DIR:-${AS_INSTALL_DIR:-}}"
TMP_DIR=""

log() {
  printf '%s\n' "$*"
}

warn() {
  printf 'WARNING: %s\n' "$*" >&2
}

fail() {
  printf 'ERROR: %s\n' "$*" >&2
  exit 1
}

cleanup() {
  if [ -n "${TMP_DIR:-}" ] && [ "$TMP_DIR" != "/" ] && [ "$TMP_DIR" != "." ]; then
    rm -rf "$TMP_DIR"
  fi
}

trap cleanup EXIT HUP INT TERM

usage() {
  cat <<'EOF'
The CompanyS Installer (macOS & Linux, no sudo required)

Usage:
  install.sh [--version X.Y.Z] [--base-url URL] [--repo OWNER/NAME] [--install-dir DIR]

Options:
  --version X.Y.Z     Install a specific 3-part SemVer release (default: latest release)
  --base-url URL      Override release download base URL (env: TCS_INSTALL_BASE_URL)
  --repo OWNER/NAME   Override GitHub release repository (default: tamnguyendinh/CheapApp-The-CompanyS-releases)
  --install-dir DIR   Override installation directory (must be an absolute writable path)
  -h, --help          Show this help message
EOF
}

require_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    fail "Required command '$1' is not installed or not in PATH."
  fi
}

validate_semver() {
  case "$1" in
    *[!0-9.]*|""|.*|*.|*..*)
      fail "Invalid 3-part SemVer version: '$1' (expected X.Y.Z)"
      ;;
  esac
  if ! printf '%s\n' "$1" | grep -Eq '^(0|[1-9][0-9]?)\.(0|[1-9][0-9]?)\.(0|[1-9][0-9]?)$'; then
    fail "Invalid 3-part SemVer version: '$1' (expected X.Y.Z with 0 <= X,Y,Z <= 99, no leading zeros)"
  fi
}

validate_repo() {
  if ! printf '%s\n' "$1" | grep -Eq '^[A-Za-z0-9._-]+/[A-Za-z0-9._-]+$'; then
    fail "Invalid GitHub repository specifier: '$1' (expected OWNER/NAME)"
  fi
}

validate_base_url() {
  case "$1" in
    https://*|file://*|http://127.0.0.1:*|http://127.0.0.1/*|http://localhost:*|http://localhost/*)
      ;;
    *)
      fail "Unsupported or insecure base URL '$1'. Use https:// (or local file:// / http://127.0.0.1 for testing)."
      ;;
  esac
}

validate_safe_target() {
  _t="$1"
  _protected="${2:-}"
  case "$_t" in
    ""|"/"|"."|".."|*/..|*/../*|./*|*//*)
      fail "Refusing unsafe installation path: '$_t'"
      ;;
  esac
  case "$_t" in
    /*) ;;
    *) fail "Installation path must be absolute: '$_t'" ;;
  esac
  if [ "$_t" = "$HOME" ]; then
    fail "Refusing to install directly into HOME: '$_t'"
  fi
  if [ -n "$_protected" ] && [ "$_t" = "$_protected" ]; then
    fail "Refusing to install directly into protected root directory: '$_t'"
  fi
}

is_dev_repo_dir() {
  _d="$1"
  [ -n "$_d" ] || return 1
  [ -f "$_d/go.mod" ] || [ -e "$_d/.git" ]
}

sha256_file() {
  _f="$1"
  if [ "$OS" = "darwin" ]; then
    shasum -a 256 "$_f" | awk '{print tolower($1)}'
  else
    sha256sum "$_f" | awk '{print tolower($1)}'
  fi
}

# Layer 1 (Zero Write Race): best-effort stop any running legacy binary matching exact path
# and wait up to 2s so zero accounts_store/ or logs/ files are open during migration.
stop_legacy_process() {
  _bin="$1"
  [ -n "$_bin" ] || return 0
  if command -v pgrep >/dev/null 2>&1; then
    if ! pgrep -f "$_bin" >/dev/null 2>&1; then
      return 0
    fi
    if command -v pkill >/dev/null 2>&1; then
      pkill -f "$_bin" 2>/dev/null || true
    fi
    _w=0
    while [ "$_w" -lt 10 ]; do
      if ! pgrep -f "$_bin" >/dev/null 2>&1; then
        return 0
      fi
      sleep 0.2 2>/dev/null || sleep 1
      _w=$((_w + 1))
    done
  elif command -v pkill >/dev/null 2>&1; then
    pkill -f "$_bin" 2>/dev/null || true
    sleep 1
  fi
}

# Layer 2 (Non-piped SHA-256 Verified Non-Overwriting Copy):
# Lists directories and regular files to temp files (zero `find | while` pipes so set -eu
# catches every error), copies non-overwriting (existing destination files win), verifies
# exact per-file SHA-256 immediately after copy, and records entries into $manifest_file.
copy_dir_non_overwriting_manifest() {
  _src="$1"
  _dst="$2"
  _rel_prefix="$3"
  _manifest="$4"
  [ -d "$_src" ] || return 0

  mkdir -p "$_dst"

  _dirs_list="$(mktemp "$TMP_DIR/dirs.XXXXXX")"
  _files_list="$(mktemp "$TMP_DIR/files.XXXXXX")"
  (cd "$_src" && find . -type d) > "$_dirs_list"
  (cd "$_src" && find . -type f) > "$_files_list"

  while IFS= read -r _entry; do
    [ "$_entry" = "." ] && continue
    _rel="${_entry#./}"
    [ -n "$_rel" ] || continue
    mkdir -p "$_dst/$_rel"
  done < "$_dirs_list"

  _tab="$(printf '\t')"
  while IFS= read -r _entry; do
    _rel="${_entry#./}"
    [ -n "$_rel" ] || continue
    _src_file="$_src/$_rel"
    _dst_file="$_dst/$_rel"
    if [ -n "$_rel_prefix" ]; then
      _manifest_rel="${_rel_prefix}/${_rel}"
    else
      _manifest_rel="${_rel}"
    fi

    if [ -e "$_dst_file" ]; then
      if [ ! -f "$_dst_file" ]; then
        rm -f "$_dirs_list" "$_files_list"
        fail "Destination path '${_dst_file}' exists and is not a regular file."
      fi
      printf 'EXISTS%s%s\n' "$_tab" "$_manifest_rel" >> "$_manifest"
      continue
    fi

    mkdir -p "$(dirname "$_dst_file")"
    cp -p "$_src_file" "$_dst_file"
    _src_sha="$(sha256_file "$_src_file")"
    _dst_sha="$(sha256_file "$_dst_file")"
    if [ -z "$_src_sha" ] || [ "$_src_sha" != "$_dst_sha" ]; then
      rm -f "$_dirs_list" "$_files_list"
      fail "SHA-256 verification failed copying '${_src_file}' -> '${_dst_file}' (src=${_src_sha}, dst=${_dst_sha})."
    fi
    printf '%s%s%s\n' "$_src_sha" "$_tab" "$_manifest_rel" >> "$_manifest"
  done < "$_files_list"

  rm -f "$_dirs_list" "$_files_list"
}

# Post-Promotion Layer-2 Verification Gate:
# Re-verifies every line of $manifest_file against live $live_root (exact SHA-256 match for
# migrated files; regular file existence for pre-existing canonical files) and flushes via sync.
verify_manifest_against_root() {
  _live_root="$1"
  _manifest="$2"
  [ -f "$_manifest" ] || return 0

  _tab="$(printf '\t')"
  while IFS= read -r _line; do
    [ -n "$_line" ] || continue
    _want="${_line%%${_tab}*}"
    _rel="${_line#*${_tab}}"
    [ -n "$_rel" ] || fail "Malformed verification manifest entry in '${_manifest}'."
    _live_file="${_live_root}/${_rel}"
    if [ ! -f "$_live_file" ]; then
      fail "Post-promotion integrity gate failed: missing file '${_live_file}'."
    fi
    if [ "$_want" != "EXISTS" ]; then
      _got="$(sha256_file "$_live_file")"
      if [ -z "$_got" ] || [ "$_got" != "$_want" ]; then
        fail "Post-promotion SHA-256 mismatch for '${_live_file}': expected ${_want}, got ${_got}."
      fi
    fi
  done < "$_manifest"
  sync 2>/dev/null || true
}

# Layer 3 (Untouched Safety Backup + .backup_meta BEFORE Deleting Legacy Shell):
# Usage: create_verified_legacy_backup <legacy_root> <backup_dir> <rel_dir_1> [rel_dir_2 ...]
create_verified_legacy_backup() {
  _bak_legacy_root="$1"
  _bak_dir="$2"
  shift 2

  validate_safe_target "$_bak_dir"
  mkdir -p "$(dirname "$_bak_dir")"

  _bak_stage="${_bak_dir}.new.$$"
  _bak_manifest="$(mktemp "$TMP_DIR/backup_manifest.XXXXXX")"
  rm -rf "$_bak_stage"
  mkdir -p "$_bak_stage"

  for _bak_rel in "$@"; do
    if [ -d "$_bak_legacy_root/$_bak_rel" ]; then
      copy_dir_non_overwriting_manifest "$_bak_legacy_root/$_bak_rel" "$_bak_stage/$_bak_rel" "$_bak_rel" "$_bak_manifest"
    fi
  done

  _bak_at="$(date -u +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || printf 'unknown')"
  printf 'migrated_version=%s\nmigrated_at=%s\nsource=%s\n' "$VERSION" "$_bak_at" "$_bak_legacy_root" > "$_bak_stage/.backup_meta"
  chmod 600 "$_bak_stage/.backup_meta"

  if [ ! -e "$_bak_dir" ]; then
    mv "$_bak_stage" "$_bak_dir"
    verify_manifest_against_root "$_bak_dir" "$_bak_manifest"
  else
    _merge_manifest="$(mktemp "$TMP_DIR/backup_merge_manifest.XXXXXX")"
    for _bak_rel in "$@"; do
      if [ -d "$_bak_stage/$_bak_rel" ]; then
        copy_dir_non_overwriting_manifest "$_bak_stage/$_bak_rel" "$_bak_dir/$_bak_rel" "$_bak_rel" "$_merge_manifest"
      fi
    done
    if [ ! -f "$_bak_dir/.backup_meta" ]; then
      cp -p "$_bak_stage/.backup_meta" "$_bak_dir/.backup_meta"
      chmod 600 "$_bak_dir/.backup_meta"
    fi
    rm -rf "$_bak_stage"
    verify_manifest_against_root "$_bak_dir" "$_merge_manifest"
    rm -f "$_merge_manifest"
  fi

  rm -f "$_bak_manifest"
  if [ ! -f "$_bak_dir/.backup_meta" ]; then
    fail "Safety backup metadata missing at '${_bak_dir}/.backup_meta'."
  fi
}

# Parse CLI flags (strictly no eval).
while [ $# -gt 0 ]; do
  case "$1" in
    --version)
      [ $# -ge 2 ] || fail "Missing value for --version"
      VERSION="$2"
      shift 2
      ;;
    --version=*)
      VERSION="${1#*=}"
      shift
      ;;
    --base-url)
      [ $# -ge 2 ] || fail "Missing value for --base-url"
      BASE_URL="$2"
      shift 2
      ;;
    --base-url=*)
      BASE_URL="${1#*=}"
      shift
      ;;
    --repo)
      [ $# -ge 2 ] || fail "Missing value for --repo"
      REPO="$2"
      shift 2
      ;;
    --repo=*)
      REPO="${1#*=}"
      shift
      ;;
    --install-dir)
      [ $# -ge 2 ] || fail "Missing value for --install-dir"
      INSTALL_DIR="$2"
      shift 2
      ;;
    --install-dir=*)
      INSTALL_DIR="${1#*=}"
      shift
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      fail "Unknown argument: '$1'. Run with --help for usage."
      ;;
  esac
done

validate_repo "$REPO"

if [ -z "${HOME:-}" ]; then
  fail "HOME environment variable is not set."
fi
case "$HOME" in
  "/"|""|"."|"..")
    fail "Refusing to run with unsafe HOME directory: '$HOME'"
    ;;
  /*) ;;
  *)
    fail "HOME must be an absolute path: '$HOME'"
    ;;
esac

# Fail fast on obviously unsafe --install-dir before any network/file download.
if [ -n "$INSTALL_DIR" ]; then
  validate_safe_target "$INSTALL_DIR"
fi

# Detect OS and CPU architecture.
RAW_OS="$(uname -s)"
case "$RAW_OS" in
  Darwin) OS="darwin" ;;
  Linux)  OS="linux" ;;
  *)      fail "Unsupported operating system: '$RAW_OS' (supported: Darwin, Linux)." ;;
esac

RAW_ARCH="$(uname -m)"
case "$RAW_ARCH" in
  arm64|aarch64) ARCH="arm64" ;;
  x86_64|amd64)  ARCH="amd64" ;;
  *)             fail "Unsupported CPU architecture: '$RAW_ARCH' (supported: arm64, x86_64/amd64)." ;;
esac

# Verify required host commands upfront.
require_cmd curl
require_cmd tar
require_cmd mktemp
require_cmd awk
require_cmd grep
if [ "$OS" = "darwin" ]; then
  require_cmd shasum
else
  require_cmd sha256sum
fi

# Create isolated temporary workspace cleaned automatically on EXIT.
TMP_DIR="$(mktemp -d "${TMPDIR:-/tmp}/the-company-s-install.XXXXXX")"
if [ -z "$TMP_DIR" ] || [ ! -d "$TMP_DIR" ] || [ "$TMP_DIR" = "/" ] || [ "$TMP_DIR" = "." ]; then
  fail "Failed to create safe temporary directory."
fi

# Resolve release version.
if [ -n "$VERSION" ]; then
  VERSION="${VERSION#v}"
  VERSION="${VERSION#V}"
  validate_semver "$VERSION"
else
  if [ -n "$BASE_URL" ]; then
    fail "When --base-url / TCS_INSTALL_BASE_URL is set, you must also specify --version X.Y.Z."
  fi
  LATEST_API_URL="https://api.github.com/repos/${REPO}/releases/latest"
  LATEST_JSON="$TMP_DIR/latest.json"
  log "Querying latest release from ${LATEST_API_URL}..."
  curl -fsSL \
    --connect-timeout 15 --max-time 45 \
    -H "Accept: application/vnd.github+json" \
    -H "User-Agent: the-company-s-installer" \
    "$LATEST_API_URL" \
    -o "$LATEST_JSON" || fail "Failed to query latest release metadata from GitHub."

  RAW_TAG="$(tr ',' '\n' < "$LATEST_JSON" | sed -n 's/.*"tag_name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n 1)"
  if [ -z "$RAW_TAG" ]; then
    fail "Could not extract tag_name from GitHub latest release response."
  fi
  VERSION="${RAW_TAG#v}"
  VERSION="${VERSION#V}"
  validate_semver "$VERSION"
fi

ASSET_NAME="The_CompanyS_${VERSION}-${OS}-${ARCH}.tar.gz"
if [ -n "$BASE_URL" ]; then
  BASE_URL="${BASE_URL%/}"
  validate_base_url "$BASE_URL"
  DOWNLOAD_BASE="$BASE_URL"
else
  DOWNLOAD_BASE="https://github.com/${REPO}/releases/download/v${VERSION}"
fi

CHECKSUMS_URL="${DOWNLOAD_BASE}/checksums.txt"
ARCHIVE_URL="${DOWNLOAD_BASE}/${ASSET_NAME}"
CHECKSUMS_FILE="$TMP_DIR/checksums.txt"
ARCHIVE_FILE="$TMP_DIR/${ASSET_NAME}"

log "Downloading checksums.txt for v${VERSION}..."
curl -fsSL --connect-timeout 15 --max-time 45 "$CHECKSUMS_URL" -o "$CHECKSUMS_FILE" || fail "Failed to download ${CHECKSUMS_URL}"

# Parse expected SHA-256 from checksums.txt before downloading the archive (no eval, anti-404 guard).
EXPECTED_SHA="$(tr -d '\r' < "$CHECKSUMS_FILE" | awk -v target="$ASSET_NAME" '
  {
    line = $0
    sub(/^[ \t]+/, "", line)
    sub(/[ \t]+$/, "", line)
    if (line == "") next
    sp = match(line, /[ \t]+/)
    if (sp == 0) next
    hash = tolower(substr(line, 1, RSTART - 1))
    rest = substr(line, RSTART + RLENGTH)
    sub(/^\*/, "", rest)
    if (rest == target) {
      print hash
      exit
    }
  }
')"

if [ -z "$EXPECTED_SHA" ]; then
  fail "Release v${VERSION} does not include a prebuilt package for ${OS}/${ARCH} (${ASSET_NAME}). Check https://github.com/${REPO}/releases/tag/v${VERSION} or specify another version with --version X.Y.Z."
fi
if ! printf '%s\n' "$EXPECTED_SHA" | grep -Eq '^[0-9a-f]{64}$'; then
  fail "Malformed SHA-256 hash in checksums.txt for '${ASSET_NAME}': '${EXPECTED_SHA}'"
fi

log "Downloading ${ASSET_NAME}..."
curl -fsSL --connect-timeout 15 --speed-time 30 --speed-limit 1024 --max-time 300 "$ARCHIVE_URL" -o "$ARCHIVE_FILE" || fail "Failed to download ${ARCHIVE_URL}"

if [ ! -s "$ARCHIVE_FILE" ]; then
  fail "Downloaded archive is empty: ${ARCHIVE_FILE}"
fi

ACTUAL_SHA="$(sha256_file "$ARCHIVE_FILE")"
if [ "$ACTUAL_SHA" != "$EXPECTED_SHA" ]; then
  fail "SHA-256 checksum mismatch for ${ASSET_NAME}: expected ${EXPECTED_SHA}, got ${ACTUAL_SHA}"
fi
log "SHA-256 verified: ${ACTUAL_SHA}"

# Extract verified archive into isolated temp staging directory.
EXTRACT_DIR="$TMP_DIR/extract"
mkdir -p "$EXTRACT_DIR"
tar -xzf "$ARCHIVE_FILE" -C "$EXTRACT_DIR" || fail "Failed to extract ${ASSET_NAME}"

if [ "$OS" = "darwin" ]; then
  SRC_APP="$EXTRACT_DIR/The CompanyS.app"
  if [ ! -d "$SRC_APP" ] || [ ! -f "$SRC_APP/Contents/MacOS/The_CompanyS" ]; then
    fail "Archive does not contain a valid 'The CompanyS.app' bundle."
  fi
  if [ ! -f "$SRC_APP/Contents/MacOS/ceo-kit" ] || [ ! -s "$SRC_APP/Contents/MacOS/ceo-kit" ]; then
    fail "Archive does not contain a valid 'The CompanyS.app/Contents/MacOS/ceo-kit' executable."
  fi

  if [ -n "$INSTALL_DIR" ]; then
    APP_PARENT="${INSTALL_DIR%/}"
    if [ "$APP_PARENT" = "/Applications" ] || [ -d "$APP_PARENT" ] || mkdir -p "$APP_PARENT"; then
      :
    fi
  elif [ -d "/Applications" ] && [ -w "/Applications" ]; then
    APP_PARENT="/Applications"
  else
    APP_PARENT="$HOME/Applications"
    mkdir -p "$APP_PARENT"
  fi

  validate_safe_target "$APP_PARENT"
  if [ ! -w "$APP_PARENT" ]; then
    fail "Target Applications directory is not writable without sudo: '${APP_PARENT}'"
  fi

  TARGET_APP="${APP_PARENT}/The CompanyS.app"
  LEGACY_APP="${APP_PARENT}/AS Auto Switcher.app"
  validate_safe_target "$TARGET_APP" "$APP_PARENT"

  STAGE_APP="${APP_PARENT}/.The CompanyS.app.new.$$"
  BACKUP_APP="${APP_PARENT}/.The CompanyS.app.bak.$$"
  rm -rf "$STAGE_APP" "$BACKUP_APP"

  if command -v ditto >/dev/null 2>&1; then
    ditto "$SRC_APP" "$STAGE_APP"
  else
    cp -R -p "$SRC_APP" "$STAGE_APP"
  fi
  chmod 755 "$STAGE_APP/Contents/MacOS/The_CompanyS"
  chmod 755 "$STAGE_APP/Contents/MacOS/ceo-kit"

  LIVE_MANIFEST="$(mktemp "$TMP_DIR/live_manifest.XXXXXX")"

  # 1) Preserve existing canonical user data first (canonical wins on collision) with SHA-256 manifest.
  for _rel in "Contents/MacOS/accounts_store" "Contents/MacOS/logs" "Contents/accounts_store" "Contents/logs"; do
    if [ -d "$TARGET_APP/$_rel" ]; then
      copy_dir_non_overwriting_manifest "$TARGET_APP/$_rel" "$STAGE_APP/$_rel" "$_rel" "$LIVE_MANIFEST"
    fi
  done

  # 2) 3-Layer Zero-Data-Loss migration from legacy AS Auto Switcher.app if present.
  #    Never write dotfiles at The CompanyS.app/ bundle root (protects Apple codesign sealing);
  #    store Layer-3 safety backup strictly outside .app in ~/Library/Application Support/The_CompanyS/.
  MIGRATE_LEGACY=0
  BACKUP_DIR="${HOME}/Library/Application Support/The_CompanyS/legacy_backup_as_auto_switcher"
  if [ "$LEGACY_APP" != "$TARGET_APP" ] && [ -d "$LEGACY_APP" ] && ! is_dev_repo_dir "$LEGACY_APP"; then
    MIGRATE_LEGACY=1
    stop_legacy_process "$LEGACY_APP/Contents/MacOS/AS_Auto_Switcher"
    for _rel in "Contents/MacOS/accounts_store" "Contents/MacOS/logs" "Contents/accounts_store" "Contents/logs"; do
      if [ -d "$LEGACY_APP/$_rel" ]; then
        copy_dir_non_overwriting_manifest "$LEGACY_APP/$_rel" "$STAGE_APP/$_rel" "$_rel" "$LIVE_MANIFEST"
      fi
    done
    create_verified_legacy_backup "$LEGACY_APP" "$BACKUP_DIR" \
      "Contents/MacOS/accounts_store" "Contents/MacOS/logs" "Contents/accounts_store" "Contents/logs"
  fi

  if [ -e "$TARGET_APP" ]; then
    mv "$TARGET_APP" "$BACKUP_APP"
  fi
  if ! mv "$STAGE_APP" "$TARGET_APP"; then
    if [ -e "$BACKUP_APP" ]; then
      mv "$BACKUP_APP" "$TARGET_APP" || true
    fi
    rm -rf "$STAGE_APP" || true
    fail "Failed to move staged macOS app bundle into '${TARGET_APP}'"
  fi

  # Post-promotion Layer-2 integrity gate on live TARGET_APP + sync BEFORE touching legacy.
  if [ ! -f "$TARGET_APP/Contents/MacOS/The_CompanyS" ] || [ ! -s "$TARGET_APP/Contents/MacOS/The_CompanyS" ]; then
    fail "Post-promotion check failed: canonical macOS executable missing at '${TARGET_APP}/Contents/MacOS/The_CompanyS'."
  fi
  if [ ! -f "$TARGET_APP/Contents/MacOS/ceo-kit" ] || [ ! -s "$TARGET_APP/Contents/MacOS/ceo-kit" ]; then
    fail "Post-promotion check failed: ceo-kit macOS executable missing at '${TARGET_APP}/Contents/MacOS/ceo-kit'."
  fi
  verify_manifest_against_root "$TARGET_APP" "$LIVE_MANIFEST"
  rm -rf "$BACKUP_APP"

  # Remove legacy AS Auto Switcher.app ONLY AFTER all 3 zero-data-loss layers PASS.
  if [ "$MIGRATE_LEGACY" -eq 1 ]; then
    if [ ! -f "$BACKUP_DIR/.backup_meta" ]; then
      fail "Refusing to remove legacy bundle: safety backup metadata missing at '${BACKUP_DIR}/.backup_meta'."
    fi
    rm -rf "$LEGACY_APP"
    log "Migrated legacy data (SHA-256 verified), preserved safety backup at '${BACKUP_DIR}', and removed '${LEGACY_APP}'."
  fi

  if command -v xattr >/dev/null 2>&1; then
    xattr -dr com.apple.quarantine "$TARGET_APP" 2>/dev/null || true
  fi
  if command -v codesign >/dev/null 2>&1; then
    if ! codesign --verify --deep --strict "$TARGET_APP" >/dev/null 2>&1; then
      warn "codesign verification reported a warning for '${TARGET_APP}'."
    fi
  fi

  TARGET_ROOT="$TARGET_APP"
  CEO_KIT_BIN="${TARGET_APP}/Contents/MacOS/ceo-kit"
  BIN_LINK_DIR="$HOME/.local/bin"
  mkdir -p "$BIN_LINK_DIR"
  CEO_KIT_LINK="${BIN_LINK_DIR}/ceo-kit"
  ln -sfn "$CEO_KIT_BIN" "$CEO_KIT_LINK"
  if [ -L "${BIN_LINK_DIR}/ceo-plugin" ]; then
    rm -f "${BIN_LINK_DIR}/ceo-plugin" || true
  fi
  if [ -d "/usr/local/bin" ] && [ -w "/usr/local/bin" ]; then
    ln -sfn "$CEO_KIT_BIN" "/usr/local/bin/ceo-kit" 2>/dev/null || true
    if [ -L "/usr/local/bin/ceo-plugin" ]; then
      rm -f "/usr/local/bin/ceo-plugin" 2>/dev/null || true
    fi
  fi

  if ! "$CEO_KIT_BIN" provision-install --root "$TARGET_ROOT" --quiet; then
    warn "ceo-kit IDE provisioning reported partial warnings; The CompanyS installation succeeded and will self-heal on launch."
  fi

  log ""
  log "Installed The CompanyS v${VERSION} (darwin/${ARCH}) to:"
  log "  App bundle   : ${TARGET_APP}"
  log "  CEO-Kit CLI  : ${CEO_KIT_LINK}"
  log "Launch with: open \"${TARGET_APP}\""
else
  SRC_BIN="$EXTRACT_DIR/bin/The_CompanyS"
  if [ ! -f "$SRC_BIN" ] || [ ! -s "$SRC_BIN" ]; then
    fail "Archive does not contain a valid 'bin/The_CompanyS' executable."
  fi
  SRC_CEO_KIT="$EXTRACT_DIR/bin/ceo-kit"
  if [ ! -f "$SRC_CEO_KIT" ] || [ ! -s "$SRC_CEO_KIT" ]; then
    fail "Archive does not contain a valid 'bin/ceo-kit' executable."
  fi

  DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"
  DATA_HOME="${DATA_HOME%/}"
  if [ -n "$INSTALL_DIR" ]; then
    INSTALL_ROOT="${INSTALL_DIR%/}"
  else
    INSTALL_ROOT="${DATA_HOME}/the-company-s"
  fi
  validate_safe_target "$INSTALL_ROOT" "$DATA_HOME"

  INSTALL_PARENT="$(dirname "$INSTALL_ROOT")"
  mkdir -p "$INSTALL_PARENT"
  if [ ! -w "$INSTALL_PARENT" ]; then
    fail "Install parent directory is not writable without sudo: '${INSTALL_PARENT}'"
  fi

  STAGE_ROOT="${INSTALL_PARENT}/.the-company-s.new.$$"
  BACKUP_ROOT="${INSTALL_PARENT}/.the-company-s.bak.$$"
  rm -rf "$STAGE_ROOT" "$BACKUP_ROOT"
  mkdir -p "$STAGE_ROOT/bin"

  cp "$SRC_BIN" "$STAGE_ROOT/bin/The_CompanyS"
  chmod 755 "$STAGE_ROOT/bin/The_CompanyS"
  cp "$SRC_CEO_KIT" "$STAGE_ROOT/bin/ceo-kit"
  chmod 755 "$STAGE_ROOT/bin/ceo-kit"

  if [ -f "$EXTRACT_DIR/LICENSE" ]; then
    cp "$EXTRACT_DIR/LICENSE" "$STAGE_ROOT/LICENSE"
    chmod 644 "$STAGE_ROOT/LICENSE"
  fi
  if [ -f "$EXTRACT_DIR/install.sh" ]; then
    cp "$EXTRACT_DIR/install.sh" "$STAGE_ROOT/install.sh"
    chmod 755 "$STAGE_ROOT/install.sh"
  fi
  if [ -d "$EXTRACT_DIR/share" ]; then
    cp -R "$EXTRACT_DIR/share" "$STAGE_ROOT/share"
  fi

  # Write .install_manifest so updater/env_linux.go recognizes ModeLinuxArchive cleanly.
  INSTALLED_AT="$(date -u +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || printf 'unknown')"
  printf 'version=%s\narch=%s\ninstalled_at=%s\n' "$VERSION" "$ARCH" "$INSTALLED_AT" > "$STAGE_ROOT/.install_manifest"
  chmod 600 "$STAGE_ROOT/.install_manifest"

  LIVE_MANIFEST="$(mktemp "$TMP_DIR/live_manifest.XXXXXX")"

  # 1) Preserve existing canonical user account store, logs, and migration marker when upgrading.
  for _rel in "accounts_store" "logs"; do
    if [ -d "$INSTALL_ROOT/$_rel" ]; then
      copy_dir_non_overwriting_manifest "$INSTALL_ROOT/$_rel" "$STAGE_ROOT/$_rel" "$_rel" "$LIVE_MANIFEST"
    fi
  done
  if [ -f "$INSTALL_ROOT/.migrated_from_as_auto_switcher" ]; then
    cp -p "$INSTALL_ROOT/.migrated_from_as_auto_switcher" "$STAGE_ROOT/.migrated_from_as_auto_switcher"
  fi

  # 2) 3-Layer Zero-Data-Loss migration from sibling legacy as-auto-switcher if present and not yet migrated.
  LEGACY_ROOT="$(dirname "$INSTALL_ROOT")/as-auto-switcher"
  STATE_HOME="${XDG_STATE_HOME:-$HOME/.local/state}"
  STATE_HOME="${STATE_HOME%/}"
  BACKUP_DIR="${STATE_HOME}/the-company-s/legacy_backup_as_auto_switcher"
  MIGRATE_LEGACY=0
  if [ "$LEGACY_ROOT" != "$INSTALL_ROOT" ] && [ -d "$LEGACY_ROOT" ] && [ ! -f "$STAGE_ROOT/.migrated_from_as_auto_switcher" ] && ! is_dev_repo_dir "$LEGACY_ROOT"; then
    MIGRATE_LEGACY=1
    stop_legacy_process "$LEGACY_ROOT/bin/AS_Auto_Switcher"
    for _rel in "accounts_store" "logs"; do
      if [ -d "$LEGACY_ROOT/$_rel" ]; then
        copy_dir_non_overwriting_manifest "$LEGACY_ROOT/$_rel" "$STAGE_ROOT/$_rel" "$_rel" "$LIVE_MANIFEST"
      fi
    done
    printf 'migrated_at=%s\nsource=%s\n' "$INSTALLED_AT" "$LEGACY_ROOT" > "$STAGE_ROOT/.migrated_from_as_auto_switcher"
    chmod 600 "$STAGE_ROOT/.migrated_from_as_auto_switcher"
    create_verified_legacy_backup "$LEGACY_ROOT" "$BACKUP_DIR" "accounts_store" "logs"
  fi

  if [ -e "$INSTALL_ROOT" ]; then
    mv "$INSTALL_ROOT" "$BACKUP_ROOT"
  fi
  if ! mv "$STAGE_ROOT" "$INSTALL_ROOT"; then
    if [ -e "$BACKUP_ROOT" ]; then
      mv "$BACKUP_ROOT" "$INSTALL_ROOT" || true
    fi
    rm -rf "$STAGE_ROOT" || true
    fail "Failed to promote staged Linux installation into '${INSTALL_ROOT}'"
  fi

  # Post-promotion Layer-2 integrity gate on live INSTALL_ROOT + sync BEFORE touching legacy.
  if [ ! -f "$INSTALL_ROOT/bin/The_CompanyS" ] || [ ! -s "$INSTALL_ROOT/bin/The_CompanyS" ]; then
    fail "Post-promotion check failed: canonical Linux executable missing at '${INSTALL_ROOT}/bin/The_CompanyS'."
  fi
  if [ ! -f "$INSTALL_ROOT/bin/ceo-kit" ] || [ ! -s "$INSTALL_ROOT/bin/ceo-kit" ]; then
    fail "Post-promotion check failed: ceo-kit Linux executable missing at '${INSTALL_ROOT}/bin/ceo-kit'."
  fi
  verify_manifest_against_root "$INSTALL_ROOT" "$LIVE_MANIFEST"
  rm -rf "$BACKUP_ROOT"

  # Remove legacy as-auto-switcher ONLY AFTER all 3 zero-data-loss layers PASS.
  if [ "$MIGRATE_LEGACY" -eq 1 ]; then
    if [ ! -f "$INSTALL_ROOT/.migrated_from_as_auto_switcher" ] || [ ! -f "$BACKUP_DIR/.backup_meta" ]; then
      fail "Refusing to remove legacy Linux root: migration marker or safety backup metadata missing."
    fi
    rm -rf "$LEGACY_ROOT"
    log "Migrated legacy data (SHA-256 verified), preserved safety backup at '${BACKUP_DIR}', and removed '${LEGACY_ROOT}'."
  fi

  # Symlink CLI/GUI entrypoints into ~/.local/bin and clean legacy symlinks best-effort.
  TARGET_ROOT="$INSTALL_ROOT"
  CEO_KIT_BIN="${INSTALL_ROOT}/bin/ceo-kit"
  BIN_LINK_DIR="$HOME/.local/bin"
  mkdir -p "$BIN_LINK_DIR"
  SYMLINK_PATH="${BIN_LINK_DIR}/the-company-s"
  CEO_KIT_LINK="${BIN_LINK_DIR}/ceo-kit"
  ln -sfn "${INSTALL_ROOT}/bin/The_CompanyS" "$SYMLINK_PATH"
  ln -sfn "$CEO_KIT_BIN" "$CEO_KIT_LINK"
  if [ -L "${BIN_LINK_DIR}/as-auto-switcher" ]; then
    rm -f "${BIN_LINK_DIR}/as-auto-switcher" || true
  fi
  if [ -L "${BIN_LINK_DIR}/ceo-plugin" ]; then
    rm -f "${BIN_LINK_DIR}/ceo-plugin" || true
  fi

  # Install desktop icon and Freedesktop .desktop entry, removing obsolete legacy files best-effort.
  SRC_ICON="$EXTRACT_DIR/share/icons/hicolor/256x256/apps/the-company-s.png"
  ICON_DIR="${DATA_HOME}/icons/hicolor/256x256/apps"
  if [ -f "$SRC_ICON" ]; then
    mkdir -p "$ICON_DIR"
    cp "$SRC_ICON" "${ICON_DIR}/the-company-s.png"
    chmod 644 "${ICON_DIR}/the-company-s.png"
    rm -f "${ICON_DIR}/as-auto-switcher.png" 2>/dev/null || true
  fi

  SRC_DESKTOP="$EXTRACT_DIR/share/applications/the-company-s.desktop"
  APPS_DIR="${DATA_HOME}/applications"
  if [ -f "$SRC_DESKTOP" ]; then
    mkdir -p "$APPS_DIR"
    case "$SYMLINK_PATH" in
      *" "*) EXEC_VALUE="\"${SYMLINK_PATH}\"" ;;
      *)     EXEC_VALUE="${SYMLINK_PATH}" ;;
    esac
    awk -v exec_val="$EXEC_VALUE" '
      $0 == "Exec=the-company-s" || $0 == "Exec=as-auto-switcher" || $0 == "Exec={{EXEC}}" {
        print "Exec=" exec_val
        next
      }
      { print }
    ' "$SRC_DESKTOP" > "${APPS_DIR}/the-company-s.desktop"
    chmod 644 "${APPS_DIR}/the-company-s.desktop"
    rm -f "${APPS_DIR}/as-auto-switcher.desktop" 2>/dev/null || true
  fi

  if command -v update-desktop-database >/dev/null 2>&1; then
    update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
  fi
  if command -v gtk-update-icon-cache >/dev/null 2>&1; then
    gtk-update-icon-cache -q -t -f "${DATA_HOME}/icons/hicolor" >/dev/null 2>&1 || true
  fi

  if ! "$CEO_KIT_BIN" provision-install --root "$TARGET_ROOT" --quiet; then
    warn "ceo-kit IDE provisioning reported partial warnings; The CompanyS installation succeeded and will self-heal on launch."
  fi

  log ""
  log "Installed The CompanyS v${VERSION} (linux/${ARCH}) to:"
  log "  Install root : ${INSTALL_ROOT}"
  log "  Symlink      : ${SYMLINK_PATH}"
  log "  CEO-Kit CLI  : ${CEO_KIT_LINK}"
  log "  Desktop file : ${APPS_DIR}/the-company-s.desktop"
  case ":${PATH:-}:" in
    *":${BIN_LINK_DIR}:"*) ;;
    *)
      log ""
      log "Note: Add '${BIN_LINK_DIR}' to your PATH to launch 'the-company-s' from any terminal."
      ;;
  esac
fi

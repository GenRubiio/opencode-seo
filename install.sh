#!/usr/bin/env bash
set -euo pipefail

# OpenCode SEO Installer
# Wraps everything in main() to prevent partial execution on network failure

main() {
    OPENCODE_CONFIG="${HOME}/.config/opencode"
    SKILL_DIR="${OPENCODE_CONFIG}/skills/seo"
    SKILLS_DIR="${OPENCODE_CONFIG}/skills"
    AGENT_DIR="${OPENCODE_CONFIG}/agents"
    COMMAND_DIR="${OPENCODE_CONFIG}/commands"
    REPO_URL="https://github.com/GenRubio/opencode-seo"

    echo "════════════════════════════════════════"
    echo "║   OpenCode SEO - Installer           ║"
    echo "║   Universal SEO Skill for OpenCode   ║"
    echo "════════════════════════════════════════"
    echo ""

    # Check prerequisites
    command -v python3 >/dev/null 2>&1 || { echo "x Python 3 is required but not installed."; exit 1; }
    command -v git >/dev/null 2>&1 || { echo "x Git is required but not installed."; exit 1; }

    # Check Python version
    PYTHON_VERSION=$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")')
    echo "v Python ${PYTHON_VERSION} detected"

    # Create directories
    mkdir -p "${SKILL_DIR}"
    mkdir -p "${AGENT_DIR}"
    mkdir -p "${COMMAND_DIR}"

    # Clone to temp directory
    TEMP_DIR=$(mktemp -d)
    trap "rm -rf ${TEMP_DIR}" EXIT

    echo "Downloading OpenCode SEO..."
    git clone --depth 1 "${REPO_URL}" "${TEMP_DIR}/opencode-seo" 2>/dev/null

    # Copy main skill files (seo/SKILL.md + references)
    echo "Installing skill files..."
    cp -r "${TEMP_DIR}/opencode-seo/seo/"* "${SKILL_DIR}/"

    # Copy sub-skills
    if [ -d "${TEMP_DIR}/opencode-seo/skills" ]; then
        for skill_dir in "${TEMP_DIR}/opencode-seo/skills"/*/; do
            skill_name=$(basename "${skill_dir}")
            target="${SKILLS_DIR}/${skill_name}"
            mkdir -p "${target}"
            cp -r "${skill_dir}"* "${target}/"
        done
    fi

    # Copy schema templates into skill dir for reference
    if [ -d "${TEMP_DIR}/opencode-seo/schema" ]; then
        mkdir -p "${SKILL_DIR}/schema"
        cp -r "${TEMP_DIR}/opencode-seo/schema/"* "${SKILL_DIR}/schema/"
    fi

    # Copy agents
    echo "Installing agents..."
    if [ -d "${TEMP_DIR}/opencode-seo/agents" ]; then
        cp -r "${TEMP_DIR}/opencode-seo/agents/"*.md "${AGENT_DIR}/" 2>/dev/null || true
    fi

    # Copy commands
    echo "Installing commands..."
    if [ -d "${TEMP_DIR}/opencode-seo/commands" ]; then
        cp -r "${TEMP_DIR}/opencode-seo/commands/"*.md "${COMMAND_DIR}/" 2>/dev/null || true
    fi

    # Copy shared scripts
    if [ -d "${TEMP_DIR}/opencode-seo/scripts" ]; then
        mkdir -p "${SKILL_DIR}/scripts"
        cp -r "${TEMP_DIR}/opencode-seo/scripts/"* "${SKILL_DIR}/scripts/"
    fi

    # Copy requirements.txt to skill dir so users can retry later
    cp "${TEMP_DIR}/opencode-seo/requirements.txt" "${SKILL_DIR}/requirements.txt" 2>/dev/null || true

    # Install Python dependencies (venv preferred, --user fallback)
    echo "Installing Python dependencies..."
    VENV_DIR="${SKILL_DIR}/.venv"
    if python3 -m venv "${VENV_DIR}" 2>/dev/null; then
        "${VENV_DIR}/bin/pip" install --quiet -r "${TEMP_DIR}/opencode-seo/requirements.txt" 2>/dev/null && \
            echo "  Installed in venv at ${VENV_DIR}" || \
            echo "  Warning: venv pip install failed. Run: ${VENV_DIR}/bin/pip install -r ${SKILL_DIR}/requirements.txt"
    else
        pip install --quiet --user -r "${TEMP_DIR}/opencode-seo/requirements.txt" 2>/dev/null || \
        echo "  Warning: Could not auto-install. Run: pip install --user -r ${SKILL_DIR}/requirements.txt"
    fi

    # Optional: Install Playwright browsers (for screenshot analysis)
    echo "Installing Playwright browsers (optional, for visual analysis)..."
    if [ -f "${VENV_DIR}/bin/playwright" ]; then
        "${VENV_DIR}/bin/python" -m playwright install chromium 2>/dev/null || \
        echo "  Warning: Playwright install failed. Visual analysis will use WebFetch fallback."
    else
        python3 -m playwright install chromium 2>/dev/null || \
        echo "  Warning: Playwright install failed. Visual analysis will use WebFetch fallback."
    fi

    echo ""
    echo "OpenCode SEO installed successfully!"
    echo ""
    echo "Usage:"
    echo "  1. Start OpenCode in your project:  opencode"
    echo "  2. Load the SEO skill:              /seo"
    echo "  3. Run a full audit:                /seo-audit https://example.com"
    echo "  4. Or delegate to an agent:         @seo-technical audit this site"
    echo ""
    echo "Available commands: /seo-audit /seo-page /seo-technical /seo-content"
    echo "                    /seo-schema /seo-images /seo-sitemap /seo-geo"
    echo "                    /seo-plan /seo-programmatic /seo-competitor-pages /seo-hreflang"
    echo ""
    echo "Python deps location: ${SKILL_DIR}/requirements.txt"
    echo "To uninstall: curl -fsSL ${REPO_URL}/raw/main/uninstall.sh | bash"
    echo "  (Windows) irm ${REPO_URL}/raw/main/uninstall.ps1 | iex"
}

main "$@"

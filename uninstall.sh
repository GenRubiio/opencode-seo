#!/usr/bin/env bash
set -euo pipefail

# OpenCode SEO Uninstaller
# Wraps everything in main() to prevent partial execution on network failure

main() {
    OPENCODE_CONFIG="${HOME}/.config/opencode"
    SKILL_DIR="${OPENCODE_CONFIG}/skills/seo"
    SKILLS_DIR="${OPENCODE_CONFIG}/skills"
    AGENT_DIR="${OPENCODE_CONFIG}/agents"
    COMMAND_DIR="${OPENCODE_CONFIG}/commands"

    echo "════════════════════════════════════════"
    echo "║   OpenCode SEO - Uninstaller         ║"
    echo "║   Universal SEO Skill for OpenCode   ║"
    echo "════════════════════════════════════════"
    echo ""

    # Remove main skill
    if [ -d "${SKILL_DIR}" ]; then
        rm -rf "${SKILL_DIR}"
        echo "v Removed skill: ${SKILL_DIR}"
    fi

    # Remove sub-skills
    for skill in seo-audit seo-page seo-technical seo-content seo-schema seo-images \
                 seo-sitemap seo-geo seo-plan seo-programmatic seo-competitor-pages seo-hreflang; do
        target="${SKILLS_DIR}/${skill}"
        if [ -d "${target}" ]; then
            rm -rf "${target}"
            echo "v Removed sub-skill: ${target}"
        fi
    done

    # Remove agents
    for agent in seo-technical seo-content seo-schema seo-sitemap seo-performance seo-visual; do
        file="${AGENT_DIR}/${agent}.md"
        if [ -f "${file}" ]; then
            rm -f "${file}"
            echo "v Removed agent: ${file}"
        fi
    done

    # Remove commands
    for cmd in seo-audit seo-page seo-technical seo-content seo-schema seo-images \
               seo-sitemap seo-geo seo-plan seo-programmatic seo-competitor-pages seo-hreflang; do
        file="${COMMAND_DIR}/${cmd}.md"
        if [ -f "${file}" ]; then
            rm -f "${file}"
            echo "v Removed command: ${file}"
        fi
    done

    echo ""
    echo "OpenCode SEO uninstalled successfully."
    echo ""
    echo "Reports (if any) were kept at: ~/.config/opencode/seo-reports/"
    echo "Remove them manually if no longer needed:"
    echo "  rm -rf ~/.config/opencode/seo-reports/"
}

main "$@"

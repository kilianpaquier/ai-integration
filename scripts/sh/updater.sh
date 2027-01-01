#!/bin/sh

set -eu

dir="$(realpath "$(dirname "$0")")"

error() {
  echo "$1" >&2
  return 1
}

tmp_root="$(mktemp -d)"
cleanup() {
  rm -rf "$tmp_root"
}
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

# every mktemp below, the helper scripts included, lands under $tmp_root and dies with it
export TMPDIR="$tmp_root"

copy_file() {
  mkdir -p "$(dirname "$2")"
  sed 's/[[:space:]]*$//' "$1" > "$2" # remove trailing whitespaces to avoid pre-commit hook failures
  if [ -n "$(tail -c1 "$2")" ]; then
    printf '\n' >> "$2"
  fi
}

# replaces $2's body with $1's body, keeping $2's own frontmatter.
missing=""
sync_body() {
  src="$1"
  out="$2"

  # without it the body cannot be split off, and $out would end up frontmatter-only
  head -n1 "$src" | grep -qxF -- '---' || error "$src: expected frontmatter on line 1, cannot split the body off"

  if [ ! -f "$out" ] || ! head -n1 "$out" | grep -qxF -- '---'; then
    missing="$missing $out"
    return 0
  fi

  merged="$(mktemp)"
  # the first awk stops on the frontmatter fence, before any body separator, the second starts after it
  awk 'NR == 1 { print; next } { print } $0 == "---" { exit }' "$out" > "$merged"
  awk 'f { print } !f && NR > 1 && $0 == "---" { f = 1 }' "$src" >> "$merged"

  copy_file "$merged" "$out"
}

################################################################
#
# Context7 skill sync
#
################################################################

# renovate: datasource=git-refs packageName=https://github.com/upstash/context7 depName=context7
context7_version=c3248289c2ad431a9f34849a3f3d047fc4400373 # master

context7_tmp="$("$dir/helpers/git-clone.sh" https://github.com/upstash/context7.git "$context7_version")"
context7_skills_dest="$dir/../../plugins/context7/.apm/skills"

sync_body "$context7_tmp/skills/context7-mcp/SKILL.md" "$context7_skills_dest/context7-mcp/SKILL.md"
# only sync docs part to keep the SKILL focused on docs search and not setup or skills installation
copy_file "$context7_tmp/skills/context7-cli/references/docs.md" "$context7_skills_dest/context7-cli/references/docs.md"

# add vendored LICENSE files (legal requirement)
copy_file "$context7_tmp/LICENSE" "$context7_skills_dest/context7-mcp/LICENSE"
copy_file "$context7_tmp/LICENSE" "$context7_skills_dest/context7-cli/references/LICENSE"

################################################################
#
# Claude Code official plugins
#
################################################################

# renovate: datasource=git-refs packageName=https://github.com/anthropics/claude-plugins-official depName=claude-plugins-official
claude_plugins_official_version=4b909c3492b350cdc42160ffe4b135e6f5c1db12 # main

claude_plugins_official_tmp="$("$dir/helpers/git-clone.sh" https://github.com/anthropics/claude-plugins-official.git "$claude_plugins_official_version")"

# code-simplifier
code_simplifier_dir="$dir/../../plugins/code-simplifier"
sync_body "$claude_plugins_official_tmp/plugins/code-simplifier/agents/code-simplifier.md" \
  "$code_simplifier_dir/.apm/agents/code-simplifier.agent.md"
sync_body "$claude_plugins_official_tmp/plugins/code-simplifier/agents/code-simplifier.md" \
  "$code_simplifier_dir/agents/code-simplifier.md"
sync_body "$claude_plugins_official_tmp/plugins/code-simplifier/agents/code-simplifier.md" \
  "$code_simplifier_dir/claude/agents/code-simplifier.agent.md"
sync_body "$claude_plugins_official_tmp/plugins/code-simplifier/agents/code-simplifier.md" \
  "$code_simplifier_dir/com.github.copilot/agents/code-simplifier.agent.md"
sync_body "$claude_plugins_official_tmp/plugins/code-simplifier/agents/code-simplifier.md" \
  "$code_simplifier_dir/.apm/skills/code-simplifier/SKILL.md"
copy_file "$claude_plugins_official_tmp/LICENSE" "$code_simplifier_dir/.apm/agents/LICENSE"
copy_file "$claude_plugins_official_tmp/LICENSE" "$code_simplifier_dir/agents/LICENSE"
copy_file "$claude_plugins_official_tmp/LICENSE" "$code_simplifier_dir/claude/agents/LICENSE"
copy_file "$claude_plugins_official_tmp/LICENSE" "$code_simplifier_dir/com.github.copilot/agents/LICENSE"
copy_file "$claude_plugins_official_tmp/LICENSE" "$code_simplifier_dir/.apm/skills/code-simplifier/LICENSE"

# feature-dev
feature_dev_dir="$dir/../../plugins/feature-dev"
feature_dev_apm_dir="$feature_dev_dir/.apm"
for agent in code-architect code-explorer code-reviewer; do
  sync_body "$claude_plugins_official_tmp/plugins/feature-dev/agents/$agent.md" "$feature_dev_apm_dir/agents/$agent.agent.md"
  sync_body "$claude_plugins_official_tmp/plugins/feature-dev/agents/$agent.md" "$feature_dev_dir/agents/$agent.md"
  sync_body "$claude_plugins_official_tmp/plugins/feature-dev/agents/$agent.md" "$feature_dev_dir/claude/agents/$agent.agent.md"
  sync_body "$claude_plugins_official_tmp/plugins/feature-dev/agents/$agent.md" \
    "$feature_dev_dir/com.github.copilot/agents/$agent.agent.md"
done
sync_body "$claude_plugins_official_tmp/plugins/feature-dev/commands/feature-dev.md" "$feature_dev_apm_dir/skills/feature-dev/SKILL.md"
copy_file "$claude_plugins_official_tmp/LICENSE" "$feature_dev_apm_dir/agents/LICENSE"
copy_file "$claude_plugins_official_tmp/LICENSE" "$feature_dev_dir/agents/LICENSE"
copy_file "$claude_plugins_official_tmp/LICENSE" "$feature_dev_dir/claude/agents/LICENSE"
copy_file "$claude_plugins_official_tmp/LICENSE" "$feature_dev_apm_dir/skills/feature-dev/LICENSE"
copy_file "$claude_plugins_official_tmp/LICENSE" "$feature_dev_dir/com.github.copilot/agents/LICENSE"

################################################################
#
# Caveman
#
################################################################

# renovate: datasource=github-tags packageName=JuliusBrussee/caveman depName=caveman
caveman_version=35c0b3066f039a5e49f07faec2585270da15e37f # v5.1.0

caveman_tmp="$("$dir/helpers/git-clone.sh" https://github.com/JuliusBrussee/caveman.git "$caveman_version")"
caveman_dir="$dir/../../plugins/cave-talk"
caveman_apm_dir="$caveman_dir/.apm"
caveman_scripts_dir="$caveman_dir/scripts"

caveman_copy_licenses() {
  for license in LICENSE NOTICE LICENSE-MIT; do
    copy_file "$caveman_tmp/$license" "$1/$license"
  done
}
for skill in caveman caveman-commit caveman-explore megacave ultracave; do
  sync_body "$caveman_tmp/skills/$skill/SKILL.md" "$caveman_apm_dir/skills/$skill/SKILL.md"
  caveman_copy_licenses "$caveman_apm_dir/skills/$skill"
done
for hook_module in caveman-config caveman-parse; do
  copy_file "$caveman_tmp/src/hooks/$hook_module.js" "$caveman_scripts_dir/vendor/$hook_module.js"
done
caveman_copy_licenses "$caveman_scripts_dir/vendor"

caveman_script="$caveman_scripts_dir/caveman-activate.js"

# inlines the already-synced $1 SKILL.md (frontmatter stripped) into the session start script, as the $2 constant.
inline_skill() {
  rules="$(mktemp)"
  sed -e '2,/^---$/d' -e '1d' "$caveman_apm_dir/skills/$1/SKILL.md" > "$rules"
  escaped="$(mktemp)"
  # shellcheck disable=SC2016
  sed -e 's/\\/\\\\/g' -e 's/`/\\`/g' -e 's/\${/\\${/g' "$rules" > "$escaped"

  # without both markers the sed below silently no-ops, or deletes everything down to EOF
  for marker in "const $2 = \`" '`.trim()'; do
    grep -qxF -- "$marker" "$caveman_script" ||
      error "$caveman_script: missing the '$marker' marker the inline sed relies on"
  done

  sed -i -e "/^const $2 = \`\$/,/^\`\\.trim()\$/{//!d}" -e "/^const $2 = \`\$/r $escaped" "$caveman_script"
}

inline_skill caveman CAVEMAN
inline_skill megacave MEGACAVE
inline_skill ultracave ULTRACAVE

################################################################

if [ -n "$missing" ]; then
  error "missing destination frontmatter, author it before syncing:$missing"
fi

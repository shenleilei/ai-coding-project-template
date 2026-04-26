#!/usr/bin/env bash

set -euo pipefail

template_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
scan_root="${1:-/root}"

declare -a repos=()
declare -a skipped=()

collect_repos() {
  while IFS= read -r git_dir; do
    local repo_root
    repo_root="${git_dir%/.git}"
    if [[ "$repo_root" == "$template_root" ]]; then
      continue
    fi
    repos+=("$repo_root")
  done < <(find "$scan_root" -maxdepth 2 -type d -name .git | sort)
}

relative_link_target() {
  local source="$1"
  local target="$2"
  realpath --relative-to="$(dirname "$target")" "$source"
}

ensure_symlink() {
  local source="$1"
  local target="$2"
  local desired
  mkdir -p "$(dirname "$target")"
  desired="$(relative_link_target "$source" "$target")"

  if [[ -L "$target" ]]; then
    if [[ "$(readlink "$target")" == "$desired" ]]; then
      return
    fi
    ln -sfn "$desired" "$target"
    return
  fi

  if [[ -e "$target" ]]; then
    skipped+=("$target")
    return
  fi

  ln -s "$desired" "$target"
}

ensure_claude_md() {
  local repo="$1"
  local file="$repo/CLAUDE.md"
  local tmp

  if [[ ! -e "$file" ]]; then
    tmp="$(mktemp)"
    {
      printf '%s\n' '# CLAUDE.md'
      printf '\n'
      printf '%s\n' 'This repository follows the shared AI development standard in:'
      printf '\n'
      printf '%s\n' '- `AGENTS.md`'
      printf '%s\n' '- `PROJECT_STANDARD.md`'
      printf '%s\n' '- `PLANS.md`'
      printf '%s\n' '- `REVIEW.md`'
      printf '%s\n' '- `DELIVERY_CHECKLIST.md`'
      printf '\n'
      printf '%s\n' '## Local Reminder'
      printf '\n'
      printf '%s\n' '- Use the `changes/` workflow for non-trivial work.'
      printf '%s\n' '- Add repo-specific architecture, commands, and constraints here when useful.'
    } > "$tmp"
    mv "$tmp" "$file"
    return
  fi

  if grep -q 'PROJECT_STANDARD.md' "$file"; then
    return
  fi

  tmp="$(mktemp)"
  {
    printf '%s\n' '# CLAUDE.md'
    printf '\n'
    printf '%s\n' 'This repository follows the shared AI development standard in:'
    printf '\n'
    printf '%s\n' '- `AGENTS.md`'
    printf '%s\n' '- `PROJECT_STANDARD.md`'
    printf '%s\n' '- `PLANS.md`'
    printf '%s\n' '- `REVIEW.md`'
    printf '%s\n' '- `DELIVERY_CHECKLIST.md`'
    printf '\n'
    printf '%s\n' 'Repo-specific context follows below.'
    printf '\n'
    sed '1{/^# CLAUDE\.md$/d;}' "$file"
  } > "$tmp"
  mv "$tmp" "$file"
}

install_repo_standard() {
  local repo="$1"

  ensure_symlink "$template_root/AGENTS.md" "$repo/AGENTS.md"
  ensure_symlink "$template_root/PROJECT_STANDARD.md" "$repo/PROJECT_STANDARD.md"
  ensure_symlink "$template_root/PLANS.md" "$repo/PLANS.md"
  ensure_symlink "$template_root/REVIEW.md" "$repo/REVIEW.md"
  ensure_symlink "$template_root/DELIVERY_CHECKLIST.md" "$repo/DELIVERY_CHECKLIST.md"

  ensure_symlink "$template_root/.github/copilot-instructions.md" "$repo/.github/copilot-instructions.md"
  ensure_symlink "$template_root/.kiro/steering/engineering.md" "$repo/.kiro/steering/engineering.md"
  ensure_symlink "$template_root/.kiro/steering/product.md" "$repo/.kiro/steering/product.md"
  ensure_symlink "$template_root/.kiro/steering/quality.md" "$repo/.kiro/steering/quality.md"

  mkdir -p "$repo/changes/_templates/feature"
  mkdir -p "$repo/changes/_templates/bugfix"
  mkdir -p "$repo/specs/current"
  mkdir -p "$repo/docs"

  ensure_symlink "$template_root/changes/README.md" "$repo/changes/README.md"
  ensure_symlink "$template_root/changes/_templates/feature/requirements.md" "$repo/changes/_templates/feature/requirements.md"
  ensure_symlink "$template_root/changes/_templates/feature/design.md" "$repo/changes/_templates/feature/design.md"
  ensure_symlink "$template_root/changes/_templates/feature/tasks.md" "$repo/changes/_templates/feature/tasks.md"
  ensure_symlink "$template_root/changes/_templates/bugfix/bugfix.md" "$repo/changes/_templates/bugfix/bugfix.md"
  ensure_symlink "$template_root/changes/_templates/bugfix/design.md" "$repo/changes/_templates/bugfix/design.md"
  ensure_symlink "$template_root/changes/_templates/bugfix/tasks.md" "$repo/changes/_templates/bugfix/tasks.md"
  ensure_symlink "$template_root/specs/current/README.md" "$repo/specs/current/README.md"
  ensure_symlink "$template_root/docs/research-notes.md" "$repo/docs/research-notes.md"

  ensure_claude_md "$repo"
}

print_summary() {
  printf '%s\n' "Applied shared standard to ${#repos[@]} repositories:"
  printf '%s\n' "${repos[@]}"

  if (( ${#skipped[@]} > 0 )); then
    printf '\n%s\n' 'Skipped existing files:'
    printf '%s\n' "${skipped[@]}"
  fi
}

collect_repos

if (( ${#repos[@]} == 0 )); then
  printf '%s\n' "No git repositories found under $scan_root."
  exit 0
fi

for repo in "${repos[@]}"; do
  install_repo_standard "$repo"
done

print_summary

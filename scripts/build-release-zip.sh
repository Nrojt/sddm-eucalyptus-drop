#!/usr/bin/env bash

set -euo pipefail

script_dir=$(dirname "$(readlink -f "$0")")
repo_root=$(dirname "$script_dir")
theme_dir_name="eucalyptus-drop"

cd "$repo_root"

version=$(awk -F= '/^Version=/{print $2; exit}' metadata.desktop)
if [[ -z "$version" ]]; then
    printf 'Could not determine theme version from metadata.desktop\n' >&2
    exit 1
fi

output_zip=${1:-"$repo_root/sddm-eucalyptus-drop-v${version}.zip"}
fallback_zip=${2:-}

required_paths=(
    Assets
    AUTHORS
    Backgrounds
    CHANGELOG.md
    Components
    COPYING.md
    Main.qml
    metadata.desktop
    Previews
    README.md
    theme.conf
)

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT
stage_dir="$tmp_dir/$theme_dir_name"
mkdir -p "$stage_dir"

for path in "${required_paths[@]}"; do
    cp -a "$repo_root/$path" "$stage_dir/"
done

resolve_lfs_pointer() {
    local rel_path="$1"
    local staged_path="$stage_dir/$rel_path"
    local mime_type

    mime_type=$(file -b --mime-type "$staged_path")
    [[ "$mime_type" == text/* ]] || return 0

    if [[ -z "$fallback_zip" || ! -f "$fallback_zip" ]]; then
        printf 'Unresolved LFS placeholder: %s\n' "$rel_path" >&2
        printf 'Provide a valid prior release zip as the second argument if you need to repair placeholders.\n' >&2
        exit 1
    fi

    if ! unzip -p "$fallback_zip" "$theme_dir_name/$rel_path" > "$staged_path"; then
        printf 'Missing %s in fallback archive %s\n' "$rel_path" "$fallback_zip" >&2
        exit 1
    fi

    mime_type=$(file -b --mime-type "$staged_path")
    if [[ "$mime_type" == text/* ]]; then
        printf 'Fallback archive still contains a placeholder for %s\n' "$rel_path" >&2
        exit 1
    fi
}

shopt -s nullglob
for rel_path in Backgrounds/* Previews/*; do
    case "$rel_path" in
        *.jpg|*.png)
            resolve_lfs_pointer "$rel_path"
            ;;
    esac
done

rm -f "$output_zip"
(
    cd "$tmp_dir"
    zip -qr "$output_zip" "$theme_dir_name"
)

printf 'Created %s\n' "$output_zip"
if [[ -n "$fallback_zip" ]]; then
    printf 'Used fallback asset source: %s\n' "$fallback_zip"
fi

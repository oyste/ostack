#!/usr/bin/env bash
# Both clients read the same skill directories directly from this checkout.
set -euo pipefail
repo=$(cd "$(dirname "$0")" && pwd -P)

# Retire only links created by this checkout, including the old split layout.
clean_links() {
	local dir=$1 old=$2 link name target
	for link in "$dir"/*; do
		[[ -L $link ]] || continue
		name=${link##*/}
		target=$(readlink "$link")
		if [[ $target == "$repo/$old/$name" ||
			  ( $target == "$repo/skills/$name" && ! -f $target/SKILL.md ) ]]; then
			rm "$link"
		fi
	done
}

install_skills() {
	local dir=$1 client=$2 file skill link count=0
	mkdir -p "$dir"
	clean_links "$dir" "$client/skills"
	for file in "$repo"/skills/*/SKILL.md; do
		[[ -f $file ]] || continue
		skill=${file%/*}
		link="$dir/${skill##*/}"
		if [[ -L $link || -e $link ]]; then
			if [[ ! -L $link || $(readlink "$link") != "$skill" ]]; then
				echo "Skipping unmanaged path $link" >&2
				continue
			fi
		else
			ln -s "$skill" "$link"
		fi
		count=$((count + 1))
	done
	echo "ostack: $count skills in $dir"
}

claude_home=${CLAUDE_CONFIG_DIR:-"$HOME/.claude"}
clean_links "$claude_home/agents" claude/agents
install_skills "$claude_home/skills" claude
install_skills "${CODEX_HOME:-$HOME/.codex}/skills" codex

case $(git -C "$repo" config --get core.hooksPath || true) in
	'') git -C "$repo" config --local core.hooksPath .githooks ;;
	.githooks) ;;
	*) echo "Keeping custom Git hooks. Run ./install.sh after pulling." >&2 ;;
esac

#!/bin/sh
# Installs Bycatch v0.8.0 on macOS and Linux and sets this computer up:
#
#   curl -fsSL https://raw.githubusercontent.com/ostrenkiy/homebrew-tap/main/install.sh | sh
#
# It downloads one archive, checks it against the checksum below, copies the program to
# ~/.local/bin and runs `bycatch setup`, which says what it will change and asks two questions.
# A program that is here already on a computer that was never set up is only updated.
# Options after "sh -s --" go to `bycatch setup`. To take everything out: bycatch setup --remove
# Written by `go run ./release` in the repository of Bycatch. Do not edit it here.
set -eu

fail() {
	echo "Bycatch was not installed: $1" >&2
	exit 1
}

# Everything is in a function, so that half a download does nothing.
main() {
	case "$(uname -s)-$(uname -m)" in
	Darwin-*) url=https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.8.0/bycatch-v0.8.0-macos.zip sum=e412ef720d8422e2dd3222f749ddf20174679e7a246e9acfca52b51a37dec786 ;;
	Linux-x86_64 | Linux-amd64) url=https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.8.0/bycatch-v0.8.0-linux-amd64.tar.gz sum=828acffbe470d3d33c5389738f54cf23bb6c64b4c716f35d90e087e49d6a03c5 ;;
	Linux-aarch64 | Linux-arm64) url=https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.8.0/bycatch-v0.8.0-linux-arm64.tar.gz sum=9d6352d8c28bcdd20583a377e9b19b60c33e0824dc7baf0423c6a4f75ef01ee2 ;;
	Linux-*) fail "there is no download for a Linux computer of the type $(uname -m) yet." ;;
	*) fail "this line is for macOS and Linux. The one for Windows is at https://github.com/ostrenkiy/homebrew-tap" ;;
	esac

	# A copy that a package manager looks after stays with it.
	program=$(command -v bycatch 2>/dev/null || true)
	if [ -n "$program" ] && command -v brew >/dev/null 2>&1 && brew list --formula bycatch >/dev/null 2>&1; then
		echo "Bycatch is here already, from Homebrew. \`brew upgrade bycatch\` updates it."
		"$program" setup --help >/dev/null 2>&1 || {
			echo "It is too old for this: update it, then run \`bycatch setup\`." >&2
			exit 1
		}
	else
		had=
		[ ! -x "${BYCATCH_INSTALL_DIR:-$HOME/.local/bin}/bycatch" ] || had=1
		get
		# An update writes no hooks for somebody who never ran the setup, such as a person who has only
		# repositories with files from `bycatch init`. Options say that a setup is wanted.
		if [ -n "$had" ] && [ $# -eq 0 ] && never_set_up; then
			run=bycatch
			command -v bycatch >/dev/null 2>&1 || run=$program
			echo "This computer was never set up, so nothing else was changed. To set it up: $run setup"
			return
		fi
	fi

	# The script itself comes through standard input, so a person is asked at the terminal.
	if [ -t 1 ] && (: </dev/tty) 2>/dev/null; then
		"$program" setup "$@" </dev/tty
	else
		"$program" setup "$@" </dev/null
	fi
}

# The program says it, asked in an empty folder. Without a clear answer the setup runs.
never_set_up() {
	case "$(cd "$work" && "$program" check --json 2>/dev/null </dev/null)" in
	*'"part":"setup","code":"none"'*) return 0 ;;
	esac
	return 1
}

get() {
	command -v curl >/dev/null 2>&1 || fail "it needs curl, which was not found."
	work=$(mktemp -d) || fail "no temporary folder could be made."
	trap 'rm -rf "$work"' EXIT
	curl -fsSL --retry 2 -o "$work/${url##*/}" "$url" ||
		fail "the download did not work. Look at your connection and run the line again: $url"
	if command -v sha256sum >/dev/null 2>&1; then
		have=$(sha256sum "$work/${url##*/}")
	else
		have=$(shasum -a 256 "$work/${url##*/}")
	fi
	[ "${have%% *}" = "$sum" ] ||
		fail "the download is not the file that was published, so it was thrown away. Run the line again; if it stays so, tell us."
	case "$url" in
	*.zip) folder=$(basename "$url" .zip) && ditto -x -k "$work/${url##*/}" "$work" ;;
	*) folder=$(basename "$url" .tar.gz) && tar -xzf "$work/${url##*/}" -C "$work" ;;
	esac || fail "the download could not be unpacked."
	BYCATCH_INSTALL_PART=1 sh "$work/$folder/install.sh" || exit 1
	program=${BYCATCH_INSTALL_DIR:-$HOME/.local/bin}/bycatch
}

main "$@"

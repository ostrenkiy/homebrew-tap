#!/bin/sh
# Installs Bycatch v0.6.0 on macOS and Linux and sets this computer up:
#
#   curl -fsSL https://raw.githubusercontent.com/ostrenkiy/homebrew-tap/main/install.sh | sh
#
# It downloads one archive, checks it against the checksum below, copies the program to
# ~/.local/bin and runs `bycatch setup`, which says what it will change and asks one question.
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
	Darwin-*) url=https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.6.0/bycatch-v0.6.0-macos.zip sum=1d212bd58e967f4155bb9a9b2132a4f7a0cefd78f84bda5018b74a51185f178f ;;
	Linux-x86_64 | Linux-amd64) url=https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.6.0/bycatch-v0.6.0-linux-amd64.tar.gz sum=67751e3cf8727ea997cf3c9c14f7511bad9718ab1e55c7a6da6843d48cec5a90 ;;
	Linux-aarch64 | Linux-arm64) url=https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.6.0/bycatch-v0.6.0-linux-arm64.tar.gz sum=41d07a5c67cf22323e1695017c898b7e49387cf95727afa107712d53b1c232f5 ;;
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
		get
	fi

	# The script itself comes through standard input, so a person is asked at the terminal.
	if [ -t 1 ] && (: </dev/tty) 2>/dev/null; then
		"$program" setup "$@" </dev/tty
	else
		"$program" setup "$@" </dev/null
	fi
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

# Bycatch

**Your coding agent notices a lot. Bycatch keeps what matters, and your backlog clean.** It works with Claude Code and
Codex, on macOS, Linux and Windows. What it does is told [on its own page](https://github.com/ostrenkiy/bycatch).

This repository holds what you need to install it: the one line, the entries for Homebrew and Scoop, and the
[releases](https://github.com/ostrenkiy/homebrew-tap/releases). It is an early version.

**macOS and Linux:**

```sh
curl -fsSL https://raw.githubusercontent.com/ostrenkiy/homebrew-tap/main/install.sh | sh
```

**Windows**, in PowerShell:

```powershell
irm https://raw.githubusercontent.com/ostrenkiy/homebrew-tap/main/install.ps1 | iex
```

It installs one program, says what it will change, and asks where your tasks should go. Then every Git repository on the
computer has an inbox. `bycatch setup --remove` takes everything out again.

You prefer [Homebrew](https://brew.sh) or [Scoop](https://scoop.sh)? Install it with one of these, then run `bycatch setup`:

```sh
brew install ostrenkiy/tap/bycatch
```

```powershell
scoop bucket add bycatch https://github.com/ostrenkiy/homebrew-tap
scoop install bycatch/bycatch
```

The [guide](GETTING-STARTED.md) takes you through the first session, updating, and taking Bycatch out again. Agents: start with
[this part](GETTING-STARTED.md#if-you-are-an-agent). Up to v0.4.0 it was called `tq`; the guide says
[how to change over](GETTING-STARTED.md#if-you-had-tq).

Something confused you or broke? [Start a discussion](https://github.com/ostrenkiy/bycatch/discussions/new/choose)
with what `bycatch version` prints and your system. Discussions are public, so leave out anything private.

Apache-2.0. The licences of what is compiled in are in each download, in `THIRD_PARTY.md`.

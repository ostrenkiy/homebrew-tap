# Bycatch

Bycatch is an inbox for what coding agents leave behind: follow-ups, decisions, ideas and questions that
turn up in a session of Claude Code or Codex and would be gone with it. The agent notes them, is asked
to sort them at the end of its turn, and the next session starts with a list of what is still open.

This repository holds what you need to install it: the entries for Homebrew and Scoop, and the
[releases](https://github.com/ostrenkiy/homebrew-tap/releases). It is an early test version.

Up to v0.4.0 it was called `tq`. If you have that, the guide says [how to change over](GETTING-STARTED.md#if-you-had-tq).

The quickest way is to let your agent do it. In a repository of yours, tell Claude Code or Codex:

> Install Bycatch and set it up for this project. The guide is at
> https://github.com/ostrenkiy/homebrew-tap/blob/main/GETTING-STARTED.md

Agents: start with [this part](GETTING-STARTED.md#if-you-are-an-agent) of the guide.

**macOS and Linux**, with [Homebrew](https://brew.sh):

```sh
brew install ostrenkiy/tap/bycatch
```

**Windows**, with [Scoop](https://scoop.sh) and [Git for Windows](https://git-scm.com/downloads/win):

```powershell
scoop bucket add bycatch https://github.com/ostrenkiy/homebrew-tap
scoop install bycatch/bycatch
```

Then, in a repository of yours, run `bycatch init`. The [guide](GETTING-STARTED.md) takes you through the
first session, updating, and taking Bycatch out again. It also has a way without Homebrew or Scoop.

Something confused you or broke? [Start a discussion](https://github.com/ostrenkiy/bycatch/discussions/new/choose)
with what `bycatch version` prints and your system. Discussions are public, so leave out anything private.

Apache-2.0. The licences of what is compiled in are in each download, in `THIRD_PARTY.md`.

# Written by `go run ./release` in the repository of bycatch. Do not edit it here.
class Bycatch < Formula
  desc "Inbox for what coding agents leave behind"
  homepage "https://github.com/ostrenkiy/homebrew-tap"
  version "0.8.0"
  license "Apache-2.0"

  # One file for both processors; Homebrew's style wants each to be named.
  on_macos do
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.8.0/bycatch-v0.8.0-macos.zip"
      sha256 "e412ef720d8422e2dd3222f749ddf20174679e7a246e9acfca52b51a37dec786"
    end
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.8.0/bycatch-v0.8.0-macos.zip"
      sha256 "e412ef720d8422e2dd3222f749ddf20174679e7a246e9acfca52b51a37dec786"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.8.0/bycatch-v0.8.0-linux-amd64.tar.gz"
      sha256 "828acffbe470d3d33c5389738f54cf23bb6c64b4c716f35d90e087e49d6a03c5"
    end
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.8.0/bycatch-v0.8.0-linux-arm64.tar.gz"
      sha256 "9d6352d8c28bcdd20583a377e9b19b60c33e0824dc7baf0423c6a4f75ef01ee2"
    end
  end

  def install
    bin.install "bycatch"
    doc.install "GETTING-STARTED.md"
  end

  def caveats
    <<~EOS
      Next, once for this computer: bycatch setup
      Restart Claude Code or Codex if one is running.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bycatch version")
  end
end

# Written by `go run ./release` in the repository of tq. Do not edit it here.
class Tq < Formula
  desc "Inbox for what coding agents leave behind"
  homepage "https://github.com/ostrenkiy/homebrew-tap"
  version "0.4.0"
  license "Apache-2.0"

  # One file for both processors; Homebrew's style wants each to be named.
  on_macos do
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.4.0/tq-v0.4.0-macos.zip"
      sha256 "04ba4505ea88b6dae88c743b54bdf9c4f9e6d35e6846f93996192791cf9416a9"
    end
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.4.0/tq-v0.4.0-macos.zip"
      sha256 "04ba4505ea88b6dae88c743b54bdf9c4f9e6d35e6846f93996192791cf9416a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.4.0/tq-v0.4.0-linux-amd64.tar.gz"
      sha256 "17dfd8df0c0cac8be0cff5fd4739994a91ecd8f424f636b164d7c0612fb95162"
    end
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.4.0/tq-v0.4.0-linux-arm64.tar.gz"
      sha256 "6dcf2727487cf10855bfa3e8ae0d763952df68ce50da444ccaf029e0900ef175"
    end
  end

  def install
    bin.install "tq"
    doc.install "GETTING-STARTED.md"
  end

  def caveats
    <<~EOS
      Next: in a repository of yours, run: tq init
      Restart Claude Code or Codex if one is running.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tq version")
  end
end

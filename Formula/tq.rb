# Written by `go run ./release` in the repository of tq. Do not edit it here.
class Tq < Formula
  desc "Inbox for what coding agents leave behind"
  homepage "https://github.com/ostrenkiy/homebrew-tap"
  version "0.1.0"
  license "Apache-2.0"

  # One file for both processors; Homebrew's style wants each to be named.
  on_macos do
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.1.0/tq-v0.1.0-macos.zip"
      sha256 "8e7675c45b919b6b3add9bf39d85de95cb6c997e463034915820473018d38c2a"
    end
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.1.0/tq-v0.1.0-macos.zip"
      sha256 "8e7675c45b919b6b3add9bf39d85de95cb6c997e463034915820473018d38c2a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.1.0/tq-v0.1.0-linux-amd64.tar.gz"
      sha256 "336f0b3f2ad315e787beb453b03b88c6c8a3078ff564fa23918f2eb41ecec6bb"
    end
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.1.0/tq-v0.1.0-linux-arm64.tar.gz"
      sha256 "8e486f36b0ac5b8188f387e276ed115bea34add8d9bbed58eb0a39d64b75ef9a"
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

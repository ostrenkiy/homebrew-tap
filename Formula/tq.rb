# Written by `go run ./release` in the repository of tq. Do not edit it here.
class Tq < Formula
  desc "Inbox for what coding agents leave behind"
  homepage "https://github.com/ostrenkiy/homebrew-tap"
  version "0.2.0"
  license "Apache-2.0"

  # One file for both processors; Homebrew's style wants each to be named.
  on_macos do
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.2.0/tq-v0.2.0-macos.zip"
      sha256 "7920dc9db68aff32e993826505c005dbd2d1a78cb4c786a6e54e4a76a9d6c415"
    end
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.2.0/tq-v0.2.0-macos.zip"
      sha256 "7920dc9db68aff32e993826505c005dbd2d1a78cb4c786a6e54e4a76a9d6c415"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.2.0/tq-v0.2.0-linux-amd64.tar.gz"
      sha256 "3c4b36ed770d053042bd78fbeb7fbb07ca3dd3346a0a9d07f426f1ca67021f8c"
    end
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.2.0/tq-v0.2.0-linux-arm64.tar.gz"
      sha256 "ce146d186f54e31625fb5054d28f662c013f5dc4f26696f4d4006cd72adfbbea"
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

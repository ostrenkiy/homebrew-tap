# Written by `go run ./release` in the repository of tq. Do not edit it here.
class Tq < Formula
  desc "Inbox for what coding agents leave behind"
  homepage "https://github.com/ostrenkiy/homebrew-tap"
  version "0.3.0"
  license "Apache-2.0"

  # One file for both processors; Homebrew's style wants each to be named.
  on_macos do
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.3.0/tq-v0.3.0-macos.zip"
      sha256 "f7a17fdc7f69e930d0fe6c9fc7265a2c87ec6e1c852f0e1d6e07a19e5b355fc3"
    end
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.3.0/tq-v0.3.0-macos.zip"
      sha256 "f7a17fdc7f69e930d0fe6c9fc7265a2c87ec6e1c852f0e1d6e07a19e5b355fc3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.3.0/tq-v0.3.0-linux-amd64.tar.gz"
      sha256 "2bfbc161a219b5ebc0ce06b172c5c77907f4e2491bbd8bb2288d0b149c3c4ab7"
    end
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.3.0/tq-v0.3.0-linux-arm64.tar.gz"
      sha256 "75f1b818116476d222b63fad3012a511fb0717637ce942744c85dab1fb6d0904"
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

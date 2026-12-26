# Written by `go run ./release` in the repository of bycatch. Do not edit it here.
class Bycatch < Formula
  desc "Inbox for what coding agents leave behind"
  homepage "https://github.com/ostrenkiy/homebrew-tap"
  version "0.7.0"
  license "Apache-2.0"

  # One file for both processors; Homebrew's style wants each to be named.
  on_macos do
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.7.0/bycatch-v0.7.0-macos.zip"
      sha256 "48a3ee79582caa6b799d7ce89857d711389003ba625c038f3a269bbd17dd4b96"
    end
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.7.0/bycatch-v0.7.0-macos.zip"
      sha256 "48a3ee79582caa6b799d7ce89857d711389003ba625c038f3a269bbd17dd4b96"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.7.0/bycatch-v0.7.0-linux-amd64.tar.gz"
      sha256 "82e5fba738db6642107355a55df15f0568ff87e7f38f3674eb5c4b528967a031"
    end
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.7.0/bycatch-v0.7.0-linux-arm64.tar.gz"
      sha256 "44d79e4a06e78e985ebd38ee77db778037702f7ba1d5370534db32019af72be0"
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

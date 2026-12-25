# Written by `go run ./release` in the repository of bycatch. Do not edit it here.
class Bycatch < Formula
  desc "Inbox for what coding agents leave behind"
  homepage "https://github.com/ostrenkiy/homebrew-tap"
  version "0.6.0"
  license "Apache-2.0"

  # One file for both processors; Homebrew's style wants each to be named.
  on_macos do
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.6.0/bycatch-v0.6.0-macos.zip"
      sha256 "1d212bd58e967f4155bb9a9b2132a4f7a0cefd78f84bda5018b74a51185f178f"
    end
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.6.0/bycatch-v0.6.0-macos.zip"
      sha256 "1d212bd58e967f4155bb9a9b2132a4f7a0cefd78f84bda5018b74a51185f178f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.6.0/bycatch-v0.6.0-linux-amd64.tar.gz"
      sha256 "67751e3cf8727ea997cf3c9c14f7511bad9718ab1e55c7a6da6843d48cec5a90"
    end
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.6.0/bycatch-v0.6.0-linux-arm64.tar.gz"
      sha256 "41d07a5c67cf22323e1695017c898b7e49387cf95727afa107712d53b1c232f5"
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

# Written by `go run ./release` in the repository of bycatch. Do not edit it here.
class Bycatch < Formula
  desc "Inbox for what coding agents leave behind"
  homepage "https://github.com/ostrenkiy/homebrew-tap"
  version "0.5.0"
  license "Apache-2.0"

  # One file for both processors; Homebrew's style wants each to be named.
  on_macos do
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.5.0/bycatch-v0.5.0-macos.zip"
      sha256 "f0b7c190d8c97bb3980837fd775101f570c178f7436e92b388918b6387c13c89"
    end
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.5.0/bycatch-v0.5.0-macos.zip"
      sha256 "f0b7c190d8c97bb3980837fd775101f570c178f7436e92b388918b6387c13c89"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.5.0/bycatch-v0.5.0-linux-amd64.tar.gz"
      sha256 "f66460b36814d7d3175003e77e261116a85c108dd905b36977c99a22c8965a4e"
    end
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.5.0/bycatch-v0.5.0-linux-arm64.tar.gz"
      sha256 "feb5014e36181f744c67c0e6ce713efb5703937ed032a0d32602abea74deb304"
    end
  end

  def install
    bin.install "bycatch"
    doc.install "GETTING-STARTED.md"
  end

  def caveats
    <<~EOS
      Next: in a repository of yours, run: bycatch init
      Restart Claude Code or Codex if one is running.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/bycatch version")
  end
end

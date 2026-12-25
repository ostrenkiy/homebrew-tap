# Written by `go run ./release` in the repository of bycatch. Do not edit it here.
class Bycatch < Formula
  desc "Inbox for what coding agents leave behind"
  homepage "https://github.com/ostrenkiy/homebrew-tap"
  version "0.5.1"
  license "Apache-2.0"

  # One file for both processors; Homebrew's style wants each to be named.
  on_macos do
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.5.1/bycatch-v0.5.1-macos.zip"
      sha256 "ad95816d689ce8527a6816af85a7e934b8c7e3151c81c09daa76a5c03339d59b"
    end
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.5.1/bycatch-v0.5.1-macos.zip"
      sha256 "ad95816d689ce8527a6816af85a7e934b8c7e3151c81c09daa76a5c03339d59b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.5.1/bycatch-v0.5.1-linux-amd64.tar.gz"
      sha256 "5fef5b76522339be415bf38ddd0c70fdd17f8f10b303084c86decc1bc1c29a68"
    end
    on_arm do
      url "https://github.com/ostrenkiy/homebrew-tap/releases/download/v0.5.1/bycatch-v0.5.1-linux-arm64.tar.gz"
      sha256 "be97a49d60115f787737412c26c3073c8dd09418f197dddc5109cd43dc497a85"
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

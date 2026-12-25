# typed: false
# frozen_string_literal: true

class Threadgrep < Formula
  desc "Find old AI coding-agent conversations by what was said in them"
  homepage "https://github.com/GeiserX/threadgrep"
  version "0.1.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.1.0/threadgrep-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "6bd501e5360e9763ab407c13b0c98575c98eec25701308a8f91017901c98d6ae"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.1.0/threadgrep-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9f000c5e5325ec49be040c50bb822bbc585e7dc7ba2b7f115fbdf87d5e39925c"
    end
    on_intel do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.1.0/threadgrep-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7e079d4c0b08807137ec6cb730b1d69a897091e03ebbda3688b112241e287d9b"
    end
  end

  def install
    bin.install "threadgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/threadgrep --version")
  end
end

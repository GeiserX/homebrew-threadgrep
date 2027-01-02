# typed: false
# frozen_string_literal: true

class Threadgrep < Formula
  desc "Find old AI coding-agent conversations by what was said in them"
  homepage "https://github.com/GeiserX/threadgrep"
  version "0.4.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.4.0/threadgrep-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "954cd052506e7447deab6669800a8bdf509dc03179e77317c294963e238b7d7d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.4.0/threadgrep-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ddbf8963336fcf7c1e1ab0898e6cf94b68c8c4e1c314c2e3f02bd422c89dbac9"
    end
    on_intel do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.4.0/threadgrep-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "df0e2dd7528006fa08fbadd07915db2319f78d2fe856b6511c7bcded78c95514"
    end
  end

  def install
    bin.install "threadgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/threadgrep --version")
  end
end

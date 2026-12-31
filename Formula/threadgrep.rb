# typed: false
# frozen_string_literal: true

class Threadgrep < Formula
  desc "Find old AI coding-agent conversations by what was said in them"
  homepage "https://github.com/GeiserX/threadgrep"
  version "0.3.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.3.0/threadgrep-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "cf193bcd4d8c5d84ade8517f29e835e14c42a73598d90029d12bf9b0e0399a2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.3.0/threadgrep-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9fb06a3d88001ef6ac14b113908fadface4cae27b0f20086c939f8aecf10efb7"
    end
    on_intel do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.3.0/threadgrep-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f2df016d7749424202f0044ac26f90694e3d469b09c7cf6dc0ef48717fc5d911"
    end
  end

  def install
    bin.install "threadgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/threadgrep --version")
  end
end

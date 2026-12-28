# typed: false
# frozen_string_literal: true

class Threadgrep < Formula
  desc "Find old AI coding-agent conversations by what was said in them"
  homepage "https://github.com/GeiserX/threadgrep"
  version "0.2.0"
  license "GPL-3.0-or-later"

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.2.0/threadgrep-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "b22cebc45ebfa7cb344ef19a32a69382188a0b2be9d65f7cdf752565ed22edb4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.2.0/threadgrep-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7d29b86b721fb56aefa31f4b5050366e1c3f064e344b805cbfb57ff0f9925325"
    end
    on_intel do
      url "https://github.com/GeiserX/threadgrep/releases/download/v0.2.0/threadgrep-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "713fa429a67c8ead2c9e95d8e13836b5bac3c67a4e96382b9c3ef27407590d9d"
    end
  end

  def install
    bin.install "threadgrep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/threadgrep --version")
  end
end

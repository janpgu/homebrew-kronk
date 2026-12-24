# Generated from janpgu/kronk's .github/kronk.rb.erb.
class Kronk < Formula
  desc "Job scheduler with history, retries, and natural language scheduling"
  homepage "https://github.com/janpgu/kronk"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/janpgu/kronk/releases/download/v0.4.0/kronk-0.4.0-darwin-arm64.tar.gz"
      sha256 "c9048d99e97f64a1671a8461b66352853a01504a936862ca84647dc1cbfa4e80"
    end
    on_intel do
      url "https://github.com/janpgu/kronk/releases/download/v0.4.0/kronk-0.4.0-darwin-amd64.tar.gz"
      sha256 "d2dcde219da1f57e2f67664f49d0029c79dd0370b52c8cc746cc343fcc2a6706"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/janpgu/kronk/releases/download/v0.4.0/kronk-0.4.0-linux-arm64.tar.gz"
      sha256 "1fb27b3e2916693a274f5f5afed3a6d1729999d77c73df53725cd511ab4c7c5e"
    end
    on_intel do
      url "https://github.com/janpgu/kronk/releases/download/v0.4.0/kronk-0.4.0-linux-amd64.tar.gz"
      sha256 "141353f7c75d04201d7f6a9937cd0b061822273f4c48fce5061a8c2986ffb815"
    end
  end

  def install
    bin.install "kronk"
  end

  def caveats
    <<~EOS
      After installing or upgrading from v0.3.0, register Kronk with cron once:
        kronk setup
    EOS
  end

  test do
    assert_equal "kronk #{version}", shell_output("#{bin}/kronk version").strip
  end
end

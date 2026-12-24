# Generated from janpgu/kronk's .github/kronk.rb.erb.
class Kronk < Formula
  desc "Job scheduler with history, retries, and natural language scheduling"
  homepage "https://github.com/janpgu/kronk"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/janpgu/kronk/releases/download/v0.4.1/kronk-0.4.1-darwin-arm64.tar.gz"
      sha256 "17688e278b1045f00ef243ab54a4a8d952fd98841f6fd6971f6a4ce85d8e0c78"
    end
    on_intel do
      url "https://github.com/janpgu/kronk/releases/download/v0.4.1/kronk-0.4.1-darwin-amd64.tar.gz"
      sha256 "baf148958e32ffe513a886e97bcc7f920d22eee600b86456b0dc259e34743424"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/janpgu/kronk/releases/download/v0.4.1/kronk-0.4.1-linux-arm64.tar.gz"
      sha256 "0d1497d010477c3ab90bf8dbabf4fb2d843720ee03b7990dea0d2f5dd84d5eef"
    end
    on_intel do
      url "https://github.com/janpgu/kronk/releases/download/v0.4.1/kronk-0.4.1-linux-amd64.tar.gz"
      sha256 "635fdf7946b06a67faab203c54c8618da822d00c52f3b20504baabe1193d0b99"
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

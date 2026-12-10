class A8e < Formula
  desc "100% offline, stateless local codebase architecture diagram visualizer"
  homepage "https://github.com/pedrohenrikle/a8e"
  version "1.0.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.0.0/a8e-macos-arm64", using: :nounzip
      sha256 "93a5f80df32730a34a7fb86c6c355404f88e1dbdfb8b3440ca600dbc3b49315f"
    end
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.0.0/a8e-macos-x64", using: :nounzip
      sha256 "4fea771aab0be95da9173f7dba7f252e3569382bc27e082d1734d5b73c215f0c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.0.0/a8e-linux-x64", using: :nounzip
      sha256 "fac58ef9415d409b6732da40fd88fa3b640ca8c217213fa568d35e7baf5a08f0"
    end
  end

  def install
    binary = if OS.mac?
      Hardware::CPU.arm? ? "a8e-macos-arm64" : "a8e-macos-x64"
    else
      "a8e-linux-x64"
    end
    bin.install binary => "a8e"
  end

  test do
    assert_match "a8e v#{version}", shell_output("#{bin}/a8e --version")
  end
end

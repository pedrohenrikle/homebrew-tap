class A8e < Formula
  desc "100% offline, stateless local codebase architecture diagram visualizer"
  homepage "https://github.com/pedrohenrikle/a8e"
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.1.1/a8e-macos-arm64", using: :nounzip
      sha256 "43e475cd94bf5b0f9b50e22f4105214371c169866b5b2ffb81ea0111ffee7552"
    end
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.1.1/a8e-macos-x64", using: :nounzip
      sha256 "d65401a900bdd3004cc1593674712429e7fa58349568ca3a95eeb5b0b1875a0b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.1.1/a8e-linux-x64", using: :nounzip
      sha256 "f94b5635057da6da4b567697e176d6cf942bdea332dbc1cec292761c8d97074e"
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

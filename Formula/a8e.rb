class A8e < Formula
  desc "100% offline, stateless local codebase architecture diagram visualizer"
  homepage "https://github.com/pedrohenrikle/a8e"
  version "1.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.3.0/a8e-macos-arm64", using: :nounzip
      sha256 "425f8fe2c1b5b86a21d33735383543ad8d480cf071ed8bcfbd6bb36bc6eb3ce7"
    end
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.3.0/a8e-macos-x64", using: :nounzip
      sha256 "ff3cc356334ea999ceb128d9f9ab7a617c10ac4ab8c2be800424555bee039f50"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.3.0/a8e-linux-x64", using: :nounzip
      sha256 "a529e23da41c5b4696fd4db53691f41a66e43abbb2055223a5bb6e431a830ef8"
    end
  end

  def install
    binary = Dir["a8e-*"].first
    bin.install binary => "a8e"
  end

  test do
    assert_match "a8e v#{version}", shell_output("#{bin}/a8e --version")
  end
end

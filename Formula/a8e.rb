class A8e < Formula
  desc "100% offline, stateless local codebase architecture diagram visualizer"
  homepage "https://github.com/pedrohenrikle/a8e"
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.2.0/a8e-macos-arm64", using: :nounzip
      sha256 "ad077d971354cdceb6dfeaab591a5e99f2fff9ed634296f6bc34fbdcf07966d3"
    end
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.2.0/a8e-macos-x64", using: :nounzip
      sha256 "753142991e93049b55d5965f2fec8189966be2b4b2439993f520277fbaa58071"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.2.0/a8e-linux-x64", using: :nounzip
      sha256 "634e4e6f33982b2f373ae610e4d70e29c45907d2af4dadfb354335a7e35d2435"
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

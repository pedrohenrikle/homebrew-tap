class A8e < Formula
  desc "100% offline, stateless local codebase architecture diagram visualizer"
  homepage "https://github.com/pedrohenrikle/a8e"
  version "1.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.3.1/a8e-macos-arm64", using: :nounzip
      sha256 "bf31bfacd032b439716b1cf806aa0a25a41111f725a4cb92c4f6f83b6d93c746"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.3.1/a8e-linux-x64", using: :nounzip
      sha256 "d9fca9d7892a817bb2dae3d95c9c40affdfcd7c64eee90661ed57915d6026ae0"
    end
  end

  def install
    binary = OS.mac? ? "a8e-macos-arm64" : "a8e-linux-x64"
    bin.install binary => "a8e"
  end

  test do
    assert_match "a8e v#{version}", shell_output("#{bin}/a8e --version")
  end
end

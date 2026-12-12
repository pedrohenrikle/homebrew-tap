class A8e < Formula
  desc "100% offline, stateless local codebase architecture diagram visualizer"
  homepage "https://github.com/pedrohenrikle/a8e"
  version "1.3.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.3.2/a8e-macos-arm64", using: :nounzip
      sha256 "efaf740078d24e4debaae6f2c1e17204f10f1325fed602a92d1df056c34b0707"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.3.2/a8e-linux-x64", using: :nounzip
      sha256 "0a19eb6bcdcbee3e9ef90819553ed420defface02f56a864ad56c94d446f1499"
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

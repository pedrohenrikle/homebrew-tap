class A8e < Formula
  desc "100% offline, stateless local codebase architecture diagram visualizer"
  homepage "https://github.com/pedrohenrikle/a8e"
  version "1.0.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.0.1/a8e-macos-arm64", using: :nounzip
      sha256 "226b6073b5c747c14f23624f956d98d9bb4d99184e5106268725c9dd00a06dce"
    end
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.0.1/a8e-macos-x64", using: :nounzip
      sha256 "f5a9c41c348ce45ac88c515bb476e21aee4e87193ccd8b7692d66f10912fd689"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/pedrohenrikle/a8e/releases/download/v1.0.1/a8e-linux-x64", using: :nounzip
      sha256 "3cfafcdb3c9ea706f8c80ecb7b8272490bb28e7bd1e8ace572144009a0bf4af1"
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

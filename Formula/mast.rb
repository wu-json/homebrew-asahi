class Mast < Formula
  desc "Terminal UI that shows every coding agent running on your machine"
  homepage "https://github.com/wu-json/mast"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wu-json/mast/releases/download/v0.2.2/mast_0.2.2_darwin_arm64.tar.gz"
      sha256 "1af8dbf97e395e6410a791a38796ffbbf171c2c5d8efaf584f532cd08709b42a"
    end
    on_intel do
      url "https://github.com/wu-json/mast/releases/download/v0.2.2/mast_0.2.2_darwin_amd64.tar.gz"
      sha256 "dce99da615074f46b7f1b04855211b5042adb6df7b664b7cfb04906a5c02457f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wu-json/mast/releases/download/v0.2.2/mast_0.2.2_linux_arm64.tar.gz"
      sha256 "8f7b0b804ee39dfb0a8ff288d53fad084d275670f3658b32fff0d2f2ef698ee6"
    end
    on_intel do
      url "https://github.com/wu-json/mast/releases/download/v0.2.2/mast_0.2.2_linux_amd64.tar.gz"
      sha256 "a282dd46b0e0df10f7344f1d8bd042fc7468fccfa80f80fb08d1b313d27aeb4d"
    end
  end

  def install
    bin.install "mast"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mast --version")
  end
end

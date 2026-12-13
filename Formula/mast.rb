class Mast < Formula
  desc "Terminal UI that shows every coding agent running on your machine"
  homepage "https://github.com/wu-json/mast"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/wu-json/mast/releases/download/v0.3.0/mast_0.3.0_darwin_arm64.tar.gz"
      sha256 "0cbe50a8ef82b4b72b7aea97541a9e23f42e2271f1c512ede4ad756f35c9c1ff"
    end
    on_intel do
      url "https://github.com/wu-json/mast/releases/download/v0.3.0/mast_0.3.0_darwin_amd64.tar.gz"
      sha256 "f1f1c5c4b99d875f4d482bb86ab64527fb87430f404180c25b51c5b5ad143678"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/wu-json/mast/releases/download/v0.3.0/mast_0.3.0_linux_arm64.tar.gz"
      sha256 "fc6cf84d873cbb14ec4a7396c85d873e93464a8ed28d945ef5ab772ea703f6ce"
    end
    on_intel do
      url "https://github.com/wu-json/mast/releases/download/v0.3.0/mast_0.3.0_linux_amd64.tar.gz"
      sha256 "a286fc72a17b42e437ffcf09a868908cb558d0d170ea05570037292f12fa36ee"
    end
  end

  def install
    bin.install "mast"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mast --version")
  end
end

class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.33"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.33/clank_darwin_arm64.tar.gz"
      sha256 "531fa46c294d438a2ea874cfb791b6a3604f73865be0a7a91243b59b1b905b0d"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.33/clank_darwin_amd64.tar.gz"
      sha256 "cf419d2238bb21b34d8d2b12948fc40e31591685b999ae053c751e4aa6539c57"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.33/clank_linux_arm64.tar.gz"
      sha256 "d651d78119cb728550d984c7b09b7c3525ce09893e0af81bbf639942bbffc7d9"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.33/clank_linux_amd64.tar.gz"
      sha256 "643ac934255ef5dff7b0c98d7d682fc24c9b3eb3afdf07034be42f8cda725f91"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

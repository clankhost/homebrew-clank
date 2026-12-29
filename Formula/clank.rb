class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.35"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.35/clank_darwin_arm64.tar.gz"
      sha256 "23c05471f5df5b940d297ff4f84bf9f6d51dc3612c53cd8cb5145bb05de789bd"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.35/clank_darwin_amd64.tar.gz"
      sha256 "74415407c3d71374b9e63cf2de86bd86b3f00ff8ec36f900411702e776fbf6bf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.35/clank_linux_arm64.tar.gz"
      sha256 "4cffd3bef55bce05ec0cadf8bab46de9b0f5ad6cf98503af9503c24c6d204080"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.35/clank_linux_amd64.tar.gz"
      sha256 "9a27fcf27dd28270885dff63dd6be6385ad3e1f0516cbea4818672be088659d3"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

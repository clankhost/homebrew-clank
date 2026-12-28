class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.28"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.28/clank_darwin_arm64.tar.gz"
      sha256 "8c0da5a9d065fb135a05dfd1b5e7374fc3da3706fc74a1f8bfb6593fe0e74511"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.28/clank_darwin_amd64.tar.gz"
      sha256 "12ea962506e1c65688a6206d337165cad2da01510bd849360ea1cd4c5523eda5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.28/clank_linux_arm64.tar.gz"
      sha256 "dd40c140b4f8b0f55ddc5cec1e2dced6101a5c12d9924823302549d210b8a9d1"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.28/clank_linux_amd64.tar.gz"
      sha256 "7b9cb6c624d587bda80cd9902447148a4459838fff9fc3e32421a1600e55fdbd"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

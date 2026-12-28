class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.29"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.29/clank_darwin_arm64.tar.gz"
      sha256 "d282692b9492f2bfc5835c932ca84f4e7cf98572421f2f7f5e53be7625d8997d"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.29/clank_darwin_amd64.tar.gz"
      sha256 "14158e0c47ede5ebc139fe3b0cac2f104025c150f38d0e1477e2f6280ec664f2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.29/clank_linux_arm64.tar.gz"
      sha256 "6c44543532739e0c089f9471e38a568c182841bc5b88e7ada35e55d2bf8c66e6"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.29/clank_linux_amd64.tar.gz"
      sha256 "fd6f59091fc601d472c029b90b068f21a2551274cba6e3c10f24d8c417fa8cb8"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

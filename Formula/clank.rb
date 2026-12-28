class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.27"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.27/clank_darwin_arm64.tar.gz"
      sha256 "fd9fd6359a34dded8cc9051a43fbcdf33398a42ba1e19f79c80cf467a2ed1288"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.27/clank_darwin_amd64.tar.gz"
      sha256 "727ba38ab0fa3f7d0244b6a987a45bdef5a198da8533a677162c35ca845119b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.27/clank_linux_arm64.tar.gz"
      sha256 "a2baa3f5b9af6f9576865f2992005f1784bee7e2ab3039099ab4693c2dae1754"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.27/clank_linux_amd64.tar.gz"
      sha256 "3c8ba2481bcdbd7333f78258e66c10fc71ce92d7f5bacde0553ff40ebe8c4fe1"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

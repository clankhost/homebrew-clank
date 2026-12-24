class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.24"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.24/clank_darwin_arm64.tar.gz"
      sha256 "b7e4406fa5f1183cf0f0a2b18b4d3289ac53955d1b4558b0a1b961f839a4dd51"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.24/clank_darwin_amd64.tar.gz"
      sha256 "caffd1cb6cb77120becce5063758d9c1e6b1c238f3aa049c3d03799d0e77ee8b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.24/clank_linux_arm64.tar.gz"
      sha256 "8ba19a36677a0dea50de50c6b53a89bed669b125cee36c5c6e38c832ed8230af"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.24/clank_linux_amd64.tar.gz"
      sha256 "5840f05badf500ca530b1504b59987d12aac07e2954790c8460b8ba78ffa4a8f"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

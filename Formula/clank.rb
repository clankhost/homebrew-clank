class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.32"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.32/clank_darwin_arm64.tar.gz"
      sha256 "6b1c2ed2d7f6c553d1694cd588a3680a671a3c93b16863a8c91cc74bdb9a9349"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.32/clank_darwin_amd64.tar.gz"
      sha256 "0c12579fb05b9c84c2b4aecfca35b999325d22e1269f381d45d1a93c54600f50"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.32/clank_linux_arm64.tar.gz"
      sha256 "149c47e64a01d6445254aa130397d5e5537fbfd95aa2d73d5f34a434831ead3a"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.32/clank_linux_amd64.tar.gz"
      sha256 "51ae0ea89f6d6beefc0a33fe03b4f40fad3b208cacf9377befeb20188b0f9d36"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

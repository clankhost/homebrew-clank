class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.37"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.37/clank_darwin_arm64.tar.gz"
      sha256 "bad2b910e08cb09fd702084303000430a0bfa0dc013e0b39e16ce37ca1e497c6"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.37/clank_darwin_amd64.tar.gz"
      sha256 "772379ce1f7ccabfb8335caa98424cfc52e4bc53fd5ae096e4f4d2c3655c7207"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.37/clank_linux_arm64.tar.gz"
      sha256 "11a2bae075e74f69a89e377ac0623b81aa3d46cf8a81fff11d192528382d168f"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.37/clank_linux_amd64.tar.gz"
      sha256 "be0dc6e76eff610e7bc0ef2a0a40db7f8a755d59b9a7784970afe24da2726f70"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

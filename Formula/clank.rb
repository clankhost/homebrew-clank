class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.25"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.25/clank_darwin_arm64.tar.gz"
      sha256 "931f3c63095d9f283fc678f282ce35622395cb31d47939736910af622ae9defd"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.25/clank_darwin_amd64.tar.gz"
      sha256 "fd579cc830da42d319e292177c8a55d236b836c03c96d3e5325a1285ba2398f0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.25/clank_linux_arm64.tar.gz"
      sha256 "f3963853355187e1d6e4af234c8c77e410ba155882235955feeb2c88ce10ddb4"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.25/clank_linux_amd64.tar.gz"
      sha256 "84717442c84f1d2f464b9462a6b031b4579fe4c0ccafdd40302e085f2a0c9127"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

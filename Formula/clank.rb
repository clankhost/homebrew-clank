class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.36"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.36/clank_darwin_arm64.tar.gz"
      sha256 "66d251f804c5992e3b949aa76da61ab050813b389e1d8a965ecf030820c14dc2"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.36/clank_darwin_amd64.tar.gz"
      sha256 "e76681848e1b392f4d3fb11bb426dd989cc3259218f91ae50c6331c18e651907"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.36/clank_linux_arm64.tar.gz"
      sha256 "59b5399dac52d4eda71bd4663cdecc87c28eaf663dda7c0386d1735feeb27133"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.36/clank_linux_amd64.tar.gz"
      sha256 "71e45626e70c22629e64e69fca3d7707389c72629d69fd674152751478310a4c"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

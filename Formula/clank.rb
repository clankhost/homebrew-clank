class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.31"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.31/clank_darwin_arm64.tar.gz"
      sha256 "2ac13c2a3be47d8744d2a25575e9f9f45ac2d2c4230c2cd9caa8246bb4c66ca1"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.31/clank_darwin_amd64.tar.gz"
      sha256 "e6067cf00890bdeebc57b384d5fb790cbaf2aeb7888528431d0d913a90e641bb"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.31/clank_linux_arm64.tar.gz"
      sha256 "56e84de2d482f4369d0ff057eedde57679b2748919e5c11dbd8b4ea6cea2d57e"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.31/clank_linux_amd64.tar.gz"
      sha256 "b3367d60317a7bfeeb4229475f0b3cc562807525b56556dfb1efa6614388a421"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

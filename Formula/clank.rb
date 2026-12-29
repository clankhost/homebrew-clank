class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.30"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.30/clank_darwin_arm64.tar.gz"
      sha256 "21f4763c0ca356ec87dca3ba28eef49bb9081b95cdb4b9fc2ce8db0e770f56b9"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.30/clank_darwin_amd64.tar.gz"
      sha256 "5bd4c56bb5797845089a689bac09c7a5fb75dc7739ed75e97ced4c23a5b46259"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.30/clank_linux_arm64.tar.gz"
      sha256 "cfe1f1ddc221924b2a2456a667e640d4a6b6352cfc4c8264ed81c5d6291ab975"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.30/clank_linux_amd64.tar.gz"
      sha256 "e3b329c8c3189de64e43bfe5741000051738101119f60eba2e7a9f144f27b862"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

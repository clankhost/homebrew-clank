class Clank < Formula
  desc "CLI for Clank self-hosted PaaS"
  homepage "https://clank.host"
  version "0.3.26"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.26/clank_darwin_arm64.tar.gz"
      sha256 "9999aa3bd6f33fb99b890b0eaef5dc5e6d11b2b4dd80576eb929f8975bf473a8"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.26/clank_darwin_amd64.tar.gz"
      sha256 "5dfa923a03fc84b8103ea91e2180d650be2f55219ae87191cfa75cc401fafea4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.26/clank_linux_arm64.tar.gz"
      sha256 "4d0d58e86f668b9fe6222d7cb7e552421919fac6aa765c0cc9f84eb33efebf40"
    else
      url "https://github.com/clankhost/clank-cli/releases/download/v0.3.26/clank_linux_amd64.tar.gz"
      sha256 "5f935e814d483f88e4833b4e9ad269f2028401486763392e6e9148bd258509f2"
    end
  end

  def install
    bin.install "clank"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clank version")
  end
end

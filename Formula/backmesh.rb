class Backmesh < Formula
  desc "CI runners for GitHub Actions in your own cloud"
  homepage "https://github.com/backmesh/backmesh-releases"
  version "0.7.3"
  license "Apache-2.0"

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/backmesh/backmesh-releases/releases/download/v0.7.3/backmesh-darwin-arm64.tar.gz"
    sha256 "d0328b3ce1d86ec175df9489159417e6941f364f63c125f7d34fbe5c543d32ec"
  elsif OS.mac?
    url "https://github.com/backmesh/backmesh-releases/releases/download/v0.7.3/backmesh-darwin-x64.tar.gz"
    sha256 "3f4e98be58db0c01ccd59c05b1343456690ae648e5e2568c2ec006d673251436"
  elsif Hardware::CPU.arm?
    url "https://github.com/backmesh/backmesh-releases/releases/download/v0.7.3/backmesh-linux-arm64.tar.gz"
    sha256 "09353ea8149a5cc4cc498155a6be3cb829e506912bb5bb8ce52cf0428b32869a"
  else
    url "https://github.com/backmesh/backmesh-releases/releases/download/v0.7.3/backmesh-linux-x64.tar.gz"
    sha256 "6bedccacf85cdb2a4542a4ab7333161af73201b18149a70a19c2b1fc61d7e9e9"
  end

  def install
    bin.install "backmesh"
    prefix.install "LICENSE", "NOTICE"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/backmesh --version")
  end
end

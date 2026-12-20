class Klean < Formula
  desc "Safe, efficient CLI for cleaning development environments"
  homepage "https://github.com/danil0ws/klean"
  # Asset names contain the target triple, so set the version explicitly.
  version "1.8.6"
  license "MIT OR Apache-2.0"

  if Hardware::CPU.arm?
    url "https://github.com/danil0ws/klean/releases/download/v1.8.6/klean-v1.8.6-aarch64-apple-darwin.tar.gz"
    sha256 "34476fd40b02b3de0f5c38a62ea8774cf24345901bcd35b83566417bc22a528d"
  else
    url "https://github.com/danil0ws/klean/releases/download/v1.8.6/klean-v1.8.6-x86_64-apple-darwin.tar.gz"
    sha256 "5903a3253cd723ab89c0ecf5b46adb01430f9eb1bb12b85a6871125c8308cb53"
  end

  depends_on :macos

  def install
    bin.install "klean"
  end

  test do
    assert_match "klean", shell_output("#{bin}/klean --version")
  end
end

class Klean < Formula
  desc "Safe, efficient CLI for cleaning development environments"
  homepage "https://github.com/danil0ws/klean"
  # Asset names contain the target triple, so set the version explicitly.
  version "1.8.7"
  license "MIT OR Apache-2.0"

  if Hardware::CPU.arm?
    url "https://github.com/danil0ws/klean/releases/download/v1.8.7/klean-v1.8.7-aarch64-apple-darwin.tar.gz"
    sha256 "b016a45074104b8cf0853bbab492860c0c5674c6b1512f21066595850252416d"
  else
    url "https://github.com/danil0ws/klean/releases/download/v1.8.7/klean-v1.8.7-x86_64-apple-darwin.tar.gz"
    sha256 "1ad17f9f0b5940252cbef8c24979bd9b60dbadce649b671f8393b936ade62bba"
  end

  depends_on :macos

  def install
    bin.install "klean"
  end

  test do
    assert_match "klean", shell_output("#{bin}/klean --version")
  end
end

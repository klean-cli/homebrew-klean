class Klean < Formula
  desc "Safe, efficient CLI for cleaning development environments"
  homepage "https://github.com/danil0ws/klean"
  # Asset names contain the target triple, so set the version explicitly.
  version "1.8.9"
  license "MIT OR Apache-2.0"

  if Hardware::CPU.arm?
    url "https://github.com/danil0ws/klean/releases/download/v1.8.9/klean-v1.8.9-aarch64-apple-darwin.tar.gz"
    sha256 "5804fdaaed80acdabd5c08ba5012547a1d9ee62ff119f53441524c7f4423d4ca"
  else
    url "https://github.com/danil0ws/klean/releases/download/v1.8.9/klean-v1.8.9-x86_64-apple-darwin.tar.gz"
    sha256 "e471a399c6f27b357118f9b25299ce22e3f31ef8170c45ffabdd5b9ea55c8362"
  end

  depends_on :macos

  def install
    bin.install "klean"
  end

  test do
    assert_match "klean", shell_output("#{bin}/klean --version")
  end
end

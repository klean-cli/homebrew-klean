class Klean < Formula
  desc "Safe, efficient CLI for cleaning development environments"
  homepage "https://github.com/danil0ws/klean"
  # Asset names contain the target triple, so set the version explicitly.
  version "1.8.8"
  license "MIT OR Apache-2.0"

  if Hardware::CPU.arm?
    url "https://github.com/danil0ws/klean/releases/download/v1.8.8/klean-v1.8.8-aarch64-apple-darwin.tar.gz"
    sha256 "fcb36401a09725040e2e569352e44bc1a0630cb34d93e94786de9e9a78c3f0eb"
  else
    url "https://github.com/danil0ws/klean/releases/download/v1.8.8/klean-v1.8.8-x86_64-apple-darwin.tar.gz"
    sha256 "b13a03264305e9416261a35a744f1f848ad844329f9419febb92d0643e7be615"
  end

  depends_on :macos

  def install
    bin.install "klean"
  end

  test do
    assert_match "klean", shell_output("#{bin}/klean --version")
  end
end

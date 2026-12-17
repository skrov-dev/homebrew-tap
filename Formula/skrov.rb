class Skrov < Formula
  desc "Build and run AI factories from the command line"
  homepage "https://skrov.dev"
  url "https://github.com/skrov-dev/homebrew-tap/releases/download/v0.6.0-preview.2/skrov-mac-e8a0b2a.zip"
  version "0.6.0-preview.2"
  sha256 "5b6b3dddcccd507dc896e4ee77dc7c1e0c6445a29edcb28026d17b4fc09bf8e0"

  depends_on :macos

  def install
    bin.install "skrov"
  end

  test do
    assert_match "skrov v", shell_output("#{bin}/skrov --version")
    assert_match "--no-browser", shell_output("#{bin}/skrov login --help 2>&1")
  end
end

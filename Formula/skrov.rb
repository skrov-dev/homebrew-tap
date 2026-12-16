class Skrov < Formula
  desc "Build and run AI factories from the command line"
  homepage "https://skrov.dev"
  url "https://github.com/skrov-dev/homebrew-tap/releases/download/v0.6.0-preview.1/skrov-mac-2fbfcfd.zip"
  version "0.6.0-preview.1"
  sha256 "93e32f7c262bf388c1426b9108a9b4350e3929fa6a22d44bad421203dccccc83"

  depends_on :macos

  def install
    bin.install "skrov"
  end

  test do
    assert_match "skrov v", shell_output("#{bin}/skrov --version")
  end
end

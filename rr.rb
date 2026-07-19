class Rr < Formula
  desc "A simple CLI QR code generator"
  homepage "https://github.com/mui-z/rr"
  version "1.0.1"
  license "MIT"

  url "https://github.com/mui-z/rr/releases/download/v#{version}/rr.artifactbundle.zip"
  sha256 "9a5854ca2f436037c4db89d579c9f4a47b2dbb38190690eef1d160ed02a92d57"

  def install
    if Hardware::CPU.arm?
      bin.install "rr.artifactbundle/rr-macos-arm64/bin/rr"
    else
      bin.install "rr.artifactbundle/rr-macos-x86_64/bin/rr"
    end
  end

  test do
    system "#{bin}/rr", "--help"
  end
end

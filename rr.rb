class Rr < Formula
  desc "A simple CLI QR code generator"
  homepage "https://github.com/mui-z/rr"
  version "1.0.0"
  license "MIT"

  url "https://github.com/mui-z/rr/releases/download/v#{version}/rr.artifactbundle.zip"
  sha256 "f58effc32216359c747c6896d7286f8fbd39267e22fe23dc2c6555355464306b"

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

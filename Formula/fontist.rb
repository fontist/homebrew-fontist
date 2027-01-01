class Fontist < Formula
  desc "Install openly-licensed fonts on Windows, Linux and Mac"
  homepage "https://www.fontist.org/"
  url "https://github.com/fontist/fontist/archive/refs/tags/v3.0.68.tar.gz"
  sha256 "9e3ff6a0d21017c73a5555dc44bec4bd5358aa8596104272276a4e3d0ebcaa43"
  license "BSD-2-Clause"

  # The standalone executables need git 2.43+ to fetch formulas.
  depends_on "git"

  on_macos do
    on_arm do
      resource "fontist-bin" do
        url "https://github.com/fontist/fontist/releases/download/v3.0.68/fontist-3.0.68-macos-arm64"
        sha256 "1a3a2ec33eeb22cefbcbf7ca3d37f55cf8934eb53afd824089b2c3e4d8f42d39"
      end
    end

    on_intel do
      resource "fontist-bin" do
        url "https://github.com/fontist/fontist/releases/download/v3.0.68/fontist-3.0.68-macos-x86_64"
        sha256 "4920b389504776e9475104a343b338e4fbc7c6cfa0f6d0db4ebbae8921dfadb2"
      end
    end
  end

  on_linux do
    on_arm do
      resource "fontist-bin" do
        url "https://github.com/fontist/fontist/releases/download/v3.0.68/fontist-3.0.68-linux-arm64"
        sha256 "f0453f223969f256df3b2be13c7f41b5638cddb0fa42afad2011e4a0442d5474"
      end
    end

    on_intel do
      resource "fontist-bin" do
        url "https://github.com/fontist/fontist/releases/download/v3.0.68/fontist-3.0.68-linux-x86_64"
        sha256 "74c10f31b20319ec6d08c72602922534e00460adffac726b31310cdf803005fe"
      end
    end
  end

  def install
    platform = if OS.mac?
      Hardware::CPU.arm? ? "macos-arm64" : "macos-x86_64"
    elsif OS.linux?
      Hardware::CPU.arm? ? "linux-arm64" : "linux-x86_64"
    end

    resource("fontist-bin").stage do
      bin.install "fontist-#{version}-#{platform}" => "fontist"
    end
    chmod 0755, bin/"fontist"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fontist version")
  end
end

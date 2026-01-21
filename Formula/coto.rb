class Coto < Formula
  desc "A powerful CLI tool to recursively combine file contents from directories"
  homepage "https://github.com/bhangun/coto"
  url "https://github.com/bhangun/coto/releases/download/v0.1.0/coto-v0.1.0.tar.gz"
  sha256 "cedb2f8254f9fb20a069526d8657140bccedf899c63271901a7a22f1c1a31a23"
  license "MIT"

  def install
    if OS.mac?
      if Hardware::CPU.intel?
        bin.install "coto-darwin-amd64" => "coto"
      elsif Hardware::CPU.arm?
        bin.install "coto-darwin-arm64" => "coto"
      end
    elsif OS.linux?
      if Hardware::CPU.intel?
        bin.install "coto-linux-amd64" => "coto"
      elsif Hardware::CPU.arm?
        bin.install "coto-linux-arm64" => "coto"
      end
    end
  end

  test do
    system "#{bin}/coto", "--version"
  end
end

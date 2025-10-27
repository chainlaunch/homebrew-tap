class Chainlaunch < Formula
  desc "ChainLaunch - Blockchain deployment and management tool"
  homepage "https://github.com/LF-Decentralized-Trust-labs/chaindeploy"
  version "0.0.3-beta14"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/LF-Decentralized-Trust-labs/chaindeploy/releases/download/v0.0.3-beta14/chainlaunch-darwin-arm64.zip"
      sha256 "72db9871d72bedf162029a933e4ea5a355394adc57e5b5a600b5cd15d9dc52cd"
    else
      url "https://github.com/LF-Decentralized-Trust-labs/chaindeploy/releases/download/v0.0.3-beta14/chainlaunch-darwin-amd64.zip"
      sha256 "878dc724f95c9c29dbd29af939107e46d2b30933c1ae704576a8a05396cc2a15"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/LF-Decentralized-Trust-labs/chaindeploy/releases/download/v0.0.3-beta14/chainlaunch-linux-amd64.zip"
      sha256 "b0ee941bc2d812835a5b0225474f6385a916572fb848bc74d27374f2e0f62316"
    end
  end

  def install
    if OS.mac?
      if Hardware::CPU.arm?
        bin.install "chainlaunch-darwin-arm64" => "chainlaunch"
      else
        bin.install "chainlaunch-darwin-amd64" => "chainlaunch"
      end
    elsif OS.linux?
      if Hardware::CPU.intel?
        bin.install "chainlaunch-linux-amd64" => "chainlaunch"
      end
    end
  end

  test do
    system "#{bin}/chainlaunch", "--version"
  end
end

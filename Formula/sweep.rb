class Sweep < Formula
  desc "Artifact cleanup for project trees - scan, review, and reclaim disk space"
  homepage "https://sweep.kitsunekode.in"
  version "0.5.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/KitsuneKode/sweep/releases/download/v#{version}/sweep-darwin-arm64.gz"
      sha256 "ef95de26cea1a228e84d04ad0011f39125d2a0d2e9495c594f28042946875f56"
    end
    on_intel do
      url "https://github.com/KitsuneKode/sweep/releases/download/v#{version}/sweep-darwin-x64.gz"
      sha256 "67fe5549ab3eaf9e9e2be119283ae2a8f8d9a85b91b72f7e52f7af41ee1afe40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/KitsuneKode/sweep/releases/download/v#{version}/sweep-linux-arm64.gz"
      sha256 "aef8dfaa485cc55c8f87b13fa1c0c32bea4ed71453bec0ac061fafaad5b07b2c"
    end
    on_intel do
      url "https://github.com/KitsuneKode/sweep/releases/download/v#{version}/sweep-linux-x64.gz"
      sha256 "874b44e4a96066e49f5b0b0dab6027f109a4a9aa092b6a04cb00a768a916b15c"
    end
  end

  def install
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    os = OS.mac? ? "darwin" : "linux"
    bin.install "sweep-#{os}-#{arch}" => "sweep"
    chmod 0755, bin/"sweep"
    generate_completions_from_executable(bin/"sweep", "completions")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sweep --version")
  end
end

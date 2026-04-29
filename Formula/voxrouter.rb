class Voxrouter < Formula
  desc "Official CLI for the VoxRouter TTS API"
  homepage "https://voxrouter.ai"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voxrouter/cli/releases/download/v#{version}/voxrouter-darwin-arm64"
      sha256 "adeb6b77563e2996129e497818edb5116d81d119982cd1d2c2bb4daca4f771a9"
    end
    on_intel do
      url "https://github.com/voxrouter/cli/releases/download/v#{version}/voxrouter-darwin-x64"
      sha256 "ba08139ef0726d195418c42e04c1404611450b184a7ebedd899b1901628787bb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voxrouter/cli/releases/download/v#{version}/voxrouter-linux-arm64"
      sha256 "172f9fb654d8550079fdb6dbaf1b31663587e72251db046aeb0a89f7dabad8e4"
    end
    on_intel do
      url "https://github.com/voxrouter/cli/releases/download/v#{version}/voxrouter-linux-x64"
      sha256 "4ebd176ed519dc8121142ca617c5acfc4c7943cccf54dff6c19000434afbc33a"
    end
  end

  def install
    # The downloaded file is named e.g. "voxrouter-darwin-arm64"; rename to
    # "voxrouter" so it's invoked as `voxrouter` on PATH.
    binary_name = Dir["voxrouter-*"].first
    odie "Could not find voxrouter binary in download" if binary_name.nil?
    bin.install binary_name => "voxrouter"
    chmod 0755, bin/"voxrouter"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/voxrouter --version")
  end
end

class Voxrouter < Formula
  desc "Official CLI for the VoxRouter TTS API"
  homepage "https://voxrouter.ai"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/voxrouter/cli/releases/download/v#{version}/voxrouter-darwin-arm64"
      sha256 "e3ef28f6824ffc3ffc918a379c897f2bb577a1578a6f905e2fede8d1c3eab6fe"
    end
    on_intel do
      url "https://github.com/voxrouter/cli/releases/download/v#{version}/voxrouter-darwin-x64"
      sha256 "af7c9dfaf253266b97bf42078419f6cbee3a58f34c3bd504322da60607e08f58"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/voxrouter/cli/releases/download/v#{version}/voxrouter-linux-arm64"
      sha256 "7c475dd5c3393ca1567ebf3d8bea3ff5ac02500c32e26071e1024abe484ae9b1"
    end
    on_intel do
      url "https://github.com/voxrouter/cli/releases/download/v#{version}/voxrouter-linux-x64"
      sha256 "6b1ad35af361a52ba63c0613d2773ff62565f9f090c7e38a610e8d60a4155137"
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

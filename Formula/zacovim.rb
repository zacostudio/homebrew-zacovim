class Zacovim < Formula
  desc "Neovim-compatible terminal text editor (command: zvim)"
  homepage "https://github.com/zacostudio/zacovim"
  version "0.1.10"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/zacostudio/zacovim/releases/download/v#{version}/zvim-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "bcf1edde8214fae980e9f541fce935b7c154ec108a414758cb44675bdfdd518b"

  def install
    bin.install "zvim"
  end

  test do
    assert_match "zvim #{version}", shell_output("#{bin}/zvim --version")
  end
end

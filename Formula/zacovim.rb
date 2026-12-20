class Zacovim < Formula
  desc "Neovim-compatible terminal text editor (command: zvim)"
  homepage "https://github.com/zacostudio/homebrew-zacovim"
  version "0.1.7"

  depends_on arch: :arm64
  depends_on :macos

  url "https://github.com/zacostudio/homebrew-zacovim/releases/download/v#{version}/zvim-v#{version}-aarch64-apple-darwin.tar.gz"
  sha256 "f39e40235dbdb91e47560b54ca026fd82987836a67a9ee90bf24ebdae20cdf20"

  def install
    bin.install "zvim"
  end

  test do
    assert_match "zvim #{version}", shell_output("#{bin}/zvim --version")
  end
end

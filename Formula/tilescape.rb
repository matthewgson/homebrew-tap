class Tilescape < Formula
  desc "Fast, animated tiling window manager that reads AeroSpace configs"
  homepage "https://github.com/matthewgson/tilescape"
  url "https://github.com/matthewgson/tilescape/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "3bdd12f738e2e1e856017facb63773989d71f6cc6b8f92ffc80fedad34746622"
  license "MIT"
  head "https://github.com/matthewgson/tilescape.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/tilescape-0.1.5"
    sha256 arm64_tahoe: "00775c54a280d608177382b2f6fbaa4598c2ff2121457253fa9ce59cce6d7ccf"
  end

  depends_on "rust" => :build
  depends_on macos: :sequoia

  def install
    # Builds target/Tilescape.app: release binary, Info.plist, ad-hoc signature.
    system "scripts/bundle.sh"
    prefix.install "target/Tilescape.app"
    bin.install_symlink prefix/"Tilescape.app/Contents/MacOS/tilescape"
    pkgshare.install "config/tilescape.toml"
  end

  def caveats
    <<~EOS
      Start Tilescape now and at every login:
        brew services start tilescape

      macOS asks for Accessibility (required) and Screen Recording (smooth
      animations). Quit AeroSpace first if you use it: Tilescape reads its config.
    EOS
  end

  service do
    run [opt_prefix/"Tilescape.app/Contents/MacOS/tilescape", "daemon", "--answer-aerospace"]
    keep_alive crashed: true
    process_type :interactive
    log_path var/"log/tilescape.log"
    error_log_path var/"log/tilescape.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/tilescape --version")
    system bin/"tilescape", "check-config", pkgshare/"tilescape.toml"
  end
end

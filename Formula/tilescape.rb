class Tilescape < Formula
  desc "Fast, animated tiling window manager that reads AeroSpace configs"
  homepage "https://github.com/matthewgson/tilescape"
  url "https://github.com/matthewgson/tilescape/archive/refs/tags/v0.1.7.tar.gz"
  sha256 "1695c55669acf19d949cb445dab10a41e5fb9cfdf759b941bcff035a135ec09b"
  license "MIT"
  head "https://github.com/matthewgson/tilescape.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/tilescape-0.1.7"
    sha256 arm64_tahoe: "742d001d4a7a3f9c6f1b13b1c3bd22a0b8eb632f9f9c48c0b8f09bf86e237b0f"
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

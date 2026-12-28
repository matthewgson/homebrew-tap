class Tilescape < Formula
  desc "Fast, animated tiling window manager that reads AeroSpace configs"
  homepage "https://github.com/matthewgson/tilescape"
  url "https://github.com/matthewgson/tilescape/archive/refs/tags/v0.1.8.tar.gz"
  sha256 "6996d7a970f8194a909d9107528f5fc5398444993aff13433119d9a56a0f80bb"
  license "MIT"
  head "https://github.com/matthewgson/tilescape.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/tilescape-0.1.8"
    sha256 arm64_tahoe: "58bdf7ab8154fbc75c9f8238a298fb2789d5d30eb29cdbeb0ebb7ac21f424cf0"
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

class Tilescape < Formula
  desc "Fast, animated tiling window manager that reads AeroSpace configs"
  homepage "https://github.com/matthewgson/tilescape"
  url "https://github.com/matthewgson/tilescape/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "1bf2f5ecf808785f939bb93fff0aa2529a505606765800abe5c4451c9eebb613"
  license "MIT"
  head "https://github.com/matthewgson/tilescape.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/tilescape-0.1.2"
    sha256 arm64_tahoe: "548352046501cfa83598639427f1b942a37434e7417a4695b9392700879b85d3"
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

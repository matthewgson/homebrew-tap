class Rebar < Formula
  desc "Fast, native status bar with Wi-Fi, Bluetooth and sound menus"
  homepage "https://github.com/matthewgson/rebar"
  url "https://github.com/matthewgson/rebar/archive/refs/tags/v0.1.7.tar.gz"
  sha256 "da63cab68f1fc89fdcd04e9848bf0335ca8ad5cbdc23f82e3acdbcb1ae20bafd"
  license "MIT"
  head "https://github.com/matthewgson/rebar.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/rebar-0.1.7"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "46e6ed503fa179cb23189304af219d3985a03d004e28bca8e2773793375fae08"
  end

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    # Builds target/Rebar.app: release binary, Info.plist, ad-hoc signature.
    system "scripts/bundle.sh"
    prefix.install "target/Rebar.app"
    bin.install_symlink prefix/"Rebar.app/Contents/MacOS/rebar"
    pkgshare.install "config/rebar.toml"
  end

  def caveats
    <<~EOS
      Start Rebar now and at every login:
        brew services start rebar

      Its icons need a Nerd Font:
        brew install --cask font-jetbrains-mono-nerd-font

      Rebar hides Apple's menu bar when it starts. To leave it alone, put
      hide_menu_bar = false in ~/.config/rebar/rebar.toml.

      After uninstalling, bring it back in System Settings > Menu Bar.
    EOS
  end

  service do
    run [opt_prefix/"Rebar.app/Contents/MacOS/rebar", "daemon"]
    keep_alive crashed: true
    process_type :interactive
    log_path var/"log/rebar.log"
    error_log_path var/"log/rebar.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rebar --version")
    system bin/"rebar", "check-config"
  end
end

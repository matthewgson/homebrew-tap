class Rebar < Formula
  desc "Fast, native status bar with Wi-Fi, Bluetooth and sound menus"
  homepage "https://github.com/matthewgson/rebar"
  url "https://github.com/matthewgson/rebar/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "c626fea1ce3b3b0f92c311039ba5b0d9aab1b066a278a9f499df08e4676d29a4"
  license "MIT"
  head "https://github.com/matthewgson/rebar.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/rebar-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "eec13157412004829308b13475b618736c0a6b257daa213fedc46129905d4814"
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

      Hide Apple's menu bar in System Settings > Menu Bar.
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

class Rebar < Formula
  desc "Fast, native status bar with Wi-Fi, Bluetooth and sound menus"
  homepage "https://github.com/matthewgson/rebar"
  url "https://github.com/matthewgson/rebar/archive/refs/tags/v0.1.5.tar.gz"
  sha256 "776f65b1ceee1d629c0075d5b7dec9d9cd4e45568a010608473eff3468bef47f"
  license "MIT"
  head "https://github.com/matthewgson/rebar.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/rebar-0.1.5"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "b165a1a1ba394c22842e2f9cb463ab644fcbc28b34f500eb78e136ff36396db3"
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

class Keyhop < Formula
  desc "Mouse on your keyboard: grid, hints and free mode, even in password fields"
  homepage "https://github.com/matthewgson/keyhop"
  url "https://github.com/matthewgson/keyhop/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "d3e0f556dd4e91a4727d87e08f60861a63895d94d4aa17c4d8a441e3c6d87c74"
  license "MIT"
  head "https://github.com/matthewgson/keyhop.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/keyhop-0.4.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "d35cbd498e9c7198fbc9e5bed7ed73efba8147dcfdf6ed78862d5c0c93b8827e"
  end

  depends_on "rust" => :build
  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    # Builds target/Keyhop.app: release binary, Info.plist, ad-hoc signature.
    system "scripts/bundle.sh"
    prefix.install "target/Keyhop.app"
    bin.install_symlink prefix/"Keyhop.app/Contents/MacOS/keyhop"
    pkgshare.install "config/keyhop.toml"
  end

  def caveats
    <<~EOS
      Start Keyhop now and at every login:
        brew services start keyhop

      Then allow it to hear its keys and to move the pointer. This shows where:
        keyhop permissions
      (Privacy & Security > Accessibility; on macOS 27 the page is called
      System & App Protection Override.)

      Quit Karabiner-Elements or Mouseless first if you use them.

      After an update:
        brew services restart keyhop
    EOS
  end

  service do
    run [opt_prefix/"Keyhop.app/Contents/MacOS/keyhop", "daemon"]
    keep_alive successful_exit: false
    process_type :interactive
    log_path var/"log/keyhop.log"
    error_log_path var/"log/keyhop.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyhop --version")
    system bin/"keyhop", "check-config"
  end
end

class Keyhop < Formula
  desc "Mouse on your keyboard: grid, hints and free mode, even in password fields"
  homepage "https://github.com/matthewgson/keyhop"
  url "https://github.com/matthewgson/keyhop/archive/refs/tags/v0.4.3.tar.gz"
  sha256 "50869da288f80e7dbd419b2339c3e7956ecc21fcc80ea00d6bc24ba2824e5af5"
  license "MIT"
  head "https://github.com/matthewgson/keyhop.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/keyhop-0.4.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "71ab75d77ca8711664737b6fd161d9e657ac386d42d00fbd52781ed9f775e401"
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

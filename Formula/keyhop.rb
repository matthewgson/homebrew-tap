class Keyhop < Formula
  desc "Mouse on your keyboard: grid, hints and free mode, even in password fields"
  homepage "https://github.com/matthewgson/keyhop"
  url "https://github.com/matthewgson/keyhop/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "a68ef95c7cc39dc9b0f90676d1ee56cf06a9e1b51b550fe3d356e11274a78ad6"
  license "MIT"
  head "https://github.com/matthewgson/keyhop.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/keyhop-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "6bc5c418d53b1d3731ded95343a49bdf01bf2398336d9869d9bd275d569af674"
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

      Then allow it in System Settings > Privacy & Security > Accessibility.
      It needs that to hear its keys and to move the pointer.

      After an update:
        brew services restart keyhop
    EOS
  end

  service do
    run [opt_prefix/"Keyhop.app/Contents/MacOS/keyhop", "daemon"]
    keep_alive crashed: true
    process_type :interactive
    log_path var/"log/keyhop.log"
    error_log_path var/"log/keyhop.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/keyhop --version")
    system bin/"keyhop", "check-config"
  end
end

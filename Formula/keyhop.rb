class Keyhop < Formula
  desc "Mouse on your keyboard: grid, hints and free mode, even in password fields"
  homepage "https://github.com/matthewgson/keyhop"
  url "https://github.com/matthewgson/keyhop/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "69f338043b394d80d6eb7d0f7bff0e3f43cdd62edbe7b169071cc955b079c5df"
  license "MIT"
  head "https://github.com/matthewgson/keyhop.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/keyhop-0.3.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "867d2af2afaa74f7a51c8d05c85b17d386bf1e1a362c01b3a4cc00fb44f76784"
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

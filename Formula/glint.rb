class Glint < Formula
  desc "Fast native macOS launcher with Vim keybindings and Claude Code built in"
  homepage "https://github.com/matthewgson/glint"
  url "https://github.com/matthewgson/glint/archive/refs/tags/v0.1.4.tar.gz"
  sha256 "21b9c3df14ca49cceb236d808514df53d1c41bfa5c2748a631a2203f800875a4"
  license "MIT"
  head "https://github.com/matthewgson/glint.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/glint-0.1.4"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "0ad988199366aa35e15ba0b859c248b188f894eaa5194159a2db92c75cb278e3"
  end





  depends_on "rust" => :build
  depends_on macos: :ventura

  def install
    # Builds target/Glint.app: release binary, Info.plist, ad-hoc signature.
    system "scripts/bundle.sh"
    prefix.install "target/Glint.app"
    bin.install_symlink prefix/"Glint.app/Contents/MacOS/glint"
  end

  def caveats
    <<~EOS
      Make Glint your ⌘Space launcher (turns off Spotlight's shortcut and
      starts Glint at login), or just run `glint`: it offers this on first launch.
        glint setup

      Before uninstalling, give ⌘Space back to Spotlight:
        glint setup --undo
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glint --version")
  end
end

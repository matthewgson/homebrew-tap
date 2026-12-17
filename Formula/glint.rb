class Glint < Formula
  desc "Fast native macOS launcher with Vim keybindings and Claude Code built in"
  homepage "https://github.com/matthewgson/glint"
  url "https://github.com/matthewgson/glint/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "f8bb57d751d67120f9f921a4e69f0febbb11122e3b0b3237f1413f94eab62d97"
  license "MIT"
  head "https://github.com/matthewgson/glint.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/glint-0.1.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "ec704863ab0d28ff8f600992114a05cdbdcff9dd31f01ce044ff292561960cee"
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

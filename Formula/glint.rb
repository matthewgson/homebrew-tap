class Glint < Formula
  desc "Fast native macOS launcher with Claude Code built in"
  homepage "https://github.com/matthewgson/glint"
  url "https://github.com/matthewgson/glint/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "61a6bc22911983d8aa50dbb57f5d836ea1e4e76f7cd96023196cf04c88e1fc3d"
  license "MIT"
  head "https://github.com/matthewgson/glint.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/glint-0.1.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "4390b1677d5b5180a077b87cd6c04420f4395ef31a8dce1b4b1da981a29ef551"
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

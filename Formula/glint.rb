class Glint < Formula
  desc "Fast native macOS launcher with Vim keybindings and Claude Code built in"
  homepage "https://github.com/matthewgson/glint"
  url "https://github.com/matthewgson/glint/archive/refs/tags/v0.1.3.tar.gz"
  sha256 "8d12b8c42fb6b2dfa72c845b5413ff5d3f069a17e7fff0027844ac09847c7013"
  license "MIT"
  head "https://github.com/matthewgson/glint.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/glint-0.1.3"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "d566c2a91516bd42f1af7da18464bb3b426cb04fc38fa83c90d721a9f091d8f8"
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

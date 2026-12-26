class Glint < Formula
  desc "Fast native macOS launcher with Vim keybindings and Claude Code built in"
  homepage "https://github.com/matthewgson/glint"
  url "https://github.com/matthewgson/glint/archive/refs/tags/v0.1.2.tar.gz"
  sha256 "598a05b17d9a79d7a01a2852b2cc0c9f49f0c5cae45044d07b204b29fc5a86c9"
  license "MIT"
  head "https://github.com/matthewgson/glint.git", branch: "main"

  bottle do
    root_url "https://github.com/matthewgson/homebrew-tap/releases/download/glint-0.1.2"
    sha256 cellar: :any_skip_relocation, arm64_tahoe: "a1b32ce3881b1eb0b34dda8844d1247a1c60d1b98840814a22448a3a8d58d9ed"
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

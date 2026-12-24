# matthewgson/tap

Homebrew formulae for my macOS tools.

**[Glint](https://github.com/matthewgson/glint)**, a fast native launcher with Claude Code built in:

```sh
brew install matthewgson/tap/glint
glint setup          # make it your ⌘Space launcher (undo: glint setup --undo)
```

**[Tilescape](https://github.com/matthewgson/tilescape)**, a tiling window manager with Hyprland-style animations:

```sh
brew install matthewgson/tap/tilescape
brew services start tilescape
```

Both come as ready-made bottles for macOS 26 on Apple silicon and are built
from source elsewhere (about a minute), so there is no unsigned download for
Gatekeeper to block.

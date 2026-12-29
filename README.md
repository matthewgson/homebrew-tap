# matthewgson/tap

Homebrew formulae for my macOS tools.

Once on each Mac:

```sh
brew tap matthewgson/tap
brew trust matthewgson/tap     # if your Homebrew has this command; otherwise it refuses to load the formulae
```

**[Glint](https://github.com/matthewgson/glint)**, a fast native launcher with Claude Code built in:

```sh
brew install matthewgson/tap/glint
glint setup          # make it your ⌘Space launcher (undo: glint setup --undo)
```

**[Tilescape](https://github.com/matthewgson/tilescape)**, a tiling window manager with Hyprland-style animations:

```sh
brew install matthewgson/tap/tilescape
brew services start tilescape
tilescape permissions     # shows where to allow it
```

**[Rebar](https://github.com/matthewgson/rebar)**, a status bar with Wi-Fi, Bluetooth and sound menus:

```sh
brew install matthewgson/tap/rebar
brew install --cask font-jetbrains-mono-nerd-font   # its icons
brew services start rebar
```

**[Keyhop](https://github.com/matthewgson/keyhop)**, the mouse on your keyboard, even in password fields:

```sh
brew install matthewgson/tap/keyhop
brew services start keyhop
keyhop permissions     # shows where to allow it
```

All come as ready-made bottles for macOS 26 on Apple silicon and are built
from source elsewhere (about a minute), so there is no unsigned download for
Gatekeeper to block.

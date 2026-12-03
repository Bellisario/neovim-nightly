cask "neovim-nightly" do
  version "nightly-4542fae5a4ec6d3b098e08e1fe724398e2703d6f"

  on_arm do
    sha256 "36325016bfd943d794b45921fadf7f29010a4df2602c07ac7896e97a306d2ccc"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "8891fbeb674e0fbcfe2190f8313c25ca9e1dd0abd680254b6b4b41e9d3e539f4"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-x86_64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-x86_64/bin/nvim"
  end

  name "Neovim"
  desc "Vim-fork focused on extensibility and usability"
  homepage "https://neovim.io"

  caveats <<~EOS
    This cask conflicts with the neovim formula. You should uninstall it with
    `brew uninstall neovim` before installing this cask.
  EOS

  postflight do
    system_command "xattr", args: ["-cr", "#{staged_path}"]
  end
end

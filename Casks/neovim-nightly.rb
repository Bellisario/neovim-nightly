cask "neovim-nightly" do
  version "nightly-3811b84409ca643c8a0dc2a32951ce096a88179f"

  on_arm do
    sha256 "9b47ddf35d8f7a2234d01408eb2a80c4ecccb8127897f80b5b7b015dc8f89c63"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "dcffae83a5897ad6a90854cfb762980e3ab13f11ad4daab3a607a95af108c68f"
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

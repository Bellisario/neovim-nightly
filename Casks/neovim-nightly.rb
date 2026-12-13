cask "neovim-nightly" do
  version "nightly-add9e7ef4caf3f5931ea46836d2bf3a4468c913f"

  on_arm do
    sha256 "97abd21e7f68edfbc7b364a45b18fd77832b15fe27ca97fe4755c3a08568ada3"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "9c5fa5db8c0a7126ce4c1738cbba142f869394687ca4f8b4de85c786489e2357"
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

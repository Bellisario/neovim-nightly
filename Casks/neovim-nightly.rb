cask "neovim-nightly" do
  version "nightly-a130e44f5a7eaf4b7c2ede8b71a0173b1f8f7d94"

  on_arm do
    sha256 "edca0c92e8649eac4e3cd69b64d6f7eb97236d10fabd7eda8f5172226b6440dd"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "b371b3c10d7e66e447e8dd69e78998b3a98a0bb560afcd1e912ef79f9d9ae89d"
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

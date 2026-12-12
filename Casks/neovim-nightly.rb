cask "neovim-nightly" do
  version "nightly-d7178fb4939f128d9d62b08e347a1c290277a64f"

  on_arm do
    sha256 "c936a6b4e4c6e5aa460869d452cf4b917e8511b0dc8c452b1a8d7b403e5fb094"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "89f9359fe257301ae3075eb75a8a1f20f2850f456d4411c4b8bc0f487a9c5b6e"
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

cask "neovim-nightly" do
  version "nightly-27b9b65f1c35eb4b42a28bf7c8e7f7a421349775"

  on_arm do
    sha256 "6b5c1c70063f3783f518b687bbe58208c329fbbcaffefeaf5e5ed6a155058a9c"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "b129a09bfb8ee3e0064fe1c1ec5714ca49df412ec895cce11086580b32dab9ec"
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

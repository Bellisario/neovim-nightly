cask "neovim-nightly" do
  version "nightly-f931bb9bf9e4305eda75456d4ab8f47c906d4e78"

  on_arm do
    sha256 "99ae3c7ff55030a494ca0b2dce4b680adcb9683b54719897f8da9add054bc6f1"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "45c38e235b0b41512e08ee9c4fbfa4eb224a94a5e789c497e9918fb3579a077c"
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

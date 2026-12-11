cask "neovim-nightly" do
  version "nightly-ce8cd8c45a879d655e87234c019300baab80442c"

  on_arm do
    sha256 "2f67930ad077b1c1cf5bb2f2e6ad274e22ac2a3c11dd5f4226d7835cc691c00d"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "44b73c669c7a727bf2bda4fdfa80badc378ef65c6a53c7650a923c5e500495c4"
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

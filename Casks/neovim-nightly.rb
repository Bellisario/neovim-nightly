cask "neovim-nightly" do
  version "nightly-692c6f8ffc29e80e5a5fed88bbfc42f2e97a0037"

  on_arm do
    sha256 "501caf2e622f62844d13e7535fa43cb2c558cdca4bb0221493bbaeb7228ced7b"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "3e73d6f64a86a3104c795213d16a54c87662d2d209d10a9ee74a322badda2e93"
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

cask "neovim-nightly" do
  version "nightly-4c64232b5368a55f02954f5cea0e930872d49aff"

  on_arm do
    sha256 "ba27dc59f5ed07185c32e47b32ae3d9214877d1ebe82060b011c4e949bb38236"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "ae296a40cb900b6f96a6115d0fc3f417abd6fd8dcc2817d863d54c792e7403af"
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

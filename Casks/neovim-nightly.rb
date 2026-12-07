cask "neovim-nightly" do
  version "nightly-3e038128f52470d3d20ec0528ba6888d6d02a7ab"

  on_arm do
    sha256 "b443ce85b77b1f8261624cd436b69cf694557056989d7c7a489cdd04e31d98ec"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "f5bf65026cffda7bcc7e0456fe1ce064162c7623e374113fe0e6bb4bff626ebe"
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

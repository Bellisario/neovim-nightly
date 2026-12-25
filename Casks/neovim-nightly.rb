cask "neovim-nightly" do
  version "nightly-eb2e20ec92756d35aed572af91e16fec3f4cbd06"

  on_arm do
    sha256 "3efe745615708a8925eb9620884b6e8bac4900882c08feea2d0c35304b8caa87"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "f5ec4c3484424d9cf03d7777cde119572976d99a8d4e3b2c54a4fde3ae7b4555"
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

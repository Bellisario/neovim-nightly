cask "neovim-nightly" do
  version "nightly-361fa347bb08c8e3f7264f7b96c03d66aab1be30"

  on_arm do
    sha256 "9dcec8215046bc70b6376b2eb5de77ea4e350cd0a50bf14cf3f4dede5a573bbb"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "3f2bcffc0e4da03d21d4bf8d930cc5715f09dbcdacd4ab9db3cbffa52a44d66d"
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

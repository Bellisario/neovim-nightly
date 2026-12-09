cask "neovim-nightly" do
  version "nightly-86236946a1e5b5b3e1e998dd4799e7391f3d3cc9"

  on_arm do
    sha256 "da89d3d112b83b56d8794f973f391bcff8e7ae0fdd7bf164fbc1061087a808ad"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "df9119ad0cec2bac462e46611c2551a9a51788d7b0c50d3d9c521c3a1dd2838c"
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

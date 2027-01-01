cask "neovim-nightly" do
  version "nightly-3b6b2a30f4a087aed279db4ad0c74fa7a9656b2f"

  on_arm do
    sha256 "db85f27c13ff5b980703de99b11e1801ee1ddc90520a082983055f58b9afe2a9"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "93c53105e5ae39be9aeededf29ecb8eb4a3d9b51142bb41bdf056de657a253dd"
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

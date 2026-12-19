cask "neovim-nightly" do
  version "nightly-0c941b03320bd40fa7073e86230c07b8305599d1"

  on_arm do
    sha256 "1161b45e1fc23623c1aec5c8174e36f1eb6fb5480aff2afad6d4782c79867fc4"
    url "https://github.com/neovim/neovim/releases/download/nightly/nvim-macos-arm64.tar.gz",
        verified: "github.com/neovim"
    binary "nvim-macos-arm64/bin/nvim"
  end
  on_intel do
    sha256 "914b4f501603c8dedaf18ad0bb0ebb0688e31d10dd7c8673375606fb48953993"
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

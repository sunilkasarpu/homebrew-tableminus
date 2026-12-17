cask "tableminus" do
  version "0.1.0"
  sha256 "4915bf9ae9485211d6db1eb09cba0c9c41ebf93d4f7a7f92046785d45a58af68"

  url "https://github.com/sunilkasarpu/homebrew-tableminus/releases/download/v#{version}/TableMinus-#{version}.zip"
  name "TableMinus"
  desc "Native macOS database client"
  homepage "https://github.com/sunilkasarpu/homebrew-tableminus"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "TableMinus.app"

  # Not notarized: clear the quarantine flag so Gatekeeper doesn't block first launch.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/TableMinus.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/TableMinus",
    "~/Library/Caches/com.tableminus.app",
    "~/Library/Preferences/com.tableminus.app.plist",
    "~/Library/Saved Application State/com.tableminus.app.savedState",
  ]
end

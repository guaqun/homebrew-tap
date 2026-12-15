cask "squirrel-manager" do
  version "1.0.2"
  sha256 "5b4d9f58f031453aa93b77d79d60a2e72c07c9c7dea78f8056ca5dc879b213ba"

  url "https://github.com/guaqun/squirrel-manager/releases/download/v#{version}/squirrel-manager-#{version}-arm64.dmg"
  name "鼠管家"
  name "Squirrel Manager"
  desc "macOS manager for Squirrel/Rime input method: install, safe updates, snapshots, sync"
  homepage "https://github.com/guaqun/squirrel-manager"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "鼠管家.app"

  zap trash: [
    "~/Library/Application Support/SquirrelManager",
  ]

  caveats <<~EOS
    未签名应用，首次打开若被拦截，执行：
      sudo xattr -dr com.apple.quarantine "/Applications/鼠管家.app"
  EOS
end

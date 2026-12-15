cask "squirrel-manager" do
  version "1.0.4"
  sha256 "8cc56b8429a15ecdad79ee0319566b156e293db9708c41c2e508b0a6028ee5c5"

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

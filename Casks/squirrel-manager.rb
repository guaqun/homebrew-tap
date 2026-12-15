cask "squirrel-manager" do
  version "1.0.0"
  sha256 "dd0060657a53536e86c41e94a2e39f884e1d89a6154b1b9ab725cbf44aa4038a"

  url "https://github.com/guaqun/squirrel-manager/releases/download/v#{version}/squirrel-manager-#{version}-arm64.dmg"
  name "鼠管家"
  name "Squirrel Manager"
  desc "macOS manager for Squirrel/Rime input method: install, safe updates, snapshots, sync"
  homepage "https://github.com/guaqun/squirrel-manager"

  depends_on arch: :arm64
  depends_on macos: ">= :ventura"

  app "鼠管家.app"

  zap trash: [
    "~/Library/Application Support/SquirrelManager",
  ]

  caveats <<~EOS
    未签名应用，首次打开若被拦截，执行：
      sudo xattr -dr com.apple.quarantine "/Applications/鼠管家.app"
  EOS
end

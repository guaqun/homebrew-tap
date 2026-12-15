cask "mise-gui" do
  version "1.0.0"
  sha256 "acdf73b99796016509623d63242cc34a90c7bd31e589205b39ce057a32619c9d"

  url "https://github.com/guaqun/mise-gui/releases/download/v#{version}/mise-gui-#{version}-arm64.dmg"
  name "mise GUI"
  desc "Native desktop manager for mise: tools, config, env, doctor, Python/uv environments"
  homepage "https://github.com/guaqun/mise-gui"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "mise GUI.app"

  zap trash: [
    "~/Library/Application Support/mise-gui",
  ]

  caveats <<~EOS
    未签名应用，首次打开若被拦截，执行：
      sudo xattr -dr com.apple.quarantine "/Applications/mise GUI.app"
  EOS
end

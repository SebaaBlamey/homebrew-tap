cask "fastswap" do
  version "0.1.0"
  sha256 "4185d7977ccf51f59ed1eb2743591564181bc0dceb94599c817b283e84c55c0b"

  url "https://github.com/SebaaBlamey/fastswap/releases/download/v#{version}/FastSwap.zip"
  name "FastSwap"
  desc "Instant Space switching on macOS from the menu bar"
  homepage "https://github.com/SebaaBlamey/fastswap"

  depends_on macos: ">= :sonoma"

  app "FastSwap.app"

  postflight do
    system_command "xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/FastSwap.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.sebablamey.fastswap.plist",
  ]
end

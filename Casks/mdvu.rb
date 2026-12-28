cask "mdvu" do
  version "0.7.1"
  sha256 "691f7e86f29595a0e324b26124f84afa06880409e6f4a64645ef4c2d0d1f101c"

  url "https://github.com/stpork/mdvu/releases/download/v#{version}/mdvu-#{version}-macos-universal.zip"
  name "mdvu"
  desc "Ultra-fast, lightweight native macOS Markdown viewer"
  homepage "https://github.com/stpork/mdvu"

  depends_on macos: :ventura

  app "mdvu.app"
  binary "#{appdir}/mdvu.app/Contents/MacOS/mdvu", target: "mdvu"

  zap trash: [
    "~/Library/Caches/com.st.mdvu",
    "~/Library/Preferences/com.st.mdvu.plist",
    "~/Library/Saved Application State/com.st.mdvu.savedState",
  ]
end

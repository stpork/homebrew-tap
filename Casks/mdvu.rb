cask "mdvu" do
  version "0.7.0"
  sha256 "357471226c2218f437709c9e75a1bee326b304686e046cbcfcb19812d378aaea"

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

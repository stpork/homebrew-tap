cask "mdvu" do
  version "0.7.2"
  sha256 "8bf6ef0784ec63dea8acf25e8316540f715aae0152b661e85429f8f30a5f5e53"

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

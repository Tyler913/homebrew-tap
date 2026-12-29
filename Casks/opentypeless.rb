cask "opentypeless" do
  arch arm: "arm64", intel: "x64"

  version "4.0.0"
  sha256 arm:   "2cb2945ed0a595836aa6a0c25b4bf0a75bff28a23a2c7b0c5e4ad4af48dfccd0",
         intel: "04f8b87b61e65228503888b68b30c1ff63ef8c2344b9470128515083f4891d89"

  url "https://github.com/Tyler913/OpenTypeless/releases/download/4.0.0/OpenTypeless-#{version}-macOS-#{arch}.zip"
  name "OpenTypeless"
  desc "Voice typing: hold a key, talk, and cleaned-up text is pasted at the cursor"
  homepage "https://github.com/Tyler913/OpenTypeless"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app updates itself from GitHub Releases (Settings → General → Updates).
  auto_updates true
  depends_on macos: :tahoe

  app "OpenTypeless.app"

  # Not notarized (that needs a paid Apple developer account), so macOS would refuse to open the downloaded app.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "OpenTypeless.app"],
                          chdir: "{{appdir}}", writable_paths: ["{{appdir}}/OpenTypeless.app"]
  end

  uninstall quit: "local.opentypeless.app"

  zap trash: [
    "~/Library/Application Support/OpenTypeless",
    "~/Library/Preferences/local.opentypeless.app.plist",
  ]
end

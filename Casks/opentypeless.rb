cask "opentypeless" do
  arch arm: "arm64", intel: "x64"

  version "4.9.2"
  sha256 arm:   "b67c02fcfcfcbf8424cf49ca0bf786584de783813ac0ad693cbcee12e85c3efd",
         intel: "a7a19f6536dd98d0296dd1502d8ecb2f4078e962f6a8012c766d9454512ef8ae"

  url "https://github.com/Tyler913/OpenTypeless/releases/download/4.9.2/OpenTypeless-#{version}-macOS-#{arch}.zip"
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

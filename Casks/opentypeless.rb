cask "opentypeless" do
  arch arm: "arm64", intel: "x64"

  version "3.0.0"
  sha256 arm:   "e17b45ef507079de8317f01e6bd4c748491cc8d02228cece1ddb7603fb3be1f4",
         intel: "abfb9ea6bbc48ef4527ed7805a167eb521a199ca6d02f1f40c85dba3cc311dc0"

  url "https://github.com/Tyler913/OpenTypeless/releases/download/3.0.0/OpenTypeless-#{version}-macOS-#{arch}.zip"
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

cask "opentypeless" do
  arch arm: "arm64", intel: "x64"

  version "4.9.0"
  sha256 arm:   "d543b9fcee9bd8c69da07aab9c55122d4e54eb49bd2602e3d2c5a8e1e648ae01",
         intel: "db47ea735c4f400d8dbbac8817f9c9cb9f3b1e87e610a9dc27c5495c3fe3e4dc"

  url "https://github.com/Tyler913/OpenTypeless/releases/download/4.9.0/OpenTypeless-#{version}-macOS-#{arch}.zip"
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

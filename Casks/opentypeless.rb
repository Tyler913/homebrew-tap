cask "opentypeless" do
  arch arm: "arm64", intel: "x64"

  version "4.9.1"
  sha256 arm:   "97f1d5ad071dc2b55eb8714f3289b0d3826c95833d0be435f90d0ca6390c8fe6",
         intel: "6c0044d473b81acbedb86e03f88b77d1d5766ba505acc3bc0016fbbc7d222431"

  url "https://github.com/Tyler913/OpenTypeless/releases/download/4.9.1/OpenTypeless-#{version}-macOS-#{arch}.zip"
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

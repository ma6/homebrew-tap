# Written by scripts/update-cask.sh in github.com/ma6/wortlaut; edit the
# template there (packaging/homebrew/wortlaut.rb.template), not this file.
cask "wortlaut" do
  version "0.3.0"
  sha256 "488688b8d980cf0f52e710bd41dd497e3a0ae07db2ff40c1190cfc6a474a4286"

  url "https://github.com/ma6/wortlaut/releases/download/v#{version}/Wortlaut_#{version}_aarch64.dmg"
  name "Wortlaut"
  desc "Transcribes interviews locally and saves them as Markdown"
  homepage "https://github.com/ma6/wortlaut"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Wortlaut.app"

  # Not notarised: without this, macOS blocks the app after every install
  # and update until "Open Anyway" in System Settings. Said in the caveats.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Wortlaut.app"],
        writable_paths: ["{{appdir}}/Wortlaut.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.martin-gude.wortlaut",
    "~/Library/Caches/com.martin-gude.wortlaut",
    "~/Library/Preferences/com.martin-gude.wortlaut.plist",
    "~/Library/Saved Application State/com.martin-gude.wortlaut.savedState",
    "~/Library/WebKit/com.martin-gude.wortlaut",
  ]

  caveats <<~EOS
    Wortlaut is not notarised by Apple. This cask removes the quarantine
    flag from Wortlaut.app, so macOS opens it without asking. Install it
    only if you trust github.com/ma6/wortlaut.
  EOS
end

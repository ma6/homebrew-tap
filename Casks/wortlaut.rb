# Written by scripts/update-cask.sh in github.com/ma6/wortlaut; edit the
# template there (packaging/homebrew/wortlaut.rb.template), not this file.
cask "wortlaut" do
  version "0.8.1"
  sha256 "4308d1c01860e94e6f2b3288915ac16f20afb40b823ff3b2e89f34e884e9dd4a"

  url "https://github.com/ma6/wortlaut/releases/download/v#{version}/Wortlaut_#{version}_aarch64.dmg"
  name "Wortlaut"
  desc "Transcribes interviews locally and saves them as Markdown"
  homepage "https://github.com/ma6/wortlaut"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Wortlaut updates itself (#56); brew upgrade leaves it to the app.
  auto_updates true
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

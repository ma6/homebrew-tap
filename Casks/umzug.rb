# Written by scripts/update-cask.sh in github.com/ma6/umzug; edit the
# template there (packaging/homebrew/umzug.rb.template), not this file.
cask "umzug" do
  version "0.1.2"
  sha256 "6960d0703e92fb23bfcd4f6e483fc8839ee251c7e5b2b463812de920a358f738"

  url "https://github.com/ma6/umzug/releases/download/v#{version}/Umzug_#{version}_aarch64.dmg"
  name "Umzug"
  desc "Copy all your files one to one from one cloud storage provider to another."
  homepage "https://github.com/ma6/umzug"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Umzug updates itself; brew upgrade leaves it to the app.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Umzug.app"

  # Not notarised: without this, macOS blocks the app after every install
  # and update until "Open Anyway" in System Settings. Said in the caveats.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Umzug.app"],
        writable_paths: ["{{appdir}}/Umzug.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.martin-gude.umzug",
    "~/Library/Caches/com.martin-gude.umzug",
    "~/Library/Preferences/com.martin-gude.umzug.plist",
    "~/Library/Saved Application State/com.martin-gude.umzug.savedState",
    "~/Library/WebKit/com.martin-gude.umzug",
  ]

  caveats <<~EOS
    Umzug is not notarised by Apple. This cask removes the quarantine
    flag from Umzug.app, so macOS opens it without asking. Install it
    only if you trust github.com/ma6/umzug.
  EOS
end

cask "localtz" do
  version "1.0.0"
  sha256 "c84e73a42c0abd12465512f1d76e12104a4b7484d2bbe7b579339d067d96f94b"

  url "https://github.com/shreecodes/localtz/releases/download/v#{version}/LocalTZ.zip"
  name "LocalTZ"
  desc "Menu bar utility for converting Unix epochs and MongoDB ObjectIDs to timestamps"
  homepage "https://github.com/shreecodes/localtz"

  depends_on macos: ">= :ventura"

  app "LocalTZ.app"

  zap trash: [
    "~/Library/Preferences/com.localtz.LocalTZ.plist",
  ]

  caveats <<~EOS
    LocalTZ is unsigned. On first run, right-click the app and select "Open",
    or go to System Settings > Privacy & Security and click "Open Anyway".
  EOS
end

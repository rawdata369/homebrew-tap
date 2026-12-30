cask "disk-deficit" do
  version "1.5"
  sha256 "96e6499ac84f106557464cf98e3512484b4007bb5d760fe4a49ef7b0926e5e39"

  url "https://diskdeficit.com/download/DiskDeficit-#{version}.dmg"
  name "Disk Deficit"
  desc "Disk space analyser that accounts for every gigabyte"
  homepage "https://diskdeficit.com/"

  livecheck do
    url "https://diskdeficit.com/version.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Disk Deficit.app"

  zap trash: [
    "~/Library/Application Support/com.diskdeficit.DiskDeficit",
    "~/Library/Preferences/com.diskdeficit.DiskDeficit.plist",
  ]
end

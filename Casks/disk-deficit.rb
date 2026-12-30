cask "disk-deficit" do
  version "1.2"
  sha256 "6786f8eb164ba46d107d5d3a36f8caaf4f68e558668f810c2ca59bbb7c90ad23"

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

cask "disk-deficit" do
  version "1.3"
  sha256 "8510353a087c8c8bec2edd735ee4eb09113c7128154bf7916831290e0579f5c9"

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

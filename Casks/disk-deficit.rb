cask "disk-deficit" do
  version "1.6"
  sha256 "d9bf128aba7048aca65a217b28cfacfe939e2397209f2bb00d4edd2d14f17e62"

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

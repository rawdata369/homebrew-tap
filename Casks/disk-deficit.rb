cask "disk-deficit" do
  version "1.4"
  sha256 "e4e337bd9c9812a66697f2228deb1d06a9a73fe12d5046dbf1b9cce6ed2d7eab"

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

cask "kvpn" do
  version "2.0.0"
  sha256 "e696255b3053c35981a022e8eaefb1e44c5681ebc9ab7786e4092dae3453342e"

  url "https://github.com/chlee973/kvpn/releases/download/v#{version}/KVPN.zip"
  name "KVPN"
  desc "KAIST VPN menu bar app (Daejeon & Seoul) using OpenConnect"
  homepage "https://github.com/chlee973/kvpn"

  depends_on formula: "openconnect"
  depends_on macos: ">= :ventura"

  app "KVPN.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/KVPN.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/.config/kvpn",
    "~/.config/kvpns",
  ]
end

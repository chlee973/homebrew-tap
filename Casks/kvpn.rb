cask "kvpn" do
  version "2.0.5"
  sha256 "0cc8c0fbead650a4c42ea6322c4dc3a909302660199fec1c4dbdac7401e24fe7"

  url "https://github.com/chlee973/kvpn/releases/download/v#{version}/KVPN.zip"
  name "KVPN"
  desc "KAIST VPN menu bar app (Daejeon & Seoul) using OpenConnect"
  homepage "https://github.com/chlee973/kvpn"

  depends_on formula: "openconnect"
  depends_on macos: :ventura

  app "KVPN.app"

  caveats <<~EOS
    KVPN is ad-hoc signed (not Apple notarized).
    If macOS blocks opening KVPN, run:
      xattr -cr /Applications/KVPN.app
    (Or install with: brew install --cask --no-quarantine chlee973/tap/kvpn)
  EOS

  zap trash: [
    "~/.config/kvpn",
    "~/.config/kvpns",
  ]
end

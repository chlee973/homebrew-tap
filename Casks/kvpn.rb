cask "kvpn" do
  version "2.0.4"
  sha256 "66b867bbd03d216320d39cb1db080df29b13a4e4198f532116967df1b5f28b7e"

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

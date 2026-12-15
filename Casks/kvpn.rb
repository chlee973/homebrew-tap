cask "kvpn" do
  version "2.0.8"
  sha256 "6c2890dcc4fc373705bb08e448517bee63152c210e00464a9c80883ea43769e5"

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

cask "kvpn" do
  version "2.0.6"
  sha256 "990ce4e0fb04ba8fcc89426d882742cac615517e635c3f7c40473c816145fe5a"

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

cask "kvpn" do
  version "2.0.7"
  sha256 "afd1c81ce8ce8befc4c034fdce0bfd761befa43a64c19618086739386779a62b"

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

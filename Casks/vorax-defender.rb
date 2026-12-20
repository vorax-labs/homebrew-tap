cask "vorax-defender" do
  arch arm: "arm64", intel: "x64"

  version "2.0.7"
  sha256 arm:   "6bef5be3d4c4b6bff1c48ffabde0b253a6b5fb3fb7cbd34d83c9b5eefc8d322f",
         intel: "e7fd605c67a3708f64d0f72d8fb57d14401fccc9abe429155733760f3bf60537"

  url "https://www.vorax.com.br/defender/atualizacao/arquivos/Vorax-Defender-Security-Suite-#{version}-mac-#{arch}.dmg"
  name "Vorax Defender Security Suite"
  desc "Antivírus, firewall, cofre de senhas e 2FA da Vorax"
  homepage "https://www.vorax.com.br/vorax-security-suite"

  livecheck do
    url "https://www.vorax.com.br/defender/atualizacao/suite-mac-arm64/estavel.json"
    strategy :page_match do |page|
      dados = page[/"dados"\s*:\s*"([^"]+)"/, 1]
      next if dados.blank?

      dados.unpack1("m")[/"versao":"(\d+(?:\.\d+)+)"/, 1]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "Vorax Defender Security Suite.app"

  zap trash: [
    "~/Library/Application Support/Vorax Defender Security Suite",
    "~/Library/Logs/Vorax Defender Security Suite",
    "~/Library/Preferences/br.com.vorax.defender.pc.plist",
    "~/Library/Saved Application State/br.com.vorax.defender.pc.savedState",
  ]
end

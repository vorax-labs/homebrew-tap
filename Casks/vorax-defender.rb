cask "vorax-defender" do
  arch arm: "arm64", intel: "x64"

  version "2.0.6"
  sha256 arm:   "be866b3aef7b342b313e370b361b8accbc1708ac1e5d5333e9f656b99e5d98ea",
         intel: "13f82cdc2e05b841e4e5e330f130674ca980b11530a42fd45ca910318da408bb"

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
  depends_on macos: ">= :monterey"

  app "Vorax Defender Security Suite.app"

  zap trash: [
    "~/Library/Application Support/Vorax Defender Security Suite",
    "~/Library/Logs/Vorax Defender Security Suite",
    "~/Library/Preferences/br.com.vorax.defender.pc.plist",
    "~/Library/Saved Application State/br.com.vorax.defender.pc.savedState",
  ]
end

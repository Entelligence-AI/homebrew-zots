cask "zots" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.42"
  sha256 arm:   "d429cfaa3a2a81bdffe74188b140e1bd0709621c61975342ad6a7067c1d33756",
         intel: "2fc5cd60c29939a92ac8a5101ac7a3e00262e79d8f3fa2dc3576428d88da9049"

  url "https://github.com/Entelligence-AI/agentplay-companion-releases/releases/download/v#{version}/AgentPlay-Companion-#{version}-#{arch}.zip"
  name "Zots"
  desc "Menu bar companion for following coding-agent runs"
  homepage "https://github.com/Entelligence-AI/agentplay-companion-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Zots.app"

  # Leaves ~/.agentplay alone: it holds the user's maps, shared with `uvx agentplay`.
  zap trash: [
    "~/Library/Caches/ai.entelligence.agentplay.companion",
    "~/Library/Preferences/ai.entelligence.agentplay.companion.plist",
  ]
end

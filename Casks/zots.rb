cask "zots" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.41"
  sha256 arm:   "035f52114515e837b357fc03d6e8d392a440da2aef46dddeacd9849a746227cd",
         intel: "7ea90896b448d2671701d59c20a92174775e90e53a66b4dc7bb7b15dc15d4dca"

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

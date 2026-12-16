cask "zots" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.48"
  sha256 arm:   "ed04b0253e84c3127600ac72982e2935c9e3a86832cfe7487926df65dcdf4486",
         intel: "fe493e26667c1983247210d280906a2325c3aa08cb299e83317c4a13c3ca138a"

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

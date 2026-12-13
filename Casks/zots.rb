cask "zots" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.38"
  sha256 arm:   "03f2553a3c3e016bf719832701cf991c1c11eb6c8fd92b1620ac7ffad26ca3d2",
         intel: "4011e00aabeb79778b1595f2385d706215e3daab7e36e83dd0cfc830e3f351bb"

  url "https://github.com/Entelligence-AI/agentplay-companion-releases/releases/download/v#{version}/AgentPlay-Companion-#{version}-#{arch}.zip"
  name "Zots"
  desc "Menu bar companion for following coding-agent runs"
  homepage "https://github.com/Entelligence-AI/agentplay-companion-releases"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Zots.app"

  # Leaves ~/.agentplay alone: it holds the user's maps, shared with `uvx agentplay`.
  zap trash: [
    "~/Library/Caches/ai.entelligence.agentplay.companion",
    "~/Library/Preferences/ai.entelligence.agentplay.companion.plist",
  ]
end

cask "zots" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.47"
  sha256 arm:   "2a6a4faada5d3e1c2d8659275a4df4f5bf01325716fad88cc854fd3deb3b6719",
         intel: "67f8a05872c7af738835b68828bcd1676ca7e4e5e7b5bcd1aaa17b20667a7c8b"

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

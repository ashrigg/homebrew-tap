cask "ashrigg" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "9c1b4ccc636d983829d604346f739581ae728ffec97d7ea80a83981af3c44992",
         intel: "2af7b81e4184272af68cf08eed74a444c1ea77c91dae3d42518e9b1651f31265"

  url "https://github.com/ashrigg/ashrigg/releases/download/v#{version}/ashrigg-macos-#{arch}"
  name "Ashrigg"
  desc "Build OCI images from a project's lockfiles and run them, without a daemon"
  homepage "https://ashrigg.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  binary "ashrigg-macos-#{arch}", target: "ashrigg"
  binary "ashrigg-macos-#{arch}", target: "ashr"
end

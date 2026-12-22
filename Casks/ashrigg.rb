cask "ashrigg" do
  arch arm: "arm64", intel: "x86_64"

  version "1.0.1"
  sha256 arm:   "c098f4430111fc22f8a3a18495fa5a3bb82ed61a714745c90ce89f8fb5555446",
         intel: "21f8de1c10a42b3f007871461cc365957eec9c5aa15c4378403269b0824b1a39"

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

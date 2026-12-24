cask "ashrigg-inspect" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.0.3"
  sha256 arm:   "b497406113d600cea6f39516f587a9af4b8b224a3e02e25c9e7400dc40659933",
         intel: "6571aee36fc65db3cdcb7b4feec1ab164929dea80470c5b32aa3b267d5d03840"

  url "https://github.com/ashrigg/inspect/releases/download/v1.0.3/ashrigg-inspect-#{version}-#{arch}-apple-darwin.tar.gz"
  name "Ashrigg Inspect"
  desc "SBOMs and vulnerability reports of container images and projects"
  homepage "https://ashrigg.com/"

  binary "ashrigg-inspect-#{version}-#{arch}-apple-darwin/ashrigg-inspect"
  binary "ashrigg-inspect-#{version}-#{arch}-apple-darwin/ashi"

  zap trash: "~/.cache/ashrigg-inspect"
end

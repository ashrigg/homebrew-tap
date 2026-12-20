cask "ashrigg-inspect" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.0.0"
  sha256 arm:   "5ce71752a322ad44c6b0646935f7a65d4e76b986907cf8b4cca789187ad13e5d",
         intel: "10700dd3a1edf35272c35d14c7bdc555f221418e795cd64ea89b83b997850d3d"

  url "https://github.com/ashrigg/inspect/releases/download/v1.0.0/ashrigg-inspect-#{version}-#{arch}-apple-darwin.tar.gz"
  name "Ashrigg Inspect"
  desc "SBOMs and vulnerability reports of container images and projects"
  homepage "https://ashrigg.com/"

  binary "ashrigg-inspect-#{version}-#{arch}-apple-darwin/ashrigg-inspect"
  binary "ashrigg-inspect-#{version}-#{arch}-apple-darwin/ashi"

  zap trash: "~/.cache/ashrigg-inspect"
end

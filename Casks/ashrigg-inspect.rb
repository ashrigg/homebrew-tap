cask "ashrigg-inspect" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.0.1"
  sha256 arm:   "e3bb393e1345bb368ddb2361d29cd7e3ea9da4ac09a9c5f25248e0f3a5908f26",
         intel: "28ea42b89e63202e06b84d387e4f5a0d55bf7d30b1897fb1dfbff97009c40710"

  url "https://github.com/ashrigg/inspect/releases/download/v1.0.1/ashrigg-inspect-#{version}-#{arch}-apple-darwin.tar.gz"
  name "Ashrigg Inspect"
  desc "SBOMs and vulnerability reports of container images and projects"
  homepage "https://ashrigg.com/"

  binary "ashrigg-inspect-#{version}-#{arch}-apple-darwin/ashrigg-inspect"
  binary "ashrigg-inspect-#{version}-#{arch}-apple-darwin/ashi"

  zap trash: "~/.cache/ashrigg-inspect"
end

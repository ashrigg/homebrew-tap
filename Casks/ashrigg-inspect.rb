cask "ashrigg-inspect" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.0.2"
  sha256 arm:   "69d028e892f9830781047f31be59331808eee71ea17845d783da505b5b4c85de",
         intel: "2eaa4a5c787e3c5c44655f8eba300eee9ba222a72329fe3804558bd0e51857a4"

  url "https://github.com/ashrigg/inspect/releases/download/v1.0.2/ashrigg-inspect-#{version}-#{arch}-apple-darwin.tar.gz"
  name "Ashrigg Inspect"
  desc "SBOMs and vulnerability reports of container images and projects"
  homepage "https://ashrigg.com/"

  binary "ashrigg-inspect-#{version}-#{arch}-apple-darwin/ashrigg-inspect"
  binary "ashrigg-inspect-#{version}-#{arch}-apple-darwin/ashi"

  zap trash: "~/.cache/ashrigg-inspect"
end

# Written by the release workflow of alexremn/cardinalityd. Do not edit.
cask "cardinalityd" do
  version "0.2.1"

  on_macos do
    on_arm do
      sha256 "2671cddc8df6e00ae22f8b727f87e631b21d24cda21eead6c0e425af8cbabee3"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "09ef449c8563f73bdc5a39928394e211c66c062732f93fe78f4e1d4894499996"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "f59c625d3ca09aa07764bfe4fc3fc36adca941bcfe02390269c14f81573f87cd"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "aca8f61ae51bebcc63e7d298ee53e613b1cbc2b96b53125250e4cfea4f78afec"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_linux_amd64.tar.gz"
    end
  end

  name "cardinalityd"
  desc "Find the metrics and labels that drive time series count and cost"
  homepage "https://github.com/alexremn/cardinalityd"

  livecheck do
    skip "Updated by the release workflow."
  end

  binary "cardinalityd"

  # The binaries are not notarized.
  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/cardinalityd"]
    end
  end
end

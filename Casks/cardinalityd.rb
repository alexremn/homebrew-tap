# Written by the release workflow of alexremn/cardinalityd. Do not edit.
cask "cardinalityd" do
  version "0.2.2"

  on_macos do
    on_arm do
      sha256 "232f97b335ec6944dab9c1f8275b3207413dc7963cf75b51a20fe4fba16aa0d4"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "18c8ede5b4c517102556c5e2482544467467b487514868441ad1b40bb88bafd1"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "f68c97724626041027f92706bcdd95e3c71ef41600266997fd52d9b7560d4c5a"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "8cc5cc4c36e3199d4882970a23ed4651b61187c28abe3f1bc18fff87e9ee7a76"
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
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/cardinalityd"]
    end
  end
end

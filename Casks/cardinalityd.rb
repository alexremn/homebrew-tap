# Written by the release workflow of alexremn/cardinalityd. Do not edit.
cask "cardinalityd" do
  version "0.2.4"

  on_macos do
    on_arm do
      sha256 "a7560d53d0596e2427778f143e481faca963a62815260deb6c27131325ab4a9d"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "573be221d3932ad06445f3778438081f4f8d3c3b6fb664b6f08c14eb70a5997c"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "dd4239e4edbbb8732568a5cdceff021686944f2d4b78efac4c93ce0181aba2f2"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "7a6484f6c5bb5fda5bfe12ffe22ce89db32a3945ac17e4d91a0f09a659869da2"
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

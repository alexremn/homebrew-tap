# Written by the release workflow of alexremn/cardinalityd. Do not edit.
cask "cardinalityd" do
  version "0.2.5"

  on_macos do
    on_arm do
      sha256 "3c6763e5d4542ce4bd98ca7fbaa58ee0d3c91c63a707d6b28c0e68289daa4bfa"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "2feaa962ca60b7de68f6cb4944cc2a95cb1689b754c7460b11f47388d3bd2d23"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "6b9140a3db712fe14cc1566afcc673aaa4c04381b6ccd850326b2b36dd5e8755"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "8f3af8138e051ef06e7849508d30599a38131c9b7dce4913c5c81edcaa1bf1bb"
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

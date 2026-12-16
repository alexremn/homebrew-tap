# Written by the release workflow of alexremn/cardinalityd. Do not edit.
cask "cardinalityd" do
  version "0.2.3"

  on_macos do
    on_arm do
      sha256 "f97f6fad22e24eb364f6aaaff299299e27da8d8d1626394b0b6070be3d88ada2"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "e7065aa3524d78627972ac04986e0b889beb7beff4e21051ba2e86135eb9d968"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "faf7ee511b88b8726f5987565bf48936931307527b08f7bb67dc182c8d78073a"
      url "https://github.com/alexremn/cardinalityd/releases/download/v#{version}/cardinalityd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "099223c4c8b817ebb17ce5d48218777b7d3bb86b024d67247a2ac1c7b0173d32"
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

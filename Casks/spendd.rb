# Written by the release workflow of alexremn/spendd. Do not edit.
cask "spendd" do
  version "0.1.4"

  on_macos do
    on_arm do
      sha256 "cb0274da9804b26085af95ad9a0682c90af452267b922dfcd94bb6bd09b1ceb2"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "5e3e97151170cc165813fed7de810a81f9bc7690c9ed144a4d6ab741a8881311"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "590919ccb5a2f0f3c2afc122475cc937761a945cc3614caab8780e6c239e3188"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "c5d6cef483971fac5909e04e22b2d9d69cff975835108753763ac98c6cc8eabf"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_linux_amd64.tar.gz"
    end
  end

  name "spendd"
  desc "AI spend by team, service and model from OpenTelemetry GenAI telemetry"
  homepage "https://github.com/alexremn/spendd"

  livecheck do
    skip "Updated by the release workflow."
  end

  binary "spendd"

  # The binaries are not notarized.
  postflight_steps do
    on_macos do
      run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/spendd"]
    end
  end
end

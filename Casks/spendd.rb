# Written by the release workflow of alexremn/spendd. Do not edit.
cask "spendd" do
  version "0.1.3"

  on_macos do
    on_arm do
      sha256 "1516051bd217f05afccead42eee998a4089496851906289a1d5f0252afa32608"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "0366448bfc8be1e3dad6717d02da8587825aec1f48125f68fc5c0f84ea128fc7"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "26cfe4020463ded05ba81544fdc6f7ea88e6f8e50f39f228184e6875e25c1363"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "17573178123beffe9f94a9782890a39bb4a248a06bd7fcc7284a10012fca76b4"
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

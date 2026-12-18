# Written by the release workflow of alexremn/spendd. Do not edit.
cask "spendd" do
  version "0.1.6"

  on_macos do
    on_arm do
      sha256 "4d20906e92798b18bc302bbcf490d59f34683d8305e03cf9cd82a40aadf2738d"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "4fc095cd1ceb9b5e0f45c6580a220bf0cf1b57ea59617fdfc4bbf514fd50762e"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "a667ad4d32be71c80ae5b7d721fedddbbfa2a07bb0279fe12fb3533ffa9a2811"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "57be2c478351a76dc3b63b5083cf25bee021bdfde62d2ac44962fadf95463b9e"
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

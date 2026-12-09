# Written by the release workflow of alexremn/spendd. Do not edit.
cask "spendd" do
  version "0.1.2"

  on_macos do
    on_arm do
      sha256 "0d880ba55f2cb7e7c6a45573385f91e2ba147fcfdd589896662a87c6406d0cc1"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "6d27caf0cf6e171e3bd3776a85c870924eac8dbbcea271ffbc86538839c1d5c0"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "bb06eb47a4f7f06203e73783c14a45d5ee15ad5a3a4b6dc66e165358ab2e9cb8"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "06b150b32cf73945b12aced9553e422692b23b321262053d1fc729fbd7cad641"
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

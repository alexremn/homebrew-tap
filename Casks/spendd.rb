# Written by the release workflow of alexremn/spendd. Do not edit.
cask "spendd" do
  version "0.1.1"

  on_macos do
    on_arm do
      sha256 "8f420e648955d763d0e1933d000db2aa10743ab18970a3bbce8e74c6a65bd3de"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "f443eb3f286263ab724021fc9fd3b38366e91a515a53a2b4e7c4f3d39446fba6"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "bc278855bd01c7c5ea93bbebe21d8a91cd9886cd6e079cc52d7ca7597ad5c18d"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "23f0aba6fa8f5bea8cd177851ad7f01f9df413f7841a1bcb47f62b9eac422e8a"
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
  postflight do
    if OS.mac?
      system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/spendd"]
    end
  end
end

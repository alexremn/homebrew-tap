# Written by the release workflow of alexremn/spendd. Do not edit.
cask "spendd" do
  version "0.1.7"

  on_macos do
    on_arm do
      sha256 "664ce4c67c9f759392da4c194867b82506c9132f8660878d3bda6f0e2981f0dd"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "244ff9181d89125c7a85ed8a0c5ce1c2bf39e84962626b9bf94cf3248341150a"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "8bc4fd2d099d546a1857f74dd6e1c30f981d689c906e6c3a072bf3e75d6a937e"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "797d95a5196b358b8cc46a71cd79b385548bf4ca51a5ddf10c21e18743c061fe"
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

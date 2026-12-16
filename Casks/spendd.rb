# Written by the release workflow of alexremn/spendd. Do not edit.
cask "spendd" do
  version "0.1.5"

  on_macos do
    on_arm do
      sha256 "b7c70ebbca80f88b875bab06215722ae02b8aa109555b42d281722048b1d795b"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "0b32cce566a0eb75b5ddab66e1fbfd8e80950f909a354c017504269d692dc89a"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "e3078db0896f7f1b8cff05b842d6877526a29e57049b0e83fbf530599bb71e3a"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "b461dbe7e3062d4f1f66f6e223a1c901fbe18762d31cce70c3c28afa2e63ac08"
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

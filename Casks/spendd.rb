# Written by the release workflow of alexremn/spendd. Do not edit.
cask "spendd" do
  version "0.1.8"

  on_macos do
    on_arm do
      sha256 "f4f97d1f7f82c51afdab223ee509d257b859fea5891db8cba159f38be942160d"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_arm64.tar.gz"
    end
    on_intel do
      sha256 "5ff071b369c3cf71f0601c818fa72222919d70e57a750e0811a1b5d8e9e46536"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_darwin_amd64.tar.gz"
    end
  end
  on_linux do
    on_arm do
      sha256 "c8793764ddc3b62d872023df7e3b6815e853582af7ec94d37adb17eac35d7fdd"
      url "https://github.com/alexremn/spendd/releases/download/v#{version}/spendd_#{version}_linux_arm64.tar.gz"
    end
    on_intel do
      sha256 "be628c2c1f784c6d22b974d2aed4c9720849dbe1032aceb2dd4be63aeb49698a"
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

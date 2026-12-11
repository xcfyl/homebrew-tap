class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  license "MIT"
  version "0.1.16"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.16/cobo_0.1.16_darwin_arm64.tar.gz"
      sha256 "4d95246d8b29a1b29889c03b709361bfb82179d2ac0f68d7c9bb64ed4c1ccb88"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.16/cobo_0.1.16_darwin_amd64.tar.gz"
      sha256 "4d4602f28871bf2ee1c6b5ce69c7b206f1100f0aa210e182c5b8b128e25529f4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.16/cobo_0.1.16_linux_arm64.tar.gz"
      sha256 "af3498af55be7162673f0908eb32884029363332c49a1741421c1500a2a47447"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.16/cobo_0.1.16_linux_amd64.tar.gz"
      sha256 "7cab9bec2f816d1939a093a725b96965a315773572cf57e4a4e730b9ccb2aad9"
    end
  end

  def install
    bin.install "cobo", "cobod"
  end

  service do
    run [opt_bin/"cobod"]
    keep_alive true
    environment_variables PATH: std_service_path_env
    log_path var/"log/cobod.log"
    error_log_path var/"log/cobod.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cobo --version")
    assert_match version.to_s, shell_output("#{bin}/cobod -version")
  end
end

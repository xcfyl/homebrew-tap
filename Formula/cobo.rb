class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.5"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.5/cobo_0.1.5_darwin_arm64.tar.gz"
      sha256 "41fe022c54da214ffdda0f52ecdd6adcc4a50abe70a8ae61b2304eadfde98d59"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.5/cobo_0.1.5_darwin_amd64.tar.gz"
      sha256 "5ddffb15d91422c78a5d4e7a2fdb480e394f2a24c1c216337cc1f78056eb5778"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.5/cobo_0.1.5_linux_arm64.tar.gz"
      sha256 "37e467ff77a4946f347b4c05f14be71e5afbf59271a336af659e0601325fe2fb"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.5/cobo_0.1.5_linux_amd64.tar.gz"
      sha256 "14b7ea96696edcc5c50f67e6b98fa264cc206200be70d13b5c45f0f3e21a502a"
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

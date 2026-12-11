class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.10"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.10/cobo_0.1.10_darwin_arm64.tar.gz"
      sha256 "55a11a908b17565281c62db99fb74b505e6b2dcf12b7e7657da2af9afc4fc0a9"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.10/cobo_0.1.10_darwin_amd64.tar.gz"
      sha256 "3dbde8acbc836d7429e28441fb20c37506334316db7bd3b9f97ed21b910a0be4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.10/cobo_0.1.10_linux_arm64.tar.gz"
      sha256 "79091eddbeb8c692ebadfaaf8bb47942fae203f5a35da0e857d0676b25e65f06"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.10/cobo_0.1.10_linux_amd64.tar.gz"
      sha256 "044668a9f61a92a410341925613f88338e29daf723567c0125592707b0ae6974"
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

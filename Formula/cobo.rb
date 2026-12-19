class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo-releases"
  license "MIT"
  version "0.3.0"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo-releases/releases/download/v0.3.0/cobo_0.3.0_darwin_arm64.tar.gz"
      sha256 "9356224e09848bac7d074595667668670274d362e63d8c5c02102524e18b6fdb"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo-releases/releases/download/v0.3.0/cobo_0.3.0_darwin_amd64.tar.gz"
      sha256 "5927863911f283c09f366d5ed45e91a0c35951c98994e5c08693daf1a8dee137"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo-releases/releases/download/v0.3.0/cobo_0.3.0_linux_arm64.tar.gz"
      sha256 "6724c0cac5274fba5d551f812f12223e2147a04c4d4350bc4de0fe8dc5d70214"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo-releases/releases/download/v0.3.0/cobo_0.3.0_linux_amd64.tar.gz"
      sha256 "6f1bcc2739e3f7937036ccf0a5dd9632be665360286ef87ffe8b8bcf8f6a5b19"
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

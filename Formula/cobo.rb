class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.6"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.6/cobo_0.1.6_darwin_arm64.tar.gz"
      sha256 "df2ee459449e4ff79eaa8a78a2c36b75264f042d325311be12e2eb47d070e384"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.6/cobo_0.1.6_darwin_amd64.tar.gz"
      sha256 "80c4b586d5b125042f55f5d9e2d04f98e1b58cefbdc33d753b684c9c80aa4854"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.6/cobo_0.1.6_linux_arm64.tar.gz"
      sha256 "4fc41e934514cb31d399953344004e383e727f2389d5a717e775e73c5bb33bea"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.6/cobo_0.1.6_linux_amd64.tar.gz"
      sha256 "56d291f83805e8c2b7b91236493ef3afae715fbb3d7cb6c64353d2cf3c8d91be"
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

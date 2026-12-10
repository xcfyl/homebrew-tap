class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.0"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.0/cobo_0.1.0_darwin_arm64.tar.gz"
      sha256 "e157a352371d88300beb99b8de76b451287fb325cb133105cb23e491103e8ea8"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.0/cobo_0.1.0_darwin_amd64.tar.gz"
      sha256 "1cf75958d520be8bb6c7d89894d9fb69abf92343f65f1af5ce3fd1fc04b927ec"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.0/cobo_0.1.0_linux_arm64.tar.gz"
      sha256 "6988d274f21d0c41a5295732e69c8551c13deaa233cf09a64bef546d52169bbc"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.0/cobo_0.1.0_linux_amd64.tar.gz"
      sha256 "7bedc8f8dcdbad4d1ab8d602c803cdba756b2b0a5fc0fd966cdec74b8cceda46"
    end
  end

  def install
    bin.install "cobo", "cobod"
  end

  service do
    run [opt_bin/"cobod"]
    keep_alive true
    log_path var/"log/cobod.log"
    error_log_path var/"log/cobod.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cobo --version")
    assert_match version.to_s, shell_output("#{bin}/cobod -version")
  end
end

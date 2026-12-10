class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.4"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.4/cobo_0.1.4_darwin_arm64.tar.gz"
      sha256 "8d228b18b6b62d41ab8a7cfc2b9c154f2b87c2d9891db5b44c6184b680486bbc"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.4/cobo_0.1.4_darwin_amd64.tar.gz"
      sha256 "7c6e98185eb75331ec6bc4d200497b6c359fdcb2bf58621cdfecf16d0c26b848"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.4/cobo_0.1.4_linux_arm64.tar.gz"
      sha256 "c7d4b5f5e9aa462cf81dd5a957c27d302b7c4fadbd91bdf31d9237fbaf580c2a"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.4/cobo_0.1.4_linux_amd64.tar.gz"
      sha256 "e0356cf3309a631ec2ee40cf641832c7aa922e4a9d8d734ce17b3d5622dc16db"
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

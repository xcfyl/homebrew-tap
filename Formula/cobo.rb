class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.11"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.11/cobo_0.1.11_darwin_arm64.tar.gz"
      sha256 "cfd5c1907250e8951ac6007e8c35cf256043109abf822bc7b5ca8806c6bb28c5"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.11/cobo_0.1.11_darwin_amd64.tar.gz"
      sha256 "17a878b5377bb3cfa742da0ab9326ee4960184b90d2ab6ddcd66a03181de876e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.11/cobo_0.1.11_linux_arm64.tar.gz"
      sha256 "469310fc52e9add4808700015c0fbe3116cae55cde0d7d8de3db14fb7bb4a5ec"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.11/cobo_0.1.11_linux_amd64.tar.gz"
      sha256 "cd8570ab9790fb27a8e869f92ec7ec6ccdb6572ff4379385ac3056304023b231"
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

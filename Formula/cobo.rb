class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.7"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.7/cobo_0.1.7_darwin_arm64.tar.gz"
      sha256 "4b05749638c8eaa714d5819485b7fa9eb15ea96ee4883492196e7a6a668eddd4"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.7/cobo_0.1.7_darwin_amd64.tar.gz"
      sha256 "ea1b52d11434da73e492fc8c56e5655715dfa7fc4fb5c36773487ed408fe89c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.7/cobo_0.1.7_linux_arm64.tar.gz"
      sha256 "05ce0295fa525e6a1fabab2560b173851e3ccc4647e0f9a818122221bd9b15bc"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.7/cobo_0.1.7_linux_amd64.tar.gz"
      sha256 "3548db2dd1db00c834c34418ef595c424aac47ea8730d85e5dc8283ec37b89ec"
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

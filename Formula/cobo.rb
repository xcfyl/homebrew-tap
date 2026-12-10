class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.1"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.1/cobo_0.1.1_darwin_arm64.tar.gz"
      sha256 "b723b46a14a025afffa0b6a74c8f904d9795e077b0601d27823b6c14b95ed1e6"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.1/cobo_0.1.1_darwin_amd64.tar.gz"
      sha256 "7dbd9770788833618e638a140ef62c698372106781812064042f7386f2fdddfd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.1/cobo_0.1.1_linux_arm64.tar.gz"
      sha256 "225d7eceaf7f787bb1d9d16d7d14d76d5f0c2441acd1af7342339232400af1e5"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.1/cobo_0.1.1_linux_amd64.tar.gz"
      sha256 "b96c8b84bb3073eda7a5d9aefa3b30eb37abc8a9a756aa2e138ecd7db00bb5cd"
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

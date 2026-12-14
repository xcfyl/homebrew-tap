class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  license "MIT"
  version "0.1.19"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.19/cobo_0.1.19_darwin_arm64.tar.gz"
      sha256 "144b365035e149c62f8250b0dc9dc30b90013cd88c91531fe78eb74f6d5a46cc"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.19/cobo_0.1.19_darwin_amd64.tar.gz"
      sha256 "d72a8dcdf12be1ea6f97c85f99a73a6e691354e80900809bf5a03cbb761092ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.19/cobo_0.1.19_linux_arm64.tar.gz"
      sha256 "f95f96133f16d3abfbe69f707fd8d247e1202a2eb4b8b2ab7ba61635181ddc2e"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.19/cobo_0.1.19_linux_amd64.tar.gz"
      sha256 "6573384a86bbb817ec19c1434b4fc004074c4c466d880b530dc6bef244ebbfc5"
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

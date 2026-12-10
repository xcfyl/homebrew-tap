class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.3"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.3/cobo_0.1.3_darwin_arm64.tar.gz"
      sha256 "580b5d6f90e476b79e79988da644019af3d4da43a6aa6c513a6d4c3391ea9c01"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.3/cobo_0.1.3_darwin_amd64.tar.gz"
      sha256 "96982bc3e815e481513cbde3bd29d9f5e684782b8a1295d3a2fc81237c9d4049"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.3/cobo_0.1.3_linux_arm64.tar.gz"
      sha256 "496ea747e0acccab7146fb372d7fdbc6fbb3a97ac6a8ae77d5484e66cd354323"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.3/cobo_0.1.3_linux_amd64.tar.gz"
      sha256 "fd328b798817f384d59c1e49795dfa24d61a909500731d9e929c99ee79541448"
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

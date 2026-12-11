class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.9"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.9/cobo_0.1.9_darwin_arm64.tar.gz"
      sha256 "212e68b67f49ddbaa0df4b34765d56c422dc515ae9cde2a0c76a3cfa0247f87a"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.9/cobo_0.1.9_darwin_amd64.tar.gz"
      sha256 "f63b53739d9a8eaf5857367ea82a74d811e03cbc6d5d6faca5688c794731bcb1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.9/cobo_0.1.9_linux_arm64.tar.gz"
      sha256 "bbe5e08fc7e4fc2698751a801bf97e6d0705153eb51cca7458dfbe54c03b3cfe"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.9/cobo_0.1.9_linux_amd64.tar.gz"
      sha256 "4d7cfa99261a8129e418f10c2fc6c2441b25276c3b914bd5cf4067a4493730af"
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

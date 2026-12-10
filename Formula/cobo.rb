class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  version "0.1.2"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.2/cobo_0.1.2_darwin_arm64.tar.gz"
      sha256 "4611b54de8568091075e8b951159613fd348b8d2beb927ae1a095b57b7a471b3"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.2/cobo_0.1.2_darwin_amd64.tar.gz"
      sha256 "14ed774167f23338f4507fc051241eafd1ceb2e42be18d223a6e3968a7d3dab1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.2/cobo_0.1.2_linux_arm64.tar.gz"
      sha256 "c33d5d50ebc9556c087a7eff8db6345b32d667ca8ab7b93aed4fc85e4fa9886b"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.2/cobo_0.1.2_linux_amd64.tar.gz"
      sha256 "1b5f6c662dfabfbb9a648408139c6abbf1130fb6f9a8a9c34c792380667b8970"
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

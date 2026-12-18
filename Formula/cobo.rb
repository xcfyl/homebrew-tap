class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo-releases"
  license "MIT"
  version "0.2.4"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo-releases/releases/download/v0.2.4/cobo_0.2.4_darwin_arm64.tar.gz"
      sha256 "1620e79919ba54d57fcd5a9376da79dff94f4ff1b71e4f8a718d52c0a76367ba"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo-releases/releases/download/v0.2.4/cobo_0.2.4_darwin_amd64.tar.gz"
      sha256 "1d6a3e755951b945b9492d4ccb1b95086d9ad48b015f8f1ffd600828c7830c8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo-releases/releases/download/v0.2.4/cobo_0.2.4_linux_arm64.tar.gz"
      sha256 "0388a75d507749a7ede15bd790b8dac2d7e897cfacf1b6bf574d95e625307a14"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo-releases/releases/download/v0.2.4/cobo_0.2.4_linux_amd64.tar.gz"
      sha256 "ff5b889d8d3d9f438c304d4fec55517a96ccab7a3082038a36d862e816231215"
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

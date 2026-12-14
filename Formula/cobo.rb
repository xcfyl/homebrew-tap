class Cobo < Formula
  desc "Local-first personal & software engineering AI agent with a zero-flicker pure-Go TUI"
  homepage "https://github.com/xcfyl/cobo"
  license "MIT"
  version "0.1.18"

  on_macos do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.18/cobo_0.1.18_darwin_arm64.tar.gz"
      sha256 "9c16fbd293b7f8d0bcb868033e9bcef58211e02b7cd54e74194ba9da476bf4d6"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.18/cobo_0.1.18_darwin_amd64.tar.gz"
      sha256 "56ef144f6a86662c20bce5fd24d24c495b907e87e83ce6bbd3490b45ac01aa24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.18/cobo_0.1.18_linux_arm64.tar.gz"
      sha256 "c8be347da9a61ebd83febf74be7e026e0d4ff908e1c324f23870db7fe38519ee"
    end
    on_intel do
      url "https://github.com/xcfyl/cobo/releases/download/v0.1.18/cobo_0.1.18_linux_amd64.tar.gz"
      sha256 "ae7ba643cca9884df66fac9cf2c34b00c56d0875407b48b36396010e8e3ced5e"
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

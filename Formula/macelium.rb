class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.2.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.2.0/macelium_darwin_arm64.tar.gz"
    sha256 "b876435ceabcc37ee4d2b917737956a24da8802ce0f08924a5ef960dafcdbe28"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.2.0/macelium_darwin_amd64.tar.gz"
    sha256 "1d3491a1e78b155b3874e897da28d24c5b709bb30fd5e47c9146b26a436fcb7c"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "diff", "--notify"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 2.2.0", shell_output("#{bin}/macelium --version")
  end
end

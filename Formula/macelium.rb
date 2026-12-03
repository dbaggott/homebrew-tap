class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.12.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.12.0/macelium_darwin_arm64.tar.gz"
    sha256 "2597f18cdabc947afad9221497f9b5c5e55e08bd0a492d47a03ca7121186977e"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.12.0/macelium_darwin_amd64.tar.gz"
    sha256 "63440ebe85f3cf023341e55d2e84eee230ef61edf5e842020a7b087c61f16e50"
  end

  def install
    bin.install "macelium"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "plan", "--notify"]
    run_type :cron
    cron "0 9 * * *"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.12.0", shell_output("#{bin}/macelium --version")
  end
end

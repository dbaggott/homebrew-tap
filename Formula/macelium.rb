class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.28.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.28.0/macelium_darwin_arm64.tar.gz"
    sha256 "47962a3bff2f9b0789becd89700a994b53f2086f4779d5b5aa362d052d8d2e42"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.28.0/macelium_darwin_amd64.tar.gz"
    sha256 "e08200b891301cf00104f23cb6d48e4883e24c2ebacbff93abe95f5b88d2d5d5"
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
    assert_match "macelium 0.28.0", shell_output("#{bin}/macelium --version")
  end
end

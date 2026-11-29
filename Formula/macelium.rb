class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.11.2"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.11.2/macelium_darwin_arm64.tar.gz"
    sha256 "6919815084c16de456dc9d20b203a56c664177db0eb244522bc562d9af79faaf"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.11.2/macelium_darwin_amd64.tar.gz"
    sha256 "6008a37236e0e25e60e65d53ba6478f5a6bef89d09932602e947a47158f51891"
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
    assert_match "macelium 0.11.2", shell_output("#{bin}/macelium --version")
  end
end

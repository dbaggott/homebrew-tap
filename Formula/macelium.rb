class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.43.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.43.0/macelium_darwin_arm64.tar.gz"
    sha256 "70e4eb647e458274ff1713d669ffed5a21533ddac270236b565fe39895163ee0"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.43.0/macelium_darwin_amd64.tar.gz"
    sha256 "4fa3d0524a50eba6eb9dab676b3aaf3e2a3c264571f38823c407b30b5eca0535"
  end

  def install
    bin.install "macelium"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "plan", "--notify"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.43.0", shell_output("#{bin}/macelium --version")
  end
end

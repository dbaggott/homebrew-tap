class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.0.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.1/macelium_darwin_arm64.tar.gz"
    sha256 "6cfe340048cfc7e663be76ea6bb866d0bb002fe9afd529e10f819830cc1592a3"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.0.1/macelium_darwin_amd64.tar.gz"
    sha256 "024fbe8ff619f7b9f329d387ca61c01106d9d87b73cf3c556efc43bb74baede4"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
    generate_completions_from_executable(bin/"macelium", "completion")
  end

  service do
    run [opt_bin/"macelium", "scheduled-check"]
    run_type :cron
    cron "@hourly"
    run_at_load false
    environment_variables PATH: std_service_path_env
    log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium/drift.log"
  end

  test do
    assert_match "macelium 3.0.1", shell_output("#{bin}/macelium --version")
  end
end

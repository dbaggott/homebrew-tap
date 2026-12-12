class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.4.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.4.0/macelium_darwin_arm64.tar.gz"
    sha256 "29711bc6da14d05828984f1f62c44bc4d218041df97fe7cfcb5e4eb6152495c4"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.4.0/macelium_darwin_amd64.tar.gz"
    sha256 "2ae3a77d7a73235e41927ebd35da02dd233912f572630822b048035c80650e19"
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
    assert_match "macelium 2.4.0", shell_output("#{bin}/macelium --version")
  end
end

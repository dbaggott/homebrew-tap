class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.8.3"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.8.3/macelium_darwin_arm64.tar.gz"
    sha256 "ef3b0afb48a4b69610973b38ee23c27b5ca591854e825b19f7f2e29eaca282bf"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.8.3/macelium_darwin_amd64.tar.gz"
    sha256 "c8bc02032e96d5e0733c0ed834e68fb49f5cda44e34ea44e92b5b3098a46175a"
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
    assert_match "macelium 3.8.3", shell_output("#{bin}/macelium --version")
  end
end

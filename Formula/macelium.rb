class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.46.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.46.0/macelium_darwin_arm64.tar.gz"
    sha256 "ebdc52d867351b87b8ece281bfd06bfe12b6f384fb77436bc0c12f57929c6652"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.46.0/macelium_darwin_amd64.tar.gz"
    sha256 "084a4a0428ae4c989969c2de4edef3e643d099d32e9c65276c067f61cada0eae"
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
    assert_match "macelium 0.46.0", shell_output("#{bin}/macelium --version")
  end
end

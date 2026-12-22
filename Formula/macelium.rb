class Macelium < Formula
  desc "Set up a machine from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.10.3"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.10.3/macelium_darwin_arm64.tar.gz"
    sha256 "dbbb682c3181226e98178896b0a067f4ff71e2d08a3bf4d10ddc8b2845a973a0"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.10.3/macelium_darwin_amd64.tar.gz"
    sha256 "77211f19a617bfa099e49df5466fa526fd9422fdf848a630fb69773f06c394a2"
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
    assert_match "macelium 3.10.3", shell_output("#{bin}/macelium --version")
  end
end

class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.82.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.82.1/macelium_darwin_arm64.tar.gz"
    sha256 "1243ca2f1af9431101e431c54e4ff04a599c1baeb612220c574a6e5b2b4cb72d"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.82.1/macelium_darwin_amd64.tar.gz"
    sha256 "820f9d0a95ac6e0df3d91b97e44db0178926fd3e89abd85691abe67a136b54e9"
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
    assert_match "macelium 0.82.1", shell_output("#{bin}/macelium --version")
  end
end

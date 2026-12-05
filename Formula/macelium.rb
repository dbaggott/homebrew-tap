class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.31.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.31.0/macelium_darwin_arm64.tar.gz"
    sha256 "43a07b2fb45b8a1344f182515651c43fa935035c58c700cd90fe46c1764f37a8"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.31.0/macelium_darwin_amd64.tar.gz"
    sha256 "6c9a83990980a1081609ca88a88702c5396faa9064add550ca646cfdf5f3d92f"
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
    assert_match "macelium 0.31.0", shell_output("#{bin}/macelium --version")
  end
end

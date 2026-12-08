class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.59.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.59.0/macelium_darwin_arm64.tar.gz"
    sha256 "40ea97e42434343135c1cd6b22e5f38f2e482da368c9d9850461c6e5ce1000f7"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.59.0/macelium_darwin_amd64.tar.gz"
    sha256 "4f57518ddac859ddf21cbd3f5b3eb9ef5d0f85b765a405cb49b9cc9f489a4cda"
  end

  def install
    bin.install "macelium"
    prefix.install "Macelium.app"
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
    assert_match "macelium 0.59.0", shell_output("#{bin}/macelium --version")
  end
end

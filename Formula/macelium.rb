class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.4.3"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.4.3/macelium_darwin_arm64.tar.gz"
    sha256 "c463cd33d4dfd637014b6c365cd39687d82e2bfb3efc6a73299f61c484e09c84"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.4.3/macelium_darwin_amd64.tar.gz"
    sha256 "879cceb1131bb4d2334d91f7fb184b0193b16c549307efe0a0935a4d47ea7205"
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
    assert_match "macelium 3.4.3", shell_output("#{bin}/macelium --version")
  end
end

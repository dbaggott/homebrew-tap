class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.5.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.5.0/macelium_darwin_arm64.tar.gz"
    sha256 "a38e2fcc609aceb6b2d667e7889b228ce3c33ea440ec4053a61d700a7682a485"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.5.0/macelium_darwin_amd64.tar.gz"
    sha256 "77a57da4c40eef68ea91712eca04afc9a955e71384c14fb263ec0bbdec596bd5"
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
    assert_match "macelium 2.5.0", shell_output("#{bin}/macelium --version")
  end
end

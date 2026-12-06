class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.35.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.35.0/macelium_darwin_arm64.tar.gz"
    sha256 "12444d802956e476492870c7a6107fdc758545fa851c0cb10fd97e724ad886a7"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.35.0/macelium_darwin_amd64.tar.gz"
    sha256 "fa40dab825a90287872c4e243f35f00d74b29e84f6f5e602899dc0adce62c37b"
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
    assert_match "macelium 0.35.0", shell_output("#{bin}/macelium --version")
  end
end

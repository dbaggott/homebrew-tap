class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "1.0.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v1.0.0/macelium_darwin_arm64.tar.gz"
    sha256 "d053e7c40dafa3f7592d98edd8d6ab76de1d336a15f7fff6143205397a20dba0"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v1.0.0/macelium_darwin_amd64.tar.gz"
    sha256 "2599242e6003444e618670cd5898947c1fee63a8780893c5ff497d216ef29fbd"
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
    assert_match "macelium 1.0.0", shell_output("#{bin}/macelium --version")
  end
end

class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.3.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.3.0/macelium_darwin_arm64.tar.gz"
    sha256 "6ed4ab7a0be62d46c089b148ef9d29325214b286f2e11eed73fb4200b4c353b8"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.3.0/macelium_darwin_amd64.tar.gz"
    sha256 "e3e1fcbd03a25707189c18cd80f3e2c8d61fc52753d746f414483abea6f130a0"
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
    assert_match "macelium 2.3.0", shell_output("#{bin}/macelium --version")
  end
end

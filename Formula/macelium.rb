class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.81.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.81.0/macelium_darwin_arm64.tar.gz"
    sha256 "c65efc5eee52eaf0d9a451a2c4fc78a0d8dff29cfd5a3d38b7143d181907f129"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.81.0/macelium_darwin_amd64.tar.gz"
    sha256 "955ceba19736504d3c22b3ff7ad63ba83b12b46f8a99f6d6089ec0a26281c814"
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
    assert_match "macelium 0.81.0", shell_output("#{bin}/macelium --version")
  end
end

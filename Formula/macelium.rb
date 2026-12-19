class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "3.8.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v3.8.1/macelium_darwin_arm64.tar.gz"
    sha256 "c6b4f3987e8467dce538eeae6a70a2debef573878393ee0e77375a41ee9d9ec3"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v3.8.1/macelium_darwin_amd64.tar.gz"
    sha256 "88ebefc87e6a61b0e5f570addc1a36ac36f9b206deec912db313880ed5b32e6a"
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
    assert_match "macelium 3.8.1", shell_output("#{bin}/macelium --version")
  end
end

class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.1.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.1.0/macelium_darwin_arm64.tar.gz"
    sha256 "9e387157c3e7cf2072e2e6a567dcbd69077f0dc1a7c20f4b389ba199aee57422"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.1.0/macelium_darwin_amd64.tar.gz"
    sha256 "068ee9741b337d2935cb98c9d091078bd7a42b8e39bb258c29666cdb21b7cd2d"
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
    assert_match "macelium 2.1.0", shell_output("#{bin}/macelium --version")
  end
end

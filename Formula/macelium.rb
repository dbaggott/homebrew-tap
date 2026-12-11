class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.82.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.82.0/macelium_darwin_arm64.tar.gz"
    sha256 "b6699a272ea860da1f0ad9ba1d5f4cdd584ddd13a98158e85fc546bfb3dbce0d"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.82.0/macelium_darwin_amd64.tar.gz"
    sha256 "a31074d234d235e80d9158bbbc18ccf1cd3ba9e0628be388a05cc839fc3486a3"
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
    assert_match "macelium 0.82.0", shell_output("#{bin}/macelium --version")
  end
end

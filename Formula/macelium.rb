class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.6.2"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.6.2/macelium_darwin_arm64.tar.gz"
    sha256 "e1ac8409d5a98920cd3c083e6eefb48914d36a320a42e08248c71bedbac448e3"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.6.2/macelium_darwin_amd64.tar.gz"
    sha256 "54ddd933afb40fa3d6ef9cb786186eee529dc75ea5dc30a612efdb4c6abb795b"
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
    assert_match "macelium 2.6.2", shell_output("#{bin}/macelium --version")
  end
end

class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.61.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "gitleaks"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.61.0/macelium_darwin_arm64.tar.gz"
    sha256 "ccd5130c2a2258aa43accf560f2940b5983db97c80adb095701b2235277d7418"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.61.0/macelium_darwin_amd64.tar.gz"
    sha256 "fb4f3b622d3d294d5cd9ad350838ae14f083910cd65d0d56a562f8ae7c996620"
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
    log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
    error_log_path "#{Dir.home}/Library/Logs/macelium-drift.log"
  end

  test do
    assert_match "macelium 0.61.0", shell_output("#{bin}/macelium --version")
  end
end

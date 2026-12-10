class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.76.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.76.0/macelium_darwin_arm64.tar.gz"
    sha256 "f20c2e2226e8f370411e1899907995d5eb3b70e1735b5717cc11c5415421c717"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.76.0/macelium_darwin_amd64.tar.gz"
    sha256 "b0532c3e0c37fe5bcd3819df20a974837b3dd254e42de1f3d8c0a29854cfb6fe"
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
    assert_match "macelium 0.76.0", shell_output("#{bin}/macelium --version")
  end
end

class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "2.1.1"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v2.1.1/macelium_darwin_arm64.tar.gz"
    sha256 "bcbf021fd158fbee57f32e7b95d826443ebba41747dc1018d0f2c40be42c006b"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v2.1.1/macelium_darwin_amd64.tar.gz"
    sha256 "2186db30d979253dcf8ae847a8de129573566ef08b3b7e2be4adaea763529ca2"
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
    assert_match "macelium 2.1.1", shell_output("#{bin}/macelium --version")
  end
end

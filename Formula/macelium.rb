class Macelium < Formula
  desc "Set up a Mac from a state repo and keep it there"
  homepage "https://github.com/dbaggott/macelium"
  version "0.79.0"
  license "MIT"

  depends_on :macos
  depends_on "chezmoi"
  depends_on "gh"
  depends_on "mise"

  on_arm do
    url "https://github.com/dbaggott/macelium/releases/download/v0.79.0/macelium_darwin_arm64.tar.gz"
    sha256 "9adbd6c95a8dceb015c81bb8101847e1ba38b89698210c18b1556fe93c2f2211"
  end
  on_intel do
    url "https://github.com/dbaggott/macelium/releases/download/v0.79.0/macelium_darwin_amd64.tar.gz"
    sha256 "37322fbdfb4c31b374f7f9105fe146475d24848d1b20ca7f1df7a1a2d01e719b"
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
    assert_match "macelium 0.79.0", shell_output("#{bin}/macelium --version")
  end
end

class RumuNightly < Formula
  desc "Small, calm AI agent with a good memory (nightly build)"
  homepage "https://github.com/sjfhsjfh/rumu"
  version "0.1.0-nightly.202612070321"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sjfhsjfh/rumu/releases/download/nightly/rumu-aarch64-apple-darwin.tar.gz"
      sha256 "629f68c6bfc3fbbb6f726e87b5a14d921e934871396bb8f754365c1a3789bac9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sjfhsjfh/rumu/releases/download/nightly/rumu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7acba9710d9a161bd1cb5b093256dbb8b37efd6d35c0cb84a3e35acb0e2724d0"
    end
    on_arm do
      url "https://github.com/sjfhsjfh/rumu/releases/download/nightly/rumu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "25d8c9115bf1d2d698d85a759ae65846dee9128af017a7e43dbfbcedcbe3f249"
    end
  end

  def install
    bin.install "rumu"
  end

  service do
    run [opt_bin/"rumu"]
    keep_alive true
    working_dir Dir.home
    process_type :interactive
    # TODO: Remove RUMU_HOME override once Mivik/rumu#15 is merged.
    if OS.mac?
      environment_variables PATH: std_service_path_env,
                            RUMU_HOME: "#{Dir.home}/Library/Application Support/rumu"
    else
      environment_variables PATH: std_service_path_env
    end
    log_path var/"log/rumu.log"
    error_log_path var/"log/rumu.log"
  end

  test do
    assert_match "rumu ", shell_output("#{bin}/rumu --version")
  end
end

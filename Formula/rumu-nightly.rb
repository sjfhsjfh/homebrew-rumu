class RumuNightly < Formula
  desc "Small, calm AI agent with a good memory (nightly build)"
  homepage "https://github.com/sjfhsjfh/rumu"
  version "0.1.0-nightly.202612070316"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/sjfhsjfh/rumu/releases/download/nightly/rumu-aarch64-apple-darwin.tar.gz"
      sha256 "dc0735d3b3286e2df6b945eee542ccd194f6f7191c73f6973830a5cd29c69148"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sjfhsjfh/rumu/releases/download/nightly/rumu-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cce555ca7a47ba7b5e918815facade327724eb0bdfa003c2eacd4b04d05a8006"
    end
    on_arm do
      url "https://github.com/sjfhsjfh/rumu/releases/download/nightly/rumu-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "97316324814e665b5269e9f859bebc01214a98022a669f8a2dc2ffa4c6b9a400"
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
    environment_variables PATH: std_service_path_env
    log_path var/"log/rumu.log"
    error_log_path var/"log/rumu.log"
  end

  test do
    assert_match "rumu ", shell_output("#{bin}/rumu --version")
  end
end

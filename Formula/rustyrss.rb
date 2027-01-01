class Rustyrss < Formula
  desc "Self-hosted RSS server with REST, WebSocket and MCP, plus a terminal reader"
  homepage "https://github.com/jeffabailey/homebrew-tap"
  url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.3.1/rustyrss-0.3.1-macos-arm64.tar.gz"
  version "0.3.1"
  sha256 "248d688aad8686569df878a85e7e8cfddf0f8ee03b2ff517cec3ed4452261ef8"
  license "Apache-2.0"

  # The source repository is private. This tap publishes the binaries as
  # releases of its own, built from rustyrss commit c10a364.
  depends_on arch: :arm64

  on_linux do
    on_arm do
      url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.3.1/rustyrss-0.3.1-linux-arm64.tar.gz"
      sha256 "cfcc65051fb01ca7f78e9e030ff670883e332ecc6365f2055602007fd6fe1325"
    end
  end

  def install
    bin.install "rustyrss-server", "rustyrss-tui"
  end

  service do
    run [opt_bin/"rustyrss-server", "--restart-on-upgrade"]
    keep_alive true
    log_path var/"log/rustyrss-server.log"
    error_log_path var/"log/rustyrss-server.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyrss-tui --version")
    assert_path_exists bin/"rustyrss-server"
  end
end

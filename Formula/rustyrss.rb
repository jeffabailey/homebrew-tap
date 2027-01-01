class Rustyrss < Formula
  desc "Self-hosted RSS server with REST, WebSocket and MCP, plus a terminal reader"
  homepage "https://github.com/jeffabailey/homebrew-tap"
  url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.3.2/rustyrss-0.3.2-macos-arm64.tar.gz"
  version "0.3.2"
  sha256 "f62561962b79b41b41e320b8f1e5681a5789ecfc7df21274b5cf073b16953427"
  license "Apache-2.0"

  # The source repository is private. This tap publishes the binaries as
  # releases of its own, built from rustyrss commit 4615539.
  depends_on arch: :arm64

  on_linux do
    on_arm do
      url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.3.2/rustyrss-0.3.2-linux-arm64.tar.gz"
      sha256 "b01fa8d20ec8bd489b4fd5beb47ac2bcc527d812130830f496b8649cdb4afba0"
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

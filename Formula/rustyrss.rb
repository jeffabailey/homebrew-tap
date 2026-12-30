class Rustyrss < Formula
  desc "Self-hosted RSS server with REST, WebSocket and MCP, plus a terminal reader"
  homepage "https://github.com/jeffabailey/homebrew-tap"
  url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.2.1/rustyrss-0.2.1-macos-arm64.tar.gz"
  version "0.2.1"
  sha256 "7a1509d88e9e3dc3e92a7d24c6d26b299c2a12b06545259614809fb775bf29f6"
  license "Apache-2.0"

  # The source repository is private. This tap publishes the binaries as
  # releases of its own, built from rustyrss commit 6fc1e07.
  depends_on arch: :arm64

  on_linux do
    on_arm do
      url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.2.1/rustyrss-0.2.1-linux-arm64.tar.gz"
      sha256 "9959573a1f53d901ee3ad7889d9b5a82a4d0d09f3d5998db3f79423010dc2536"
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

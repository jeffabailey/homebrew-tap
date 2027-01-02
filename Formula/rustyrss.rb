class Rustyrss < Formula
  desc "Self-hosted RSS server with REST, WebSocket and MCP, plus a terminal reader"
  homepage "https://github.com/jeffabailey/homebrew-tap"
  url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.6.0/rustyrss-0.6.0-macos-arm64.tar.gz"
  version "0.6.0"
  sha256 "c62cf516472174e8d05924156a697513983fb8edca8f0376ed29d795d83488c6"
  license "Apache-2.0"

  # The source repository is private. This tap publishes the binaries as
  # releases of its own, built from rustyrss commit a349bae.
  depends_on arch: :arm64

  on_linux do
    on_arm do
      url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.6.0/rustyrss-0.6.0-linux-arm64.tar.gz"
      sha256 "90690f2a370a3753ed337f861b4bd3f8bde81301c77709c1194dbe53651a0ecb"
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

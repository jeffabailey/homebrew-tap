class Rustyrss < Formula
  desc "Self-hosted RSS server with REST, WebSocket and MCP, plus a terminal reader"
  homepage "https://github.com/jeffabailey/homebrew-tap"
  url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.2.2/rustyrss-0.2.2-macos-arm64.tar.gz"
  version "0.2.2"
  sha256 "dbdcb393e6ea4d6ea95e33fafdae535c43edacb87bc43a3e353175d5a364cf5b"
  license "Apache-2.0"

  # The source repository is private. This tap publishes the binaries as
  # releases of its own, built from rustyrss commit 1192e05.
  depends_on arch: :arm64

  on_linux do
    on_arm do
      url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.2.2/rustyrss-0.2.2-linux-arm64.tar.gz"
      sha256 "ffef656fd9ce725d9d1484728e6eca77b5d857447ebc8aed668430a0ad4a030c"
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

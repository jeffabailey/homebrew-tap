class Rustyrss < Formula
  desc "Self-hosted RSS server with REST, WebSocket and MCP, plus a terminal reader"
  homepage "https://github.com/jeffabailey/homebrew-tap"
  url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.2.0/rustyrss-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "e64c12896fc9230d90af42221c28b6efe86d441a6d3e9b6069de28704bdf9dcd"
  license "Apache-2.0"

  # The source repository is private. This tap publishes the binaries as
  # releases of its own, built from rustyrss commit 2019ac7.
  depends_on arch: :arm64

  on_linux do
    on_arm do
      url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.2.0/rustyrss-0.2.0-linux-arm64.tar.gz"
      sha256 "228c9cf6ca93af00efd0638f0a2106a057fa8d520923758cba1668eadefb3eff"
    end
  end

  def install
    bin.install "rustyrss-server", "rustyrss-tui"
  end

  service do
    run opt_bin/"rustyrss-server"
    keep_alive true
    log_path var/"log/rustyrss-server.log"
    error_log_path var/"log/rustyrss-server.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyrss-tui --version")
    assert_path_exists bin/"rustyrss-server"
  end
end

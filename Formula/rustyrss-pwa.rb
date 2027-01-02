class RustyrssPwa < Formula
  desc "Phone web app for a rustyrss server"
  homepage "https://github.com/jeffabailey/homebrew-tap"
  url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.6.0/rustyrss-0.6.0-macos-arm64.tar.gz"
  version "0.6.0"
  sha256 "c62cf516472174e8d05924156a697513983fb8edca8f0376ed29d795d83488c6"
  license "Apache-2.0"

  # The source repository is private. This formula uses the same archives as
  # the rustyrss formula, built from rustyrss commit a349bae.
  depends_on arch: :arm64

  on_linux do
    on_arm do
      url "https://github.com/jeffabailey/homebrew-tap/releases/download/rustyrss-0.6.0/rustyrss-0.6.0-linux-arm64.tar.gz"
      sha256 "90690f2a370a3753ed337f861b4bd3f8bde81301c77709c1194dbe53651a0ecb"
    end
  end

  def install
    bin.install "rustyrss-pwa"
  end

  def caveats
    <<~EOS
      The app listens on http://127.0.0.1:8088 and asks for no password.
      To open it on a phone in your tailnet:
        tailscale serve --bg --https=8088 8088
      Do not use "tailscale funnel": it opens your library to the internet.
    EOS
  end

  service do
    run [opt_bin/"rustyrss-pwa", "--restart-on-upgrade"]
    keep_alive true
    log_path var/"log/rustyrss-pwa.log"
    error_log_path var/"log/rustyrss-pwa.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rustyrss-pwa --version")
  end
end

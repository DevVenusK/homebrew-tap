class Codemon < Formula
  desc "Menu-bar pet that shows your Claude Code session status"
  homepage "https://github.com/DevVenusK/Codemon"
  url "https://github.com/DevVenusK/homebrew-tap/releases/download/codemon-1.0.0/codemon-1.0.0-macos-universal.tar.gz"
  sha256 "20c44d24ac8671ac7f652d73d27686b105f45e824393e9ef603c4926d5382fa2"
  version "1.0.0"
  depends_on :macos

  def install
    bin.install "codemon"
  end

  service do
    run [opt_bin/"codemon"]
    keep_alive true
    log_path var/"log/codemon.log"
    error_log_path var/"log/codemon.log"
  end

  def caveats
    <<~EOS
      Codemon is a menu-bar app. Launch it now with:
        codemon
      Or have it start at login:
        brew services start codemon
    EOS
  end

  test do
    assert_predicate bin/"codemon", :executable?
  end
end

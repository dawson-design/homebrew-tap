class RexBots < Formula
  desc "Bots that give Claude a prompt on a schedule in Rex"
  homepage "https://github.com/dawson-design/rex-mods"
  version "1.1.1"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-bots-v1.1.1/rex-bots-1.1.1-arm64.tar.gz"
      sha256 "05954a9c66e881c85cc265b8942b2fa2c6cf1e5871c5eaf07cd2fc0804c2a8f5"
    end
    on_intel do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-bots-v1.1.1/rex-bots-1.1.1-x86_64.tar.gz"
      sha256 "8093b4dd8ac35fb49ff9fc064a00f45a2b8bfc152179809e2c3e493c3e325faf"
    end
  end

  def install
    bin.install "rex-bots"
  end

  test do
    assert_equal "rex-bots #{version}\n", shell_output("#{bin}/rex-bots --version")
    ENV.delete "REX_BLOCK"
    assert_match "only works in a Rex terminal", shell_output("#{bin}/rex-bots 2>&1", 1)
  end
end

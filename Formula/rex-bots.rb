class RexBots < Formula
  desc "Bots that give Claude a prompt on a schedule in Rex"
  homepage "https://github.com/dawson-design/rex-mods"
  version "1.0.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-bots-v1.0.0/rex-bots-1.0.0-arm64.tar.gz"
      sha256 "61ebcfe45fbe49b7a80b0d98ca9b0612389789a75113dc2b385dc79409c3d1ef"
    end
    on_intel do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-bots-v1.0.0/rex-bots-1.0.0-x86_64.tar.gz"
      sha256 "6221ee3c4032966dde01fc5d5deb1f9c79dbc93d2b03f91632ec22e27a06c795"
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

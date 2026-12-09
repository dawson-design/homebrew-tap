class RexBots < Formula
  desc "Bots that give Claude a prompt on a schedule in Rex"
  homepage "https://github.com/dawson-design/rex-mods"
  version "1.1.0"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-bots-v1.1.0/rex-bots-1.1.0-arm64.tar.gz"
      sha256 "e66c6f3d75815b9ed4f9f27262c6d0dbc5bb9ade1d2822713cab71b536348a05"
    end
    on_intel do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-bots-v1.1.0/rex-bots-1.1.0-x86_64.tar.gz"
      sha256 "836a1ad158e1f20b176bd18ac570f69a925e3b9fb528fad8b473b6ba7cc79b0e"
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

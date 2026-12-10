class RexPrs < Formula
  desc "List of your GitHub PRs for a Rex tab"
  homepage "https://github.com/dawson-design/rex-mods"
  version "2.3.0"
  license "MIT"

  depends_on "gh"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-prs-v2.3.0/rex-prs-2.3.0-arm64.tar.gz"
      sha256 "25d454d52bf7b94c20f42631aceafb43eb59f7f6ec59974b79766b8a24f9752c"
    end
    on_intel do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-prs-v2.3.0/rex-prs-2.3.0-x86_64.tar.gz"
      sha256 "91748a9e2e7b5460b9b2362278d1a446fa48a355a9a32b08fb328d318394fe5e"
    end
  end

  def install
    bin.install "rex-prs"
  end

  test do
    assert_equal "rex-prs #{version}\n", shell_output("#{bin}/rex-prs --version")
    (testpath/".config/rex-prs/settings.json").write '{ "host": "not a host" }'
    assert_match "must be a host name", shell_output("#{bin}/rex-prs 2>&1", 1)
  end
end

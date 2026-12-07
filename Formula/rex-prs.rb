class RexPrs < Formula
  desc "List of your GitHub PRs for a Rex tab"
  homepage "https://github.com/dawson-design/rex-mods"
  version "2.0.0"
  license "MIT"

  depends_on "gh"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-prs-v2.0.0/rex-prs-2.0.0-arm64.tar.gz"
      sha256 "b02cae5378c56d160c0e519155ccefa47f5f6ab55f36e174920d1ac65408c95d"
    end
    on_intel do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-prs-v2.0.0/rex-prs-2.0.0-x86_64.tar.gz"
      sha256 "483d90fcdf6f08d569da4dd4e5682789d6d52931391f7b0cdc7f97db02d7101e"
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

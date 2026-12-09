class RexPrs < Formula
  desc "List of your GitHub PRs for a Rex tab"
  homepage "https://github.com/dawson-design/rex-mods"
  version "2.1.0"
  license "MIT"

  depends_on "gh"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-prs-v2.1.0/rex-prs-2.1.0-arm64.tar.gz"
      sha256 "d2d2a62460f753b19d402d0717060bb207335d3ede00734fc5032abce449df2b"
    end
    on_intel do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-prs-v2.1.0/rex-prs-2.1.0-x86_64.tar.gz"
      sha256 "40338145fb5d37150d30a96e5f8c6f138f39e625fe6815ab9447b826f40a30f4"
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

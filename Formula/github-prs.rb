class GithubPrs < Formula
  desc "List of your GitHub PRs for a Rex tab"
  homepage "https://github.com/dawson-design/rex-mods"
  version "1.0.0"
  license "MIT"

  depends_on "gh"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dawson-design/rex-mods/releases/download/github-prs-v1.0.0/github-prs-1.0.0-arm64.tar.gz"
      sha256 "bb541095ab2760f42261ebf57523236b6413fb4f10de3b16b4f2612d8e66dfbf"
    end
    on_intel do
      url "https://github.com/dawson-design/rex-mods/releases/download/github-prs-v1.0.0/github-prs-1.0.0-x86_64.tar.gz"
      sha256 "f5efbe7e3568abe7869a922172f3d4733afeb8261916c98955480432795c7bba"
    end
  end

  def install
    bin.install "github-prs"
  end

  test do
    assert_equal "github-prs #{version}\n", shell_output("#{bin}/github-prs --version")
    (testpath/".config/github-prs/settings.json").write '{ "host": "not a host" }'
    assert_match "must be a host name", shell_output("#{bin}/github-prs 2>&1", 1)
  end
end

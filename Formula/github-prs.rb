class GithubPrs < Formula
  desc "List of your GitHub PRs for a Rex tab"
  homepage "https://github.com/dawson-design/rex-mods"
  version "0.1.0"
  license "MIT"

  depends_on "gh"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dawson-design/rex-mods/releases/download/github-prs-v0.1.0/github-prs-0.1.0-arm64.tar.gz"
      sha256 "76f289daacc5800bf8374a6a116e9f092e236b9772f2eb70f16ff67d192cf544"
    end
    on_intel do
      url "https://github.com/dawson-design/rex-mods/releases/download/github-prs-v0.1.0/github-prs-0.1.0-x86_64.tar.gz"
      sha256 "ffe79c29d10f742dc5344c4304b36a43c97cbd5538004cb59b83bff1fcdc5dd0"
    end
  end

  def install
    bin.install "github-prs"
  end

  test do
    (testpath/".config/github-prs/settings.json").write '{ "host": "not a host" }'
    assert_match "must be a host name", shell_output("#{bin}/github-prs 2>&1", 1)
  end
end

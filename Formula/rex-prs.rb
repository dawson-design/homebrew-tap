class RexPrs < Formula
  desc "List of your GitHub PRs for a Rex tab"
  homepage "https://github.com/dawson-design/rex-mods"
  version "2.2.0"
  license "MIT"

  depends_on "gh"
  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-prs-v2.2.0/rex-prs-2.2.0-arm64.tar.gz"
      sha256 "e0af79017ecfdad472c380007d77fc997519e3c7606d849684dba7f6813795d5"
    end
    on_intel do
      url "https://github.com/dawson-design/rex-mods/releases/download/rex-prs-v2.2.0/rex-prs-2.2.0-x86_64.tar.gz"
      sha256 "7009c8370949ada5a683bc6040b39e4cc7e9bbe59cc442ecce7c193defcebf06"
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

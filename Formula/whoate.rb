class Whoate < Formula
  desc "Show which session, pane or app owns the processes eating memory and CPU"
  homepage "https://whoate.dev/"
  url "https://github.com/ZhenningLang/whoate/releases/download/v0.1.2/whoate-v0.1.2-aarch64-apple-darwin.tar.gz"
  sha256 "c49bdabba760bfc6bf6c68909860fb874ede0daeaa3ab3c061809b5a015cc172"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    bin.install "whoate"
    pkgshare.install "schema/whoate-v1.schema.json"
    (pkgshare/"skills/whoate").install "skills/whoate/SKILL.md"
  end

  test do
    assert_match "whoate #{version}", shell_output("#{bin}/whoate --version")
    assert_match "claude.mcp", shell_output("#{bin}/whoate insights --list")
  end
end

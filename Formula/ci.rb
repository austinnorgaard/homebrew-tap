class Ci < Formula
  desc "Version control, pull requests, checks and CI in one command (no git underneath)"
  homepage "https://ci.austinnorgaard.com"
  url "https://ci.austinnorgaard.com/dl/ci-0.2.1.pyz"
  version "0.2.1"
  sha256 "81f3a0fa3c8c91117e72c92cd21e61e10575e9e6343a3afe3c0f71368e3d195d"
  license "MIT"

  depends_on "python@3"

  resource "ui" do
    url "https://ci.austinnorgaard.com/dl/ci-ui-0.2.1.pyz"
    sha256 "d53564fca1ec51fe67921066c2df02f166bee989ffda92a87d09c6e17f5b059a"
  end

  def install
    libexec.install "ci-0.2.1.pyz" => "ci.pyz"
    resource("ui").stage { libexec.install "ci-ui-0.2.1.pyz" => "ci-ui.pyz" }
    (bin/"ci").write <<~EOS
      #!/bin/sh
      CI_UI_PYZ="#{libexec}/ci-ui.pyz" exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/ci.pyz" "$@"
    EOS
  end

  test do
    assert_match "ci 0.2.1", shell_output("#{bin}/ci version")
  end
end

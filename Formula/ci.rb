class Ci < Formula
  desc "Version control, pull requests, checks and CI in one command (no git underneath)"
  homepage "https://ci.austinnorgaard.com"
  url "https://ci.austinnorgaard.com/dl/ci-0.4.1.pyz"
  version "0.4.1"
  sha256 "a10de3bb9500f3413eeab3eb60ef1d0ec2c15770ff53d65dce8b162da5655d83"
  license "MIT"

  depends_on "python@3"

  resource "ui" do
    url "https://ci.austinnorgaard.com/dl/ci-ui-0.4.1.pyz"
    sha256 "3abd164dd56ab8cca5ec9514e70e3e58456964c96447ea835b6973d0b1c01c52"
  end

  def install
    libexec.install "ci-0.4.1.pyz" => "ci.pyz"
    resource("ui").stage { libexec.install "ci-ui-0.4.1.pyz" => "ci-ui.pyz" }
    (bin/"ci").write <<~EOS
      #!/bin/sh
      CI_UI_PYZ="#{libexec}/ci-ui.pyz" exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/ci.pyz" "$@"
    EOS
  end

  test do
    assert_match "ci 0.4.1", shell_output("#{bin}/ci version")
  end
end

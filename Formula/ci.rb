class Ci < Formula
  desc "Version control, pull requests, checks and CI in one command (no git underneath)"
  homepage "https://ci.austinnorgaard.com"
  url "https://ci.austinnorgaard.com/dl/ci-0.4.2.pyz"
  version "0.4.2"
  sha256 "67d215f27b90a0ead276afb0f7ce980fccd307fa47910db1cd825135ff0132f5"
  license "MIT"

  depends_on "python@3"

  resource "ui" do
    url "https://ci.austinnorgaard.com/dl/ci-ui-0.4.2.pyz"
    sha256 "6550275135421eb9d50e3f1c7732388325e051c41c39b7d60dde4b210fc7b82c"
  end

  def install
    libexec.install "ci-0.4.2.pyz" => "ci.pyz"
    resource("ui").stage { libexec.install "ci-ui-0.4.2.pyz" => "ci-ui.pyz" }
    (bin/"ci").write <<~EOS
      #!/bin/sh
      CI_UI_PYZ="#{libexec}/ci-ui.pyz" exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/ci.pyz" "$@"
    EOS
  end

  test do
    assert_match "ci 0.4.2", shell_output("#{bin}/ci version")
  end
end

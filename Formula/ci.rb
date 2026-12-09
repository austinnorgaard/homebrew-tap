class Ci < Formula
  desc "Version control, pull requests, checks and CI in one command (no git underneath)"
  homepage "https://ci.austinnorgaard.com"
  url "https://ci.austinnorgaard.com/dl/ci-0.4.0.pyz"
  version "0.4.0"
  sha256 "6371241921566bccdca5c3920cdc66c133f96793fe8d17edeca665cba7655bae"
  license "MIT"

  depends_on "python@3"

  resource "ui" do
    url "https://ci.austinnorgaard.com/dl/ci-ui-0.4.0.pyz"
    sha256 "f4b8aa36ad64f15c5d99fa2e27cdd659606c065d46790cf9232f905558d75e10"
  end

  def install
    libexec.install "ci-0.4.0.pyz" => "ci.pyz"
    resource("ui").stage { libexec.install "ci-ui-0.4.0.pyz" => "ci-ui.pyz" }
    (bin/"ci").write <<~EOS
      #!/bin/sh
      CI_UI_PYZ="#{libexec}/ci-ui.pyz" exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/ci.pyz" "$@"
    EOS
  end

  test do
    assert_match "ci 0.4.0", shell_output("#{bin}/ci version")
  end
end

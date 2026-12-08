class Ci < Formula
  desc "Version control, pull requests, checks and CI in one command (no git underneath)"
  homepage "https://ci.austinnorgaard.com"
  url "https://ci.austinnorgaard.com/dl/ci-0.2.2.pyz"
  version "0.2.2"
  sha256 "ca762fc08af39035d94abd026dc21308fda22c46b55649bec8f61e78cfaebd62"
  license "MIT"

  depends_on "python@3"

  resource "ui" do
    url "https://ci.austinnorgaard.com/dl/ci-ui-0.2.2.pyz"
    sha256 "74a38c96cbd12b74529a9a0225981a2304f5d9e8be6635065e2f6b81630346d8"
  end

  def install
    libexec.install "ci-0.2.2.pyz" => "ci.pyz"
    resource("ui").stage { libexec.install "ci-ui-0.2.2.pyz" => "ci-ui.pyz" }
    (bin/"ci").write <<~EOS
      #!/bin/sh
      CI_UI_PYZ="#{libexec}/ci-ui.pyz" exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/ci.pyz" "$@"
    EOS
  end

  test do
    assert_match "ci 0.2.2", shell_output("#{bin}/ci version")
  end
end

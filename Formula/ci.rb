class Ci < Formula
  desc "Version control, pull requests, checks and CI in one command (no git underneath)"
  homepage "https://ci.austinnorgaard.com"
  url "https://ci.austinnorgaard.com/dl/ci-0.3.0.pyz"
  version "0.3.0"
  sha256 "732f0494f77df7746f1a23a3f562f108f5fb2c7f8f4bd408d8b801e5f29b549b"
  license "MIT"

  depends_on "python@3"

  resource "ui" do
    url "https://ci.austinnorgaard.com/dl/ci-ui-0.3.0.pyz"
    sha256 "f5bde6daa2b6040a32e7e995b32badffc0f0e32b629877473da52c5f1622ad7f"
  end

  def install
    libexec.install "ci-0.3.0.pyz" => "ci.pyz"
    resource("ui").stage { libexec.install "ci-ui-0.3.0.pyz" => "ci-ui.pyz" }
    (bin/"ci").write <<~EOS
      #!/bin/sh
      CI_UI_PYZ="#{libexec}/ci-ui.pyz" exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/ci.pyz" "$@"
    EOS
  end

  test do
    assert_match "ci 0.3.0", shell_output("#{bin}/ci version")
  end
end

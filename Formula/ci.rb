class Ci < Formula
  desc "Version control, pull requests, checks and CI in one command (no git underneath)"
  homepage "https://ci.austinnorgaard.com"
  url "https://ci.austinnorgaard.com/dl/ci-0.5.0.pyz"
  version "0.5.0"
  sha256 "b6f824d5e1ae9687af30f2ecb7f6778633982ec4b91ef80b3a6ae5107566bc23"
  license "MIT"

  depends_on "python@3"

  resource "ui" do
    url "https://ci.austinnorgaard.com/dl/ci-ui-0.5.0.pyz"
    sha256 "faf8ca38aeb5e31d204f72cd2ccf593b8f064bbe04d5ba53e6afa9eb2876537f"
  end

  def install
    libexec.install "ci-0.5.0.pyz" => "ci.pyz"
    resource("ui").stage { libexec.install "ci-ui-0.5.0.pyz" => "ci-ui.pyz" }
    (bin/"ci").write <<~EOS
      #!/bin/sh
      CI_UI_PYZ="#{libexec}/ci-ui.pyz" exec "#{Formula["python@3"].opt_bin}/python3" "#{libexec}/ci.pyz" "$@"
    EOS
  end

  test do
    assert_match "ci 0.5.0", shell_output("#{bin}/ci version")
  end
end

class Golyze < Formula
  desc "Fast Go linter built for AI coding agents"
  homepage "https://github.com/wadackel/attest-lab"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.4/golyze_darwin_arm64.tar.gz"
      sha256 "a41e2f4323c083a16a5a8bd6a79fa86359e83bb81946b2bbb97392257c8e63fd"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.4/golyze_darwin_amd64.tar.gz"
      sha256 "9e83f97cfb7b21133ccc3f82b5cb735f524554153541388cc7fcabcc6d4ec555"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.4/golyze_linux_arm64.tar.gz"
      sha256 "9c811b4e56488efc5d686c73c2157c541906c771bec4402be0f05ec9d264e65c"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.4/golyze_linux_amd64.tar.gz"
      sha256 "714ef50bb3c698a1a0de2f87487f753e5f03d14ae102f9b2f0019fbe22934d03"
    end
  end

  def install
    bin.install "golyze"
    doc.install "third-party-licenses.md"
  end

  def caveats
    <<~EOS
      golyze needs the go command, which this formula does not install.
    EOS
  end

  test do
    assert_equal "golyze v#{version}", shell_output("#{bin}/golyze version").strip
    (testpath/"go.mod").write "module example.com/m\n\ngo 1.25\n"
    (testpath/"m.go").write <<~GO
      package m

      import "fmt"

      func F() { fmt.Printf("%d", "x") }
    GO
    assert_match "govet/printf", shell_output("#{bin}/golyze run ./...", 1)
  end
end

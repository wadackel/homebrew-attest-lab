class Golyze < Formula
  desc "Fast Go linter built for AI coding agents"
  homepage "https://github.com/wadackel/attest-lab"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.5/golyze_darwin_arm64.tar.gz"
      sha256 "8474db2919a2da3304e2e00f9932cd2eeb584867d317371f3eb3c203fe0baf71"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.5/golyze_darwin_amd64.tar.gz"
      sha256 "981cd56127d9a52219c3d3d7c328bbe1673cf1540b7999d9c5873a01f9712d20"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.5/golyze_linux_arm64.tar.gz"
      sha256 "68ecda5c1954becc12ff434b6308505c4d2509a54b031c8383942c7a7ba896d6"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.5/golyze_linux_amd64.tar.gz"
      sha256 "111761c7d526dda67293fabeef521039d66bf20a0df9ec3c377441efb82fdc86"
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

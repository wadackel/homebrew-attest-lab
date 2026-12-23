class Golyze < Formula
  desc "Fast Go linter built for AI coding agents"
  homepage "https://github.com/wadackel/attest-lab"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.6/golyze_darwin_arm64.tar.gz"
      sha256 "6396a5e6f5321ef387419bd7d390968c50edd9400d390e02456a116186de6fca"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.6/golyze_darwin_amd64.tar.gz"
      sha256 "35cbd58f7068f1d01b0898f12b3d5c9bec029e781a25f2f815846b442e3415b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.6/golyze_linux_arm64.tar.gz"
      sha256 "754dd110ec28fe03d29b63510682dabcbf0ce9b1a8e2cea493f93e15000ffcbe"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.6/golyze_linux_amd64.tar.gz"
      sha256 "8e91975b54792fd077bf01dc8b48362b375c83974d8057bc146b5247879b646c"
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

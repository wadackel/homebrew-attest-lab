class Golyze < Formula
  desc "Fast Go linter built for AI coding agents"
  homepage "https://github.com/wadackel/attest-lab"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.3/golyze_darwin_arm64.tar.gz"
      sha256 "2f9eb11cd115b7189caafa63a203b407fa4bd5ffc01a3ac7a37e1effe4584459"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.3/golyze_darwin_amd64.tar.gz"
      sha256 "7136c9577e7feeac7d3816e9d01a9850cfbd36c02494177d15247dda568d3637"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.3/golyze_linux_arm64.tar.gz"
      sha256 "6f28efd49c44a7130edf672d7bbd6dd325b2c5bf015ee6d0f8c33d1df816a54a"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.3/golyze_linux_amd64.tar.gz"
      sha256 "5e2f377e775de9e8afc2b8f3ed8f1bc2b215cc2e0a010c9a9741118ab86c15b9"
    end
  end

  def install
    bin.install "golyze"
    doc.install "third-party-licenses.md"
  end

  def caveats
    <<~EOS
      golyze runs the go command, which this formula does not install.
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

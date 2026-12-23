class Golyze < Formula
  desc "Fast Go linter built for AI coding agents"
  homepage "https://github.com/wadackel/attest-lab"
  license "GPL-3.0-only"

  depends_on "go" => :test

  on_macos do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.9/golyze_darwin_arm64.tar.gz"
      sha256 "305e564ac94d36b07b5d147224b706b4279b8c8c6a78bd69523828e19f4a2da0"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.9/golyze_darwin_amd64.tar.gz"
      sha256 "9e412dfd61203b142e2f47a56b87cae83cfe77a371553ad2443368b2af4f8c2b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.9/golyze_linux_arm64.tar.gz"
      sha256 "528ad42aa2ae90d3393b707c0ce672803e1225a71eb3a07e6b75b3c3897ef25b"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.0.9/golyze_linux_amd64.tar.gz"
      sha256 "9c1830e2e54667dfaac3b36423036ae4d2f3f15bb858cca8ba544438cf85b960"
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

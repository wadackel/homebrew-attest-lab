class Attestlab < Formula
  desc "Sample for trying a release pipeline"
  homepage "https://github.com/wadackel/attest-lab"
  license :public_domain

  head do
    url "https://github.com/wadackel/attest-lab.git", branch: "main"
    depends_on "go" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.2.0/attestlab_darwin_arm64.tar.gz"
      sha256 "6731ae7ce0c28f820ab13872d5925b5596242af5ca882eb70f5ca9e0652338a6"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.2.0/attestlab_darwin_amd64.tar.gz"
      sha256 "70ca43aa75aff4b74006d91632b4b4d392b9e42d2e139d0667c533ba4714a27c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.2.0/attestlab_linux_arm64.tar.gz"
      sha256 "4fdd9da89ebc16f69628cb74f1c42351684fe6252af5a0370b34d158aa4343a7"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.2.0/attestlab_linux_amd64.tar.gz"
      sha256 "5e20815ee05b3b57db0fca42bc575501e68893a1148b8e8d2f805021816d9944"
    end
  end

  def install
    if build.head?
      system "go", "build", "-trimpath", "-ldflags", "-s -w", "-o", bin/"attestlab", "./cmd/attestlab"
    else
      bin.install "attestlab"
    end
  end

  test do
    assert_match(/attestlab v#{version}/, shell_output(bin/"attestlab")) unless build.head?
  end
end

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
      url "https://github.com/wadackel/attest-lab/releases/download/v0.1.0/attestlab_darwin_arm64.tar.gz"
      sha256 "0318267235f467f580c0c4250bfa7f3f5bfc01c9be7edacd29617a3db4eef94a"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.1.0/attestlab_darwin_amd64.tar.gz"
      sha256 "971d49961f5382b14ff8eac684cb84f21525dbbe6ade0a04f2412241d5bcc83d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.1.0/attestlab_linux_arm64.tar.gz"
      sha256 "ebce721b5d82607c2c5c88d6baacf6687654e52d30ea7081f4daaadf749ab10d"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.1.0/attestlab_linux_amd64.tar.gz"
      sha256 "6ced0af4532c9b8fdad3c754b321638f9ee9ed9b660723962b6b1b4dcc3d189a"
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

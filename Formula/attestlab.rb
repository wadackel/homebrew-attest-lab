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
      url "https://github.com/wadackel/attest-lab/releases/download/v0.3.0/attestlab_darwin_arm64.tar.gz"
      sha256 "c14fd4f649b18193be1f9a614184150f34cf095ba7aa822523dbeda5de4d3c68"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.3.0/attestlab_darwin_amd64.tar.gz"
      sha256 "87f6d61df84b735f3e6652d89297504e12c91d54165ebb9cd1895ef282e34a44"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.3.0/attestlab_linux_arm64.tar.gz"
      sha256 "7154f47a262b7ec392042ff83774c75c4f47a596940db41dae2be1b2c5fccfcd"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.3.0/attestlab_linux_amd64.tar.gz"
      sha256 "2b41d76911da46c5d346f978988a902286c00fbd18dee582e579e052e98aa8b4"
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

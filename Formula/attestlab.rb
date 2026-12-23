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
      url "https://github.com/wadackel/attest-lab/releases/download/v0.2.1/attestlab_darwin_arm64.tar.gz"
      sha256 "2914827eb169b04bc3dbf9e37346216ea64bc4c3a751341bcd9e1b24fcaae003"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.2.1/attestlab_darwin_amd64.tar.gz"
      sha256 "66ad827a75b97f5de5373aee2b0fe8eaf0ba4e8dbb6812b80576165858783f85"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.2.1/attestlab_linux_arm64.tar.gz"
      sha256 "1fbd00f08c5578c4700dcc20d4d6e9fd6b7e826e04647b580ac0807125d20f52"
    end
    on_intel do
      url "https://github.com/wadackel/attest-lab/releases/download/v0.2.1/attestlab_linux_amd64.tar.gz"
      sha256 "e234bc29d9e1c978b8521ce64b4c78c8a8d7c50bb48c539dcb0a052b6bb7a308"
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

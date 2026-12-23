#!/usr/bin/env bash
# Writes Formula/attestlab.rb for the latest release, after checking who built it.
set -euo pipefail
src=wadackel/attest-lab formula=Formula/attestlab.rb
tag=${1:-$(gh api "repos/$src/releases/latest" -q .tag_name)}
version=${tag#v}
current=$(sed -n 's/^  version "\(.*\)"$/\1/p' "$formula" 2>/dev/null || true)
if [ "$(printf '%s\n' "$current" "$version" | sort -V | tail -1)" = "$current" ]; then
  echo "attestlab $current is current"
  exit 0
fi
dir=$(mktemp -d)
mkdir -p Formula
gh release download "$tag" --repo "$src" --pattern '*.tar.gz' --dir "$dir"
for f in "$dir"/*.tar.gz; do
  gh release verify-asset "$tag" "$f" --repo "$src"
  gh attestation verify "$f" --repo "$src" --signer-workflow "$src/.github/workflows/build.yaml" \
    --source-ref "refs/tags/$tag" --deny-self-hosted-runners
done
sum() { shasum -a 256 "$dir/attestlab_$1.tar.gz" | cut -d' ' -f1; }
url="https://github.com/$src/releases/download/$tag/attestlab"
cat > "$formula" <<RUBY
class Attestlab < Formula
  desc "Sample for trying a release pipeline"
  homepage "https://github.com/$src"
  version "$version"
  license :public_domain

  on_macos do
    on_arm do
      url "${url}_darwin_arm64.tar.gz"
      sha256 "$(sum darwin_arm64)"
    end
    on_intel do
      url "${url}_darwin_amd64.tar.gz"
      sha256 "$(sum darwin_amd64)"
    end
  end
  on_linux do
    on_arm do
      url "${url}_linux_arm64.tar.gz"
      sha256 "$(sum linux_arm64)"
    end
    on_intel do
      url "${url}_linux_amd64.tar.gz"
      sha256 "$(sum linux_amd64)"
    end
  end

  head do
    url "https://github.com/$src.git", branch: "main"
    depends_on "go" => :build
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
RUBY
echo "attestlab ${current:-none} -> $version"

class GitShelf < Formula
  desc "Personal file overlay manager for git"
  homepage "https://github.com/Thingstead/git-shelf"
  url "https://github.com/Thingstead/git-shelf/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "08873503888753b4792c1bd1d23009a48b0e3d7e8e7e61dfb2a735ded602d38a"
  version "1.1.0"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(ldflags: "-s -w"), "./cmd/git-shelf"
  end

  def caveats
    <<~EOS
      Run 'git shelf init' inside any repo to get started.
    EOS
  end

  test do
    system "#{bin}/git-shelf", "--help"
  end
end

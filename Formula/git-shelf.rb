class GitShelf < Formula
  desc "Personal file overlay manager for git"
  homepage "https://github.com/jwill824/git-shelf"
  url "https://github.com/jwill824/git-shelf/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "27c2a2efd91af0934f64ddf79936ed8a43553a77997d20413295b9291ce51247"
  version "1.0.2"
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

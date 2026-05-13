class GitShelf < Formula
  desc "Personal file overlay manager for git"
  homepage "https://github.com/jwill824/git-shelf"
  url "https://github.com/jwill824/git-shelf/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "a05d51437449b4a7a4f25146ba0b60169137b707a56d5838234cfcccb5209e88"
  version "1.0.1"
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

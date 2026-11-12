class Tmux < Formula
  desc "Terminal multiplexer with personal OSC7501 patches"
  homepage "https://github.com/cosgroveb/tmux"
  url "https://github.com/cosgroveb/tmux/releases/download/personal-2026.11.12.9.1/tmux-2026.11.12.9.1.tar.gz"
  sha256 "446502a9616b61023b79f4fdb6e527a848ac52e654265ee823d912a55a809bbd"
  license "ISC"

  bottle do
    root_url "https://github.com/cosgroveb/tmux/releases/download/personal-2026.11.12.9.1"
    sha256 cellar: :any, arm64_tahoe: "cff6e6af832109f6dd1d3859dec28dd35422b40109e2fdc0cd3dfc3f0c65e286"
  end

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "pkgconf" => :build
  depends_on "jemalloc"
  depends_on "libevent"
  depends_on macos: :tahoe
  depends_on "ncurses"
  depends_on "utf8proc"

  def install
    system "sh", "autogen.sh"
    system "./configure", "--prefix=#{prefix}", "--enable-utf8proc", "--enable-jemalloc"
    system "make", "install"
    pkgshare.install "COPYING"
    (pkgshare/"personal-build.json").write <<~JSON
      {"source_sha":"07e316b1a383b78fee2be6fba69bd0a5d1848b2e","upstream_sha":"a73616d781f2af13085691c741cfb0780d365328","version":"2026.11.12.9.1","target":"macos-26-arm64"}
    JSON
  end

  test do
    assert_equal "tmux next-3.9", shell_output("#{bin}/tmux -V").strip
    identity = JSON.parse((pkgshare/"personal-build.json").read)
    assert_equal version.to_s, identity.fetch("version")
    assert_equal "07e316b1a383b78fee2be6fba69bd0a5d1848b2e", identity.fetch("source_sha")
  end
end

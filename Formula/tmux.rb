class Tmux < Formula
  desc "Terminal multiplexer with personal OSC7501 patches"
  homepage "https://github.com/cosgroveb/tmux"
  url "https://github.com/cosgroveb/tmux/releases/download/personal-2026.11.13.16.2/tmux-2026.11.13.16.2.tar.gz"
  sha256 "75ceff50b275c7173d419c69f17f1190c132b8bda99c22e99ff7049c53036d1b"
  license "ISC"

  bottle do
    root_url "https://github.com/cosgroveb/tmux/releases/download/personal-2026.11.13.16.2"
    sha256 cellar: :any, arm64_tahoe: "b7e5984513b6bf0fb2bc54a73af147338d8a15132806387a3fd1ad1f41a301db"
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
      {"source_sha":"40b83a6efdc175a140722d7e9ed3dfc2c2c67204","upstream_sha":"d56d72094d3ace7a25330bba8a8392ff66083a09","version":"2026.11.13.16.2","target":"macos-26-arm64"}
    JSON
  end

  test do
    assert_equal "tmux next-3.9", shell_output("#{bin}/tmux -V").strip
    identity = JSON.parse((pkgshare/"personal-build.json").read)
    assert_equal version.to_s, identity.fetch("version")
    assert_equal "40b83a6efdc175a140722d7e9ed3dfc2c2c67204", identity.fetch("source_sha")
  end
end

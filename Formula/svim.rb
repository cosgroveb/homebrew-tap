class Svim < Formula
  desc "Vim editing in macOS text fields"
  homepage "https://github.com/cosgroveb/SketchyVim"
  url "https://github.com/cosgroveb/SketchyVim/archive/05e9900df0b56d0a1b1780d7835bfb5e68b261f0.tar.gz"
  version "1.0.11.1"
  sha256 "ebb7a9e4b8813c2adc987ba49cef4c0646e2f2a6dc122a881a41b6e879dffa8d"
  license "GPL-3.0-only"

  depends_on :macos

  def install
    system "make", "all", "test"
    bin.install "bin/svim"
    (pkgshare/"examples").install "examples/blacklist", "examples/svim.sh", "examples/svimrc"
  end

  service do
    run opt_bin/"svim"
    environment_variables PATH: std_service_path_env
    keep_alive true
    process_type :interactive
  end

  test do
    # Exit before requesting Accessibility access or starting a second service.
    ENV.delete("USER")
    assert_match "User variable not set.", shell_output("#{bin}/svim", 1)
  end
end

class Marshal < Formula
  desc "Job manager for building, testing and releasing: priority levels, a memory budget, learning"
  homepage "https://github.com/avin-lang/marshal"
  version "0.6.27"
  license "ISC"

  # macOS arm64 only: the executable is built with avin on the author's machine and links the
  # system library and OpenSSL.
  depends_on arch: :arm64
  depends_on :macos
  depends_on "openssl@4"

  url "https://github.com/avin-lang/marshal/releases/download/v#{version}/marshal-#{version}-darwin-arm64.tar.gz"
  sha256 "496d43b59edd468790b252c7623ea4f384fd47c48596a798c96cbb148e0b9c07"

  def install
    # The tarball holds bin/marshal and share/marshal (train.zsh, the merge train script).
    bin.install "bin/marshal"
    pkgshare.install Dir["share/marshal/*"]
  end

  test do
    assert_match "so marshal learns it", shell_output("#{bin}/marshal --help")
    assert_match "usage: marshal", shell_output("#{bin}/marshal --help")
    assert_match "marshal #{version}", shell_output("#{bin}/marshal version")
    assert_path_exists pkgshare/"train.zsh"
  end
end

class Chokudai < Formula
  desc "Summon chokudai"
  homepage "https://github.com/kirameku26/chokudai"
  url "https://github.com/kirameku26/chokudai/archive/refs/tags/v1.0.1.tar.gz"
  sha256 "ebe452b7d226717c6506bf3c8a41364be09032576cff3349f1fdea34fe0d82ba"
  license "MIT"

  def install
    # The v1.0.1 archive still reports 1.0.0.
    inreplace "bin/chokudai", 'VERSION="1.0.0"', "VERSION=\"#{version}\""
    bin.install "bin/chokudai"
  end

  test do
    assert_equal "chokudai #{version}\n", shell_output("#{bin}/chokudai --version")
    help = shell_output("#{bin}/chokudai --help")
    assert_equal 1, help.scan("--help").length
    assert_match "-d, --deden", help
  end
end

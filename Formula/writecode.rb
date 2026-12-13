class Writecode < Formula
  desc "Cross-platform code writer, runner, and GUI setup wizard"
  homepage "https://github.com/Parthiv-design/write-code"
  version "1.0.3"
  license "MIT"

  on_macos do
    url "https://github.com/Parthiv-design/write-code/releases/download/v1.0.3/WriteCode-macOS-Universal.tar.gz"
    sha256 "8d0207589a48253020f35e83a3c257a812a294c4f6a831b3de2550649bd40c45"
  end

  on_linux do
    url "https://github.com/Parthiv-design/write-code/releases/download/v1.0.3/WriteCode-Linux-x64.tar.gz"
    sha256 "c794501f2341e4f51c8a9167ae620c0e7613170d2d385b08d71b7cd5dc17318d"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"WriteCode" => "writecode"
  end

  test do
    assert_match "usage:", shell_output("#{bin}/writecode --help")
  end
end

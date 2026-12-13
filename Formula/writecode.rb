class Writecode < Formula
  desc "Cross-platform code writer, runner, and GUI setup wizard"
  homepage "https://github.com"
  version "1.0.3"
  license "MIT"

  on_macos do
    url "https://github.com"
    sha256 "af5ae59df1038e6e7b9603a5ffd33ab85e167516b04cd2bdc829ceebefdf9aa4"
  end

  on_linux do
    url "https://github.com"
    sha256 "e7e229e31a2fbce296976e583032e1990ffebfd9caa445c938b2f4d38e0f7fc4"
  end

  def install
    libexec.install Dir["*"]
    bin.install_symlink libexec/"WriteCode" => "writecode"
  end

  test do
    assert_match "usage:", shell_output("#{bin}/writecode --help")
  end
end

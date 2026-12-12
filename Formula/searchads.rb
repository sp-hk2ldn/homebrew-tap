class Searchads < Formula
  desc "Apple Search Ads CLI"
  homepage "https://github.com/sp-hk2ldn/searchads-cli"
  url "https://github.com/sp-hk2ldn/searchads-cli/archive/refs/tags/v0.5.0.tar.gz"
  sha256 "bac1020611811e05c0ff569cec2fa74c87e1b0cb7992f5048ef9c41e18533c84"
  license "MIT"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/searchads"
  end

  test do
    output = shell_output("#{bin}/searchads --help")
    assert_match "Commands:", output
  end
end

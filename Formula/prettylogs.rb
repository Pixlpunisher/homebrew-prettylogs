class Prettylogs < Formula
  desc "Interactive terminal viewer for pretty-printing log streams"
  homepage "https://github.com/Pixlpunisher/prettylogs"
  url "https://github.com/Pixlpunisher/prettylogs.git",
      tag:      "v0.2.0",
      revision: "bb864a97ce77ab5ee99e1e6080b6de4a9d2ee5f7"
  license "MIT"
  head "https://github.com/Pixlpunisher/prettylogs.git", branch: "main"

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args(output: bin/"prettylogs"), "./cmd/prettylogs"
  end

  test do
    system "#{bin}/prettylogs", "-h"
  end
end

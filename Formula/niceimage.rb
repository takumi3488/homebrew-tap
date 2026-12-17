class Niceimage < Formula
  desc "Generate SVG and PNG images from prompts with an OpenAI-compatible model"
  homepage "https://github.com/takumi3488/niceimage"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/takumi3488/niceimage/releases/download/v0.2.0/nimg-darwin-arm64.tar.gz"
      sha256 "5cce658e37a3d0cfec703696c521bd053aefee56866c085620560139d9a7e1c4"
    end
    on_intel do
      url "https://github.com/takumi3488/niceimage/releases/download/v0.2.0/nimg-darwin-x86_64.tar.gz"
      sha256 "ecb4047e0fe7c3830433da47e1749d4195322c352c859f6beb25cbc2796ae980"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/takumi3488/niceimage/releases/download/v0.2.0/nimg-linux-arm64.tar.gz"
      sha256 "c594c1547c2ca57bf9b270337c1c384d5454ef31bc033653553b0259ea4b7f25"
    end
    on_intel do
      url "https://github.com/takumi3488/niceimage/releases/download/v0.2.0/nimg-linux-x86_64.tar.gz"
      sha256 "f236818978c17b50186fc95cc74140e5d3c6253816eb394b518fa9ff2f1e6283"
    end
  end

  def install
    bin.install "nimg"
  end

  test do
    assert_equal "nimg #{version}", shell_output("#{bin}/nimg --version").strip
    (testpath/"in.svg").write <<~SVG
      <svg xmlns="http://www.w3.org/2000/svg" width="64" height="32" viewBox="0 0 64 32">
        <rect width="64" height="32" fill="#2563eb"/>
        <text x="8" y="22" font-family="Noto Sans JP" font-size="16" fill="#fff">nimg</text>
      </svg>
    SVG
    system bin/"nimg", "--from-svg", "in.svg", "-o", "out.png"
    assert_equal "\x89PNG".b, (testpath/"out.png").binread(4)
  end
end

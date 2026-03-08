class Axon < Formula
  desc "Local-first personal knowledge base and memory engine"
  homepage "https://github.com/hsiaosiyuan0/axon"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/hsiaosiyuan0/axon/releases/download/v0.1.0/axon-darwin-arm64"
      sha256 "e4d27718fe6cb75b0cd1c1504075243ff2bafeeef39dc28e2b4724c3f9172cca"
    end
    on_intel do
      url "https://github.com/hsiaosiyuan0/axon/releases/download/v0.1.0/axon-darwin-amd64"
      sha256 "01f95a318d7b69efce04d624464215e47b0a287652477543afc325c4530f563f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/hsiaosiyuan0/axon/releases/download/v0.1.0/axon-linux-arm64"
      sha256 "ce88593d6df4697804157c7933f3b55a6f4e3ac4039ffdd26a00c0c7fd4f63f7"
    end
    on_intel do
      url "https://github.com/hsiaosiyuan0/axon/releases/download/v0.1.0/axon-linux-amd64"
      sha256 "6e94835385a4626fda64f5a4a1f31c63cfc6740c1545b9f122181f3108b938e2"
    end
  end

  def install
    bin.install Dir["axon-*"].first => "axon"
  end

  test do
    assert_match "axon version", shell_output("#{bin}/axon --version")
  end
end

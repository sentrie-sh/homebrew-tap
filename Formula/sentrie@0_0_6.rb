
class SentrieAT0_0_6 < Formula
  desc "Sentrie policy engine"
  homepage "https://sentrie.sh"
  version "0.0.6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/sentrie-sh/sentrie/releases/download/v0.0.6/sentrie_0.0.6_darwin_amd64.tar.gz"
      sha256 "727592b3308f53aa9d389a475e5cdb68fef595ff3d829edecdfe926d6c886f98"

      define_method(:install) do
        bin.install "sentrie"
      end
    end
    if Hardware::CPU.arm?
      url "https://github.com/sentrie-sh/sentrie/releases/download/v0.0.6/sentrie_0.0.6_darwin_arm64.tar.gz"
      sha256 "063445aec3b3eed7e60cfaa23e7c84c1bf0d4e1630aef4c2ff7ef853c5875ed8"

      define_method(:install) do
        bin.install "sentrie"
      end
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/sentrie-sh/sentrie/releases/download/v0.0.6/sentrie_0.0.6_linux_amd64.tar.gz"
      sha256 "5ce0a85deb0110b8362504bc3ded0104f44df583d4fd6e72c01f39ac768013ad"
      define_method(:install) do
        bin.install "sentrie"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/sentrie-sh/sentrie/releases/download/v0.0.6/sentrie_0.0.6_linux_arm64.tar.gz"
      sha256 "c1bba9b8c22308e7249778fc93d8961c6aaa3a95cf0b8e5bf673461100d84292"
      define_method(:install) do
        bin.install "sentrie"
      end
    end
  end

  test do
    system "#{bin}/sentrie", "version"
  end
end

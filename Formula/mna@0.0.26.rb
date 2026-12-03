class MnaAT0026 < Formula
  desc "Monoapp command-line application"
  homepage "https://github.com/TarasMazepa/homebrew-monoapp"
  version '0.0.26'

  if OS.mac? && Hardware::CPU.arm?
    url "https://github.com/TarasMazepa/homebrew-monoapp/releases/download/cli-v#{version}/macos-arm.zip"
    sha256 'f7eedd477638d24b11dfd6ab8b435c4aee5639bb68cdc84a9f17a7cdfa7f819a' # macos-arm
  elsif OS.linux? && Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
    url "https://github.com/TarasMazepa/homebrew-monoapp/releases/download/cli-v#{version}/linux-x64.zip"
    sha256 'c4e70ecd6f0819ed4c29f1747ac4bf72dac3d5ae3a9031449f70133b07dd2c9e' # linux-x64
  elsif OS.linux? && Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
    url "https://github.com/TarasMazepa/homebrew-monoapp/releases/download/cli-v#{version}/linux-arm64.zip"
    sha256 '9e8a66fbe68581d3860d1b31907d88969ed45cff73af67bb1ad4e0e6b558bfec' # linux-arm64
  end

  def install
    bin.install "mna"
  end

  test do
    system "#{bin}/mna", "version"
  end
end

# Homebrew formula for the MetaEngine Protobuf -> Go (net/http) generator.
#
# This file is a TEMPLATE. The go-publish pipeline renders the version + sha256 placeholders at
# release time and commits the result to the meta-engine/homebrew-tap repository, so users can:
#
#   brew install meta-engine/tap/metaengine-protobuf-go-nethttp
#
class MetaengineProtobufGoNethttp < Formula
  desc "Generate Go net/http clients and models from Protocol Buffers definitions"
  homepage "https://github.com/meta-engine/metaengine-protobuf-go-nethttp"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meta-engine/metaengine-protobuf-go-nethttp/releases/download/v1.1.0/metaengine-protobuf-go-nethttp_darwin_arm64.tar.gz"
      sha256 "2a86ffcaacca6f13d9c690f5397825d58268ba97531206e6316eb17ac9bb86a0"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-protobuf-go-nethttp/releases/download/v1.1.0/metaengine-protobuf-go-nethttp_darwin_amd64.tar.gz"
      sha256 "6a54b4503e9206059563521a3576187a882c99169034694591d896cd8d3b583d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meta-engine/metaengine-protobuf-go-nethttp/releases/download/v1.1.0/metaengine-protobuf-go-nethttp_linux_arm64.tar.gz"
      sha256 "9a271cb494d0ce81f4c93b3c82922e70cf105e491c52820e42da1e3cc5db719d"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-protobuf-go-nethttp/releases/download/v1.1.0/metaengine-protobuf-go-nethttp_linux_amd64.tar.gz"
      sha256 "2f8374da9e4f7c8a3c4b5610cb5637af069cd751855000118c6976a473c0cad0"
    end
  end

  def install
    bin.install "metaengine-protobuf-go-nethttp"
  end

  test do
    assert_match "Protocol Buffers", shell_output("#{bin}/metaengine-protobuf-go-nethttp --help")
  end
end

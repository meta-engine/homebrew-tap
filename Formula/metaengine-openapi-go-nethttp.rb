# Homebrew formula for the MetaEngine OpenAPI -> Go (net/http) generator.
#
# This file is a TEMPLATE. The go-publish pipeline renders the version + sha256 placeholders at
# release time and commits the result to the meta-engine/homebrew-tap repository, so users can:
#
#   brew install meta-engine/tap/metaengine-openapi-go-nethttp
#
class MetaengineOpenapiGoNethttp < Formula
  desc "Generate Go net/http clients and models from OpenAPI specifications"
  homepage "https://github.com/meta-engine/metaengine-openapi-go-nethttp"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.1.0/metaengine-openapi-go-nethttp_darwin_arm64.tar.gz"
      sha256 "9f1521fdb1ef19f4282573a3797276002336cfc553e977c28ddc0ff1d6b442e0"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.1.0/metaengine-openapi-go-nethttp_darwin_amd64.tar.gz"
      sha256 "f98c3b2662304eff1e472b4acef6a620e9dbc1730c48aadb32bb3cf8224e0963"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.1.0/metaengine-openapi-go-nethttp_linux_arm64.tar.gz"
      sha256 "e01be9f70009de8d8e185a7eefc41b65d1b316ebbeaeeb9f9749ec097b6d02c1"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.1.0/metaengine-openapi-go-nethttp_linux_amd64.tar.gz"
      sha256 "c5a74f6bbae85905336870275f23127360e15b04f8f17228c8c8dc35648b634b"
    end
  end

  def install
    bin.install "metaengine-openapi-go-nethttp"
  end

  test do
    assert_match "OpenAPI", shell_output("#{bin}/metaengine-openapi-go-nethttp --help")
  end
end

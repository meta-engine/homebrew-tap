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
  version "1.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.2.0/metaengine-openapi-go-nethttp_darwin_arm64.tar.gz"
      sha256 "5a212e980259d49670a55aa831e01a03f331df09c4e81d8c5d4cdeab69c9d85a"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.2.0/metaengine-openapi-go-nethttp_darwin_amd64.tar.gz"
      sha256 "567a753f6aeb505e6102becd0ffba8cf7169a82dbdd2136b4aebf945e66a8ec7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.2.0/metaengine-openapi-go-nethttp_linux_arm64.tar.gz"
      sha256 "941ef57de1132540f2c21c2e1f974387464cb841c31b4ccb33f4fbfb75c645e4"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.2.0/metaengine-openapi-go-nethttp_linux_amd64.tar.gz"
      sha256 "e243b9e0c7a29b4c2a1cd9b3e5e14660c9a10c2e802bd5df231969d4cf0cbfe4"
    end
  end

  def install
    bin.install "metaengine-openapi-go-nethttp"
  end

  test do
    assert_match "OpenAPI", shell_output("#{bin}/metaengine-openapi-go-nethttp --help")
  end
end

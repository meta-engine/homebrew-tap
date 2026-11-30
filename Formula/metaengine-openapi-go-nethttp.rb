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
  version "1.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.1.1/metaengine-openapi-go-nethttp_darwin_arm64.tar.gz"
      sha256 "3c54663ad21c7ee50eaefdf0e22e1f40ce30cab4920f8b0e3cf351b81d27f3b2"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.1.1/metaengine-openapi-go-nethttp_darwin_amd64.tar.gz"
      sha256 "64b5b2643dc056f729837b55723eabf1d935d1e0e9ead074ea7675ab2aafd82c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.1.1/metaengine-openapi-go-nethttp_linux_arm64.tar.gz"
      sha256 "f2dce89410a3b3c94f58500e437a4334f3634ec905139ed550e2e584450c0c3d"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.1.1/metaengine-openapi-go-nethttp_linux_amd64.tar.gz"
      sha256 "112c8c59071366e555f1341952c3fb8f70a69be631de8f092edcf0a6c03bc84b"
    end
  end

  def install
    bin.install "metaengine-openapi-go-nethttp"
  end

  test do
    assert_match "OpenAPI", shell_output("#{bin}/metaengine-openapi-go-nethttp --help")
  end
end

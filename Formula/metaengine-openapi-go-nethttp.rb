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
  version "1.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.2.1/metaengine-openapi-go-nethttp_darwin_arm64.tar.gz"
      sha256 "053e080a1d46ec91297e1f24cb15be15078dba0b7c1c866cff574ab49f589d08"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.2.1/metaengine-openapi-go-nethttp_darwin_amd64.tar.gz"
      sha256 "60c9053bfce404e9cbac6d7dfe7acd4f130f35088b4f2179fa5eec974791a6aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.2.1/metaengine-openapi-go-nethttp_linux_arm64.tar.gz"
      sha256 "43cfc66160030510046d0ff10238dbadaa7bfff47252dc94dcda11305291fdf6"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-openapi-go-nethttp/releases/download/v1.2.1/metaengine-openapi-go-nethttp_linux_amd64.tar.gz"
      sha256 "746e01ba984ca22bbc7548fccabcb25aa20b6aceda74e1ff05f68ede35455acd"
    end
  end

  def install
    bin.install "metaengine-openapi-go-nethttp"
  end

  test do
    assert_match "OpenAPI", shell_output("#{bin}/metaengine-openapi-go-nethttp --help")
  end
end

# Homebrew formula for the MetaEngine GraphQL -> Go (net/http) generator.
#
# This file is a TEMPLATE. The go-publish pipeline renders the version + sha256 placeholders at
# release time and commits the result to the meta-engine/homebrew-tap repository, so users can:
#
#   brew install meta-engine/tap/metaengine-graphql-go-nethttp
#
class MetaengineGraphqlGoNethttp < Formula
  desc "Generate Go net/http clients and models from GraphQL schemas"
  homepage "https://github.com/meta-engine/metaengine-graphql-go-nethttp"
  version "1.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/meta-engine/metaengine-graphql-go-nethttp/releases/download/v1.1.0/metaengine-graphql-go-nethttp_darwin_arm64.tar.gz"
      sha256 "b9a7869c15469eb72f6c277ce87322bcdf9c2f77d7241c2490dcfdb9a800a1b8"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-graphql-go-nethttp/releases/download/v1.1.0/metaengine-graphql-go-nethttp_darwin_amd64.tar.gz"
      sha256 "6cfdc6005b928a4e49bce7b99481c3d6252085606244a02328920eb29bf0b1e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/meta-engine/metaengine-graphql-go-nethttp/releases/download/v1.1.0/metaengine-graphql-go-nethttp_linux_arm64.tar.gz"
      sha256 "e860afa166147de92943f3752d4cad35c153ca088aa6d7c01f483b44a3cc1b2f"
    end
    on_intel do
      url "https://github.com/meta-engine/metaengine-graphql-go-nethttp/releases/download/v1.1.0/metaengine-graphql-go-nethttp_linux_amd64.tar.gz"
      sha256 "eca1aa04fd30580b06dcb868b90dcda3b48b2f5292c9cba201e21f1a820b3485"
    end
  end

  def install
    bin.install "metaengine-graphql-go-nethttp"
  end

  test do
    assert_match "GraphQL", shell_output("#{bin}/metaengine-graphql-go-nethttp --help")
  end
end

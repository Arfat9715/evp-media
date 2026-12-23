cask "evp-media" do
  version "0.02"
  sha256 "881a668e64bfaa4d3100c6abc5a99bfe82ba5cab409bf33e6acdbe088903becb"
  url "https://github.com/Arfat9715/evp-media/releases/download/v0.02/EVP-Media-macOS.zip"
  name "EVP Media"
  desc "Every Video Player Media - free open-source media player"
  homepage "https://evp-media.pages.dev/"
  app "EVP Media.app"
  zap trash: "~/Library/Application Support/EVP Media"
end

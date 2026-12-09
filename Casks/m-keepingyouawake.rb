cask "m-keepingyouawake" do
  version "1.6.8"

  url "https://github.com/newmarcel/KeepingYouAwake/releases/download/#{version}/KeepingYouAwake-#{version}.zip"

  livecheck do
    url :url
    strategy :github_releases
  end

  app "KeepingYouAwake.app"
end

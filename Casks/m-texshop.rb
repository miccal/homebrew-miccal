cask "m-texshop" do
  version "6.00"

  url "https://github.com/TeXShopProject/TeXShop/releases/download/v.#{version}/TeXShop-#{version}.zip"

#  livecheck do
#    cask "texshop"
#  end

  app "TeXShop.app"
end

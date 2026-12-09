cask "m-texshop" do
  version "6.01-beta.1,6.01-beta-1"

  url "https://github.com/TeXShopProject/TeXShop/releases/download/v.#{version.csv.first}/TeXShop-#{version.csv.second}.zip"

  livecheck do
    url :url
    regex(%r{v?[._-]?(\d+.+)/TeXShop[._-]v?[._-]?(\d+.+[^source])\.zip}i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        release["assets"]&.map do |asset|
          match = asset["browser_download_url"]&.match(regex)
          next unless match

          match.values_at(1, 2).join(",")
        end
      end.flatten
    end
  end

  app "TeXShop.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-d", "com.apple.quarantine", "{{staged_path}}/TeXShop.app"],
        sudo:         false,
        must_succeed: false,
        print_stderr: false
  end
end

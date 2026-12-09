cask "m-texshop" do
  version "6.01-beta.1"

  url "https://github.com/TeXShopProject/TeXShop/releases/download/v.#{version}/TeXShop-#{version}.zip"

  livecheck do
    url :url
    regex(%r{v[._-](\d+.+)/TeXShop[._-](\d+.+[^source])\.zip}i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match.values_at(0, 1).compact_blank.join(",")
      end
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

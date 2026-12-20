cask "m-copilot" do
  version "159.0.4402.72,d8854026-873c-47bf-82bd-966a20710c9e"

  url "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/#{version.csv.second}/Copilot-#{version.csv.first}.pkg"

  livecheck do
    cask "microsoft-copilot"
  end

  pkg "Copilot-#{version.csv.first}.pkg"
end

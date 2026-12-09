cask "m-copilot" do
  version "158.0.4370.63,8870ff3a-80f8-45b2-b6b6-300eef6556e1"

  url "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/#{version.csv.second}/Copilot-#{version.csv.first}.pkg"

  livecheck do
    cask "microsoft-copilot"
  end

  pkg "Copilot-#{version.csv.first}.pkg"
end

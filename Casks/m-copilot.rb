cask "m-copilot" do
  version "159.0.4402.55,a2ed5996-22a2-4652-9598-5fa86c4dd25c"

  url "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/#{version.csv.second}/Copilot-#{version.csv.first}.pkg"

  livecheck do
    cask "microsoft-copilot"
  end

  pkg "Copilot-#{version.csv.first}.pkg"
end

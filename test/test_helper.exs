Application.ensure_all_started(:req)

if !File.exists?("test/support/dynamic/ukfederation-metadata.xml") do
  IO.puts "Downloading UK Federation metadata, and storing local copy in test/support/dynamic..."
  data = Req.get!("http://metadata.ukfederation.org.uk/ukfederation-metadata.xml").body
  File.write!("test/support/dynamic/ukfederation-metadata.xml", data)
end


ExUnit.configure([])
ExUnit.start()

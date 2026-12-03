require "rubygems/version"

tag, checksum = ARGV
abort "Expected a stable release tag" unless tag&.match?(/\Av\d+\.\d+\.\d+\z/)
abort "Expected SHA-256" unless checksum&.match?(/\A[0-9a-f]{64}\z/)

path = "Formula/git-shelf.rb"
formula = File.read(path)
version = tag.delete_prefix("v")
current = formula[/^  version "([^"]+)"$/, 1] or abort "Missing formula version"
abort "Refusing a version downgrade" if Gem::Version.new(version) < Gem::Version.new(current)
if version == current && formula[/^  sha256 "([0-9a-f]+)"$/, 1] != checksum
  abort "Archive checksum changed for the existing release"
end

fields = { "url" => "https://github.com/Thingstead/git-shelf/archive/refs/tags/#{tag}.tar.gz",
           "sha256" => checksum, "version" => version }
fields.each do |field, value|
  pattern = /^  #{field} "[^"]*"$/
  abort "Expected one #{field} field" unless formula.scan(pattern).size == 1
  formula.sub!(pattern, %(  #{field} "#{value}"))
end
File.write(path, formula)

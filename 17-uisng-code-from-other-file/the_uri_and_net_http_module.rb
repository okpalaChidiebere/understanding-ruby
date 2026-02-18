# we are loading the in built files from ruby

require "uri" # we can remove this line because the "net/http" file imports the "uri" file so this allows us to be able to access the URI class
require "net/http"

p URI.class
p Net.class

uri = URI.parse("https://www.google.com")

p Net::HTTP.get(uri)
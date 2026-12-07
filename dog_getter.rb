require "net/http"
require "json"

class DogGetter

  def fetch(url)
    p url
    body = Net::HTTP.get(URI(url))

    data = JSON.parse(body)
  end

  def random(breed="")
    if breed == nil or breed == ""
      url = "https://dog.ceo/api/breeds/image/random"
    else
      url="https://dog.ceo/api/breed/#{breed}/images/random"
    end
    p url
    message = fetch(url)["message"]

  end

  def list_breeds(breed="")
    url = "https://dog.ceo/api/breeds/list/all"
    message = fetch(url)["message"]

    if breed == "" or breed == nil
      breeds = message.keys
    else
      breeds = message[breed]
    end

    breeds.join("\n")
  end

end

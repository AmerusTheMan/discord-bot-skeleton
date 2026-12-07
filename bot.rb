require "discordrb"
require_relative "dog_getter"



dogger = DogGetter.new
token = File.read("token.txt").strip
bot = Discordrb::Bot.new(token: token, intents: [:server_messages])


bot.message(contains: "!dog") do |event|
  message = event.content.to_s
  message_params = message.match("^!dog ?(?<$1>[a-z]*) ?(?<$2>[a-z]*) ?(?<$3>[a-z]*)$")

  pp message_params

  if message_params[:$1] == "list"
    event.respond(dogger.list_breeds(message_params[:$2]))
  else
    event.respond(dogger.random(message_params[:$1]))
  end

end

bot.run

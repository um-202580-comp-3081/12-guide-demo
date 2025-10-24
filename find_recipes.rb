require 'httparty'

begin
  response = HTTParty.get('https://api.spoonacular.com/recipes/findByIngredients', query: { ingredients: 'tomato,chicken', apiKey: ENV['SPOONACULAR_API_KEY']})
rescue HTTParty::Error => e
  puts "HTTParty error: #{e.message}"
rescue SocketError => e
  puts "Network error: #{e.message}"
rescue OpenSSL::SSL::SSLError => e
  puts "SSL error: #{e.message}"
rescue StandardError => e
  puts "Unexpected error: #{e.message}"
end

if response.code == 200
  if response.headers['Content-Type'].include?('application/json')
    data = response.parsed_response

    recipe_names = data.map {|r| r['title'] }

    p recipe_names
  else
    puts "Error: Response does not contain JSON"
  end
else
  puts "Error: Response code was #{response.code}. #{response['message']}"
end

resource_name :fetch_token
provides :fetch_token

property :auth_url, String, default: 'https://dummyjson.com/auth/login'
property :username, String, required: true
property :password, String, required: true, sensitive: true
property :access_token, String

action :fetch do
  require 'net/http'; require 'uri'; require 'json'
  uri = URI.parse(new_resource.auth_url)
  res = Net::HTTP.post(uri,
                       { username: new_resource.username, password: new_resource.password, expiresInMins: 30 }.to_json,
                       'Content-Type' => 'application/json')
  raise "token fetch failed: #{res.code} #{res.body}" unless res.is_a?(Net::HTTPSuccess)
  token = JSON.parse(res.body).fetch('accessToken')
  new_resource.access_token = token
  node.run_state['access_token'] = token
end

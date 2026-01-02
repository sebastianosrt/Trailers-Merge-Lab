require 'rack'
require 'securerandom'

run do |env|
	Console.info(self, "Received request:", env)
	
	request = Rack::Request.new(env)
	p request
	host = request.get_header('HTTP_HOST').to_s # vhost is configured, only 'falcon' is allowed
	scheme = request.scheme

	token = SecureRandom.urlsafe_base64(24)
	reset_link = "#{scheme}://#{host}/password/update?token=#{token}"

	message = <<~HTML
	<h1>Password reset</h1>
	<p>In production we would email <code>#{reset_link}</code> this reset link:</p>
	HTML

	[200, { 'Content-Type' => 'text/html; charset=utf-8' }, [message]]
end

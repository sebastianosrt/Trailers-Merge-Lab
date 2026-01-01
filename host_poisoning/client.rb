#!/usr/bin/env ruby

require "async"
require "async/http"

ssl_context = OpenSSL::SSL::SSLContext.new
ssl_context.verify_mode = OpenSSL::SSL::VERIFY_NONE

endpoint = Async::HTTP::Endpoint.parse("https://falcon:8080", hostname: "localhost", ssl_context: ssl_context)
client = Async::HTTP::Client.new(endpoint)

headers = Protocol::HTTP::Headers.new
headers["x-whatever"] = "hello"
headers.trailer!

body = Protocol::HTTP::Body::Writable.new

Async do
	Async do
		sleep 0.01
		headers["host"] = "attacker.com"
		body.write("This is the body part\n")
		body.close
	end
	
	response = client.post("/", headers: headers, body: body)

	puts response.status.inspect
	puts response.headers.inspect
	puts response.read.inspect
ensure
	response&.finish
end

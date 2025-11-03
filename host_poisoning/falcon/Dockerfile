FROM ruby:3.4-alpine

RUN apk add --no-cache build-base openssl-dev

WORKDIR /app

COPY Gemfile Gemfile.lock ./
RUN bundle install --jobs=4

COPY . .

EXPOSE 9292

CMD ["falcon", "serve", "--bind", "https://0.0.0.0:9292"]

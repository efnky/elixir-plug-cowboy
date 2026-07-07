FROM elixir:1.18-alpine AS builder
ENV MIX_ENV=prod
WORKDIR /app
COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
COPY . .
RUN mix compile && mix release

FROM alpine:3.21
ENV LANG=C.UTF-8
WORKDIR /app
RUN addgroup -g 1001 app && adduser -D -u 1001 -G app app
COPY --from=builder /app/_build/prod/rel/elixir_plug_cowboy ./
EXPOSE 8080
USER 1001
ENV PORT=8080
CMD ["bin/elixir_plug_cowboy", "start"]
FROM hexpm/elixir:1.17.3-erlang-27.2.1-alpine-3.21.0 AS builder

WORKDIR /app

ENV MIX_ENV=prod

RUN mix local.hex --force && \
    mix local.rebar --force

COPY mix.exs mix.lock ./
RUN mix deps.get --only prod
RUN mix deps.compile

COPY . .
RUN mix compile
RUN mix release

FROM alpine:3.21

RUN apk add --no-cache libstdc++ openssl ncurses-libs

WORKDIR /app

RUN addgroup -g 1001 -S appuser && \
    adduser -u 1001 -S appuser -G appuser

COPY --from=builder /app/_build/prod/rel/elixir_plug_cowboy ./

EXPOSE 8080

USER 1001

ENV PORT=8080

CMD ["bin/elixir_plug_cowboy", "start"]
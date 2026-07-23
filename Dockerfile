FROM node:24 AS build

WORKDIR /opt/node_app

ARG EXCALIDRAW_REF=master
RUN git clone --depth 1 --branch ${EXCALIDRAW_REF} https://github.com/excalidraw/excalidraw.git .

# VITE_APP_WS_SERVER_URL is compiled into the JS bundle at build time
# (Vite env, not runtime-configurable) — point it at our own collab
# server instead of Excalidraw's public oss-collab.excalidraw.com.
# Must be .env.production.local: the build runs in "production" mode,
# and Vite's env priority is .env.[mode].local > .env.[mode] > .env.local
# > .env — a plain .env.local is outranked by the checked-in
# .env.production and gets silently ignored.
ARG WS_SERVER_URL=https://excalidraw-room.franpolignano.com
RUN echo "VITE_APP_WS_SERVER_URL=${WS_SERVER_URL}" > .env.production.local

RUN --mount=type=cache,target=/root/.cache/yarn \
    yarn --frozen-lockfile --network-timeout 600000

RUN yarn build:app:docker

FROM nginx:stable-alpine-slim

COPY --from=build /opt/node_app/excalidraw-app/build /usr/share/nginx/html

HEALTHCHECK CMD wget -q -O /dev/null http://localhost || exit 1

FROM node:25.1.0-bookworm AS base
COPY . /build
WORKDIR /build
RUN npm install --global corepack@latest --force
RUN corepack enable pnpm
RUN corepack use pnpm@5.4
RUN pnpm install
CMD [ "pnpm", "build" ]

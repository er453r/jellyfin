FROM jellyfin-web-local AS local-build

FROM mcr.microsoft.com/devcontainers/dotnet:10.0-noble

WORKDIR /build

COPY --from=local-build . /tmp/jellyfin-web/dist
COPY . .
RUN dotnet run --project Jellyfin.Server --webdir /tmp/jellyfin-web/dist

FROM mcr.microsoft.com/devcontainers/dotnet:10.0-noble

RUN apt-get update && apt-get install -y ffmpeg

WORKDIR /build

COPY . .

ENTRYPOINT ["dotnet", "run",  "--project", "Jellyfin.Server", "--webdir", "/jellyfin-web"]

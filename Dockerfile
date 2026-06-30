FROM mcr.microsoft.com/dotnet/sdk:9.0 AS builder
WORKDIR /src
COPY net-worker.csproj ./
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /app/publish --no-restore

FROM mcr.microsoft.com/dotnet/runtime:9.0
ENV DOTNET_RUNNING_IN_CONTAINER=true
WORKDIR /app
COPY --from=builder /app/publish .
EXPOSE 5000
USER 1654
ENTRYPOINT ["dotnet", "net-worker.dll"]
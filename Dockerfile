# Build Stage
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["dotnet-api.csproj", "."]
RUN dotnet restore "./dotnet-api.csproj"
COPY . .
WORKDIR "/src/."
RUN dotnet build "dotnet-api.csproj" -c Release -o /app/build
RUN dotnet publish "dotnet-api.csproj" -c Release -o /app/publish /p:UseAppHost=false

# Serve Stage
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
EXPOSE 8080
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "dotnet-api.dll"]

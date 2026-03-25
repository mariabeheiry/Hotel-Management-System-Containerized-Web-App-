#stage 1: build stage
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

#restore
COPY ["HotelManagementSystem/HotelManagementSystem.csproj", "HotelManagementSystem/"]
RUN dotnet restore 'HotelManagementSystem/HotelManagementSystem.csproj'

#build
COPY ["HotelManagementSystem/", "HotelManagementSystem/"]
WORKDIR /src/HotelManagementSystem
RUN dotnet build HotelManagementSystem.csproj -c Release -o /app/build


#stage 2: publish stage
FROM build AS publish
RUN dotnet publish HotelManagementSystem.csproj -c Release -o /app/publish


#stage 3: run stage
FROM mcr.microsoft.com/dotnet/aspnet:10.0
ENV ASPNETCORE_HTTP_PORTS=5001
EXPOSE 5001
WORKDIR /app
COPY --from=publish /app/publish .
ENTRYPOINT ["dotnet", "HotelManagementSystem.dll"]


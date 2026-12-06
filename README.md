# SHSO Server with Docker

This fork runs a local Super Hero Squad Online server with Docker Compose. It includes fixes for Windows startup, MySQL authentication, game login, and stale player records during hero spawning.

## Start the server

Install [Docker Desktop](https://www.docker.com/products/docker-desktop/) and start it. With Git installed, run these commands from PowerShell or a terminal.

```sh
git clone --recurse-submodules https://github.com/dogancemd/shso-server-docker.git
cd shso-server-docker
docker compose up -d --build
```

The submodule pins the server version that matches this Docker setup. If you already cloned without submodules, run `git submodule update --init --recursive` in the repository.

Check the containers and follow the game server logs.

```sh
docker compose ps
docker compose logs -f shsoserver
```

The first launch builds the server image and initializes MySQL. Wait until the game and notification servers both report `Server is up and running!`. Press `Ctrl+C` to stop following the logs.

## Connect the Windows game client

These settings were tested with the SHSO 18.5.6 client. In your game installation, open `Game/Win64/shso_Data/AssetBundles/Configuration/servers.xml` and edit the profile selected by `<environment>`. For local play, set the resources, logreport, and content servers and the webcontent serverpath to `127.0.0.1`.

In that profile's `<smartfox>` section, use these values.

```xml
<smartfox>
  <custom_notification>127.0.0.1:9389</custom_notification>
  <custom_game>127.0.0.1:9339</custom_game>
</smartfox>
```

Open the game and choose a sample account. Both accounts use the password `password`.

| Username | Account |
| --- | --- |
| `User` | Standard sample account |
| `Super_User` | Sample account with level 40 heroes |

## Stop and restart

```sh
docker compose down
docker compose up -d
```

The database lives in a named Docker volume and survives these commands.

## Update an existing installation

After pulling changes from this fork, sync the submodule URL, update the checkout, and restart the stack.

```sh
git submodule sync --recursive
git submodule update --init --recursive
docker compose up -d --build
```

If you keep a database volume created before this fork's authentication fix and startup logs show `Unable to load authentication plugin 'caching_sha2_password'`, apply the bundled authentication script to that volume. Start MySQL from the repository directory.

```powershell
docker compose up -d shsodb
```

Once MySQL is ready, run these commands in PowerShell.

```powershell
Get-Content -Raw .\shsoserver\mysql-auth.sql |
    docker compose exec -T shsodb sh -c 'MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql -uroot'
docker compose up -d --build
```

## Community

- [SHSO support Discord](https://discord.gg/cVSYeVa2Gg)
- [SHSO development Discord](https://discord.gg/PH54Utcm5Y)
- [Upstream SHSO server](https://github.com/SHSUnderground/shso-server)

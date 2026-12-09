# Docker & Postgres

Docker Desktop provides `docker` and `docker compose`. Prefer one Compose file per project for databases and services; use the Homebrew `psql` client to talk to them.

## Daily commands

```sh
docker compose up -d                 # start services in the background (alias: dc up -d)
docker compose ps                    # status and health
docker compose logs -f db            # follow logs of one service
docker compose exec db sh            # shell inside a running service
docker compose run --rm app <cmd>    # one-off container from a service definition
docker compose down                  # stop and remove containers (keeps volumes)
docker compose down -v               # ...and delete volumes (fresh database)
docker compose build --no-cache app  # rebuild an image
```

```sh
docker ps [-a]                       # running [all] containers
docker images | docker image prune -a
docker run --rm -it alpine sh        # disposable shell
docker run --rm -p 8080:80 nginx     # publish a port
docker logs -f <container>
docker stats                         # live CPU/memory
docker system df | docker system prune     # disk usage / cleanup (add --volumes with care)
```

```sh
psql postgres://dev:dev@localhost:5432/app    # connect
\dt   \d table   \l   \du   \x   \q            # tables, describe, databases, roles, expanded output, quit
pg_isready -h localhost -U dev -d app
pg_dump postgres://dev:dev@localhost/app > backup.sql
psql postgres://dev:dev@localhost/app < backup.sql
```

## Practice (10 min)

Requires Docker Desktop to be running.

```sh
cd "$(mktemp -d)"
cat > compose.yaml <<'EOF'
services:
  db:
    image: postgres:18
    environment:
      POSTGRES_USER: dev
      POSTGRES_PASSWORD: dev
      POSTGRES_DB: app
    ports:
      - "5432:5432"
    volumes:
      - pgdata:/var/lib/postgresql
    healthcheck:
      test: ["CMD-SHELL", "pg_isready -U dev -d app"]
      interval: 2s
      retries: 15

volumes:
  pgdata:
EOF

docker compose up -d --wait          # waits until the healthcheck passes
docker compose ps

psql postgres://dev:dev@localhost:5432/app <<'SQL'
create table todo (id serial primary key, title text not null, done boolean default false);
insert into todo (title) values ('learn compose'), ('learn psql');
select * from todo;
SQL

docker compose down                  # data survives
docker compose up -d --wait
psql postgres://dev:dev@localhost:5432/app -c 'select count(*) from todo'    # still 2
docker compose down -v               # wipes the data
```

One-off alternative without a file:

```sh
docker run --rm -d --name pg -p 5432:5432 -e POSTGRES_PASSWORD=dev postgres:18
docker rm -f pg
```

## Learn more

- [Compose file reference](https://docs.docker.com/reference/compose-file/) · [Compose CLI](https://docs.docker.com/reference/cli/docker/compose/) · [Dockerfile best practices](https://docs.docker.com/build/building/best-practices/)
- [psql reference](https://www.postgresql.org/docs/current/app-psql.html) · [Postgres image](https://hub.docker.com/_/postgres) · [OpenTofu](https://opentofu.org/docs/)

#!/usr/bin/env bash

/opt/mssql/bin/sqlservr &
PID=$!

trap "kill -TERM $PID" SIGTERM SIGINT

for i in $(seq 1 60); do
    if /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C -Q "SELECT 1" &> /dev/null; then
        break
    fi

    sleep 1
done

if [ -n "$MSSQL_DATABASE" ]; then
    /opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C -Q "IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'$MSSQL_DATABASE') CREATE DATABASE [$MSSQL_DATABASE];"
fi

/opt/mssql-tools18/bin/sqlcmd -S localhost -U sa -P "$MSSQL_SA_PASSWORD" -C -i /docker-entrypoint-initdb.d/create-testing-database.sql

wait "$PID"

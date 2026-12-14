# AdventureWorks on Ubuntu + VS Code (Local Docker SQL Server)

This guide documents how to run the AdventureWorks sample database locally on Ubuntu
using a SQL Server Docker container, connect to it from VS Code, and manage the
container lifecycle.

---

## Prerequisites

- Ubuntu machine with Docker installed
- VS Code with the **SQL Server (mssql)** extension installed
- AdventureWorks backup file (e.g. `AdventureWorks2022.bak`)

---

## 1. Download the AdventureWorks Backup File

Download the OLTP version:

- **AdventureWorks2022.bak**:
  https://github.com/Microsoft/sql-server-samples/releases/download/adventureworks/AdventureWorks2022.bak

---

## 2. Start SQL Server in Docker

```bash
sudo docker run -e "ACCEPT_EULA=Y" -e "MSSQL_SA_PASSWORD=YourStrongPassword123" \
  -p 1433:1433 --name sqlserver -d mcr.microsoft.com/mssql/server:2022-latest

  Start / Stop the Server
Start the container (when you want to use the database)
bash

sudo docker start sqlserver

Stop the container (when you are done)
bash

sudo docker stop sqlserver

Check whether the container is running
bash

sudo docker ps

Disconnect in VS Code

In the SQL Servers view, right-click the connection and choose Disconnect.

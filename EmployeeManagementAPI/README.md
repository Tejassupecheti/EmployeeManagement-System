## Local MySQL setup

The API uses MySQL database `EmployeeManagementDB` with the app user configured in `appsettings.Development.json`.

Run this once from MySQL as an administrator/root user:

```sql
SOURCE D:/EmployeeManagement_System-main/EmployeeManagementAPI/database_setup.sql;
```

Or from PowerShell:

```powershell
mysql -u root -p < .\EmployeeManagementAPI\database_setup.sql
```

Then run the API:

```powershell
dotnet run --project .\EmployeeManagementAPI\EmployeeManagementAPI.csproj
```

If you prefer a different MySQL username or password, update `ConnectionStrings:DefaultConnection` in `appsettings.Development.json` to match that account.

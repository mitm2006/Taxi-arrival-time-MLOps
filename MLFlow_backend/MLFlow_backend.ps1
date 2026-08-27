# Generate a random available port (range 5000–9000)
$port = 6123

# SQL Server connection URI (Windows Authentication)
#$backendUri = "mssql+pyodbc://@LAPTOP-8TGEEHVT\TEW_SQLEXPRESS/mlflow_db?driver=ODBC+Driver+17+for+SQL+Server&trusted_connection=yes&TrustServerCertificate=yes"

# Artifact root
$artifactRoot = ".\Artifact\mlruns"

Write-Host "Starting MLflow server on port $port..."

mlflow server `
    --backend-store-uri sqlite:///mlflow.db `
    --default-artifact-root "$artifactRoot" `
    --host 127.0.0.1 `
    --port 6123
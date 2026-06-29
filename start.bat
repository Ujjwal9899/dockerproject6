@echo off
echo ========================================
echo   Student Management System Starter
echo ========================================
echo.

echo [1/4] Checking Docker Desktop...
docker --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ERROR: Docker Desktop is not running!
    echo Please start Docker Desktop and try again.
    pause
    exit /b 1
)
echo ✓ Docker is running

echo.
echo [2/4] Stopping existing containers...
docker-compose down

echo.
echo [3/4] Building and starting application...
echo This may take a few minutes on first run...
docker-compose up -d --build

echo.
echo [4/4] Waiting for application to start...
timeout /t 10 /nobreak >nul

echo.
echo ========================================
echo   Application Started Successfully!
echo ========================================
echo.
echo Open your browser and go to:
echo   http://localhost:8080
echo.
echo To view logs, run: docker-compose logs -f
echo To stop, run: docker-compose down
echo.
pause

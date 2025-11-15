# Library SOA Services Startup Script
Write-Host "Starting Library SOA Services..." -ForegroundColor Green
Write-Host "================================" -ForegroundColor Green

# Function to start service in new PowerShell window
function Start-Service {
    param($ServiceName, $Port, $Path)
    
    Write-Host "[Starting] $ServiceName on port $Port..." -ForegroundColor Yellow
    
    $scriptBlock = {
        param($path, $port)
        Set-Location $path
        Write-Host "Starting service on port $port..." -ForegroundColor Cyan
        python manage.py runserver "127.0.0.1:$port"
    }
    
    Start-Process -FilePath "powershell.exe" -ArgumentList "-NoExit", "-Command", "& {$($scriptBlock.ToString())} '$Path' '$Port'" -WindowStyle Normal
    Start-Sleep -Seconds 2
}

# Start all services
Start-Service "User Service" 8001 "d:\dung_soa\ProductManagement\library_soa\user_service"
Start-Service "Book Service" 8002 "d:\dung_soa\ProductManagement\library_soa\book_service"  
Start-Service "Borrow Service" 8003 "d:\dung_soa\ProductManagement\library_soa\borrow_service"
Start-Service "API Gateway" 8000 "d:\dung_soa\ProductManagement\library_soa\api_gateway"

Write-Host ""
Write-Host "================================" -ForegroundColor Green
Write-Host "All services started!" -ForegroundColor Green
Write-Host ""
Write-Host "Services available at:" -ForegroundColor Cyan
Write-Host "- API Gateway:    http://127.0.0.1:8000" -ForegroundColor White
Write-Host "- User Service:   http://127.0.0.1:8001" -ForegroundColor White  
Write-Host "- Book Service:   http://127.0.0.1:8002" -ForegroundColor White
Write-Host "- Borrow Service: http://127.0.0.1:8003" -ForegroundColor White
Write-Host ""
Write-Host "Gateway Routes:" -ForegroundColor Cyan
Write-Host "- Users API:    http://127.0.0.1:8000/api/users/..." -ForegroundColor White
Write-Host "- Books API:    http://127.0.0.1:8000/api/books/..." -ForegroundColor White
Write-Host "- Borrows API:  http://127.0.0.1:8000/api/borrows/..." -ForegroundColor White
Write-Host ""

# Wait for services to fully start
Write-Host "Waiting for services to initialize..." -ForegroundColor Yellow
Start-Sleep -Seconds 10

# Test Gateway
try {
    Write-Host "Testing API Gateway..." -ForegroundColor Yellow
    $response = Invoke-WebRequest -Uri "http://127.0.0.1:8000/api/gateway/info/" -Method GET -UseBasicParsing
    Write-Host "✅ API Gateway is responding!" -ForegroundColor Green
} catch {
    Write-Host "❌ API Gateway not responding yet. Please wait a moment." -ForegroundColor Red
}

Write-Host ""
Write-Host "🚀 SOA Library System is ready!" -ForegroundColor Magenta
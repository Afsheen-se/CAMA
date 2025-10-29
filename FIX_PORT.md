# 🔧 Fix Port 3003 Already in Use

## Quick Fix Command

If you get `EADDRINUSE: address already in use :::3003`:

```bash
# Find and kill process using port 3003
netstat -ano | findstr :3003
taskkill /PID <process_id> /F

# Or use PowerShell one-liner:
$process = Get-NetTCPConnection -LocalPort 3003 | Select-Object -ExpandProperty OwningProcess -First 1; Stop-Process -Id $process -Force
```

## Then Start Server

```bash
cd rag-backend
node production-index-fallback.js
```

---

**Tip:** Always stop the previous server before starting a new one!


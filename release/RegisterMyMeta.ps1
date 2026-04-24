# Manual registry script for MyMeta x64
$MyMetaPath = "C:\Projects\MyGenerationX64\release\MyMeta.dll"

Write-Host "Registering MyMeta COM manually..."

# Use 64-bit regasm with elevated
$process = Start-Process powershell -ArgumentList "-NoProfile", "-Command", "& { & '$env:WINDIR\Microsoft.NET\Framework64\v4.0.30319\regasm.exe' '$MyMetaPath' /codebase /s }" -Verb RunAs -Wait -PassThru

if ($process.ExitCode -eq 0) {
    Write-Host "Success! Registry should be updated."
} else {
    Write-Host "Failed with code: $($process.ExitCode)"
}

# Check what was registered
Write-Host "`nChecking registry..."
Get-ChildItem "HKLM:\SOFTWARE\Classes" -ErrorAction SilentlyContinue | Where-Object { $_.Name -like "*MyMeta*" } | ForEach-Object {
    Write-Host "Found: $($_.Name)"
}
$regPath = "HKLM:\SOFTWARE\Classes"
$comPath = "$regPath\MyMeta.dbRoot"

try {
    # Create the CLSID key
    if (!(Test-Path $comPath)) {
        New-Item -Path $comPath -Force | Out-Null
    }
    Set-ItemProperty -Path $comPath -Name "(Default)" -Value "MyMeta.dbRoot COM Interface"
    
    # Create CLSID subkey
    $clsidPath = "$comPath\CLSID"
    if (!(Test-Path $clsidPath)) {
        New-Item -Path $clsidPath -Force | Out-Null
    }
    Set-ItemProperty -Path $clsidPath -Name "(Default)" -Value "{6b6e4c19-a0c4-405a-8085-0676f5d5cdc3}"
    
    # Create InprocServer32
    $inprocPath = "$clsidPath\InprocServer32"
    if (!(Test-Path $inprocPath)) {
        New-Item -Path $inprocPath -Force | Out-Null
    }
    Set-ItemProperty -Path $inprocPath -Name "(Default)" -Value "C:\Projects\MyGenerationX64\release\MyMeta.dll"
    Set-ItemProperty -Path $inprocPath -Name "Assembly" -Value "MyMeta, Version=1.3.2.0, Culture=neutral, PublicKeyToken=null"
    Set-ItemProperty -Path $inprocPath -Name "RuntimeVersion" -Value "v4.0.30319"
    Set-ItemProperty -Path $inprocPath -Name "CodeBase" -Value "file://C:\Projects\MyGenerationX64\release\MyMeta.dll"
    
    # Create TypeLib
    $typelibPath = "$comPath\TypeLib"
    if (!(Test-Path $typelibPath)) {
        New-Item -Path $typelibPath -Force | Out-Null
    }
    Set-ItemProperty -Path $typelibPath -Name "(Default)" -Value "{6b6e4c19-a0c4-405a-8085-0676f5d5cdc3}"
    
    Write-Host "Registry keys created successfully!"
    Get-Item $comPath
}
catch {
    Write-Host "Error: $_"
}
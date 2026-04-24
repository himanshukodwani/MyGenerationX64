# MyGeneration x64 (1.3.3)

A 64-bit version of MyGeneration code generation tool, specifically built for Windows with MS Access (.accdb files) support.

## Features

- **64-bit Windows support** - Runs natively on x64 Windows
- **MS Access .accdb support** - Uses ACE (Access Database Engine) provider for .accdb files
- **Visual Studio templates** - Includes templates for C#, VB.NET, SQL, and more
- **Template editor** - Full-featured template editing with syntax highlighting

## Requirements

- Windows 10/11 (64-bit)
- .NET Framework 4.8
- Microsoft Office 2024 (64-bit) OR Access Database Engine 2016/2024 (64-bit)

## Installation

1. Extract the zip file to your desired location (e.g., `C:\Program Files\MyGeneration`)
2. Ensure .NET Framework 4.8 is installed
3. Run MyGeneration.exe

### For MS Access .accdb Support

You need one of:
- **Microsoft Office 2024 (64-bit)** - includes ACE provider
- **Microsoft Access Database Engine 2016/2024 (64-bit)** - Download from Microsoft

## Tested Databases

- **MS Access (.accdb)** ✅ - Tested and working with MS Access Database Engine x64

## Supported Databases

- Microsoft Access (.mdb, .accdb)
- SQL Server (all versions)
- MySQL / MySQL 5
- PostgreSQL / PostgreSQL 8
- Oracle
- Firebird
- IBM DB2 (iSeries)
- IBM Informix (IDS)
- Advantage
- Pervasive
- VistaDB

## What's NOT Supported

- **SQLite** - Removed due to x86/x64 DLL incompatibility (the System.Data.SQLite library only provides 32-bit binaries)

## What's Included

- MyGeneration.exe - Main application
- ZeusCmd.exe - Command-line tool
- Templates - Code generation templates for various databases
- Settings - Default configuration

## Build From Source

This version was built using Visual Studio 2022 with .NET Framework 4.8.

## License

See LICENSE file for details.

## Original Project

Forked from: https://github.com/cafephin/mygeneration

## Changelog

### 1.3.3 (2026-04-23)
- Converted to x64 platform target
- Updated to .NET Framework 4.8
- Added ACE provider support for Access .accdb files
- Fixed SciLexer.dll for 64-bit
- Removed SQLite support (x86 incompatible)
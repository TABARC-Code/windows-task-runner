# windows-task-runner

A small, opinionated toolkit for creating, inspecting, and removing Windows Scheduled Tasks without touching the GUI.

Author: TABARC-Code
Plugin URI: https://github.com/TABARC-Code/

This exists because Task Scheduler is powerful, brittle, and deeply unfriendly at 1am.

## What this repo does

- installs scheduled tasks from simple parameters or JSON
- removes tasks cleanly
- lists tasks you created (without guessing)
- avoids XML hand-editing unless you actually want that

This repo does not attempt to be clever, i kept is simple and stuid. It just wraps schtasks and PowerShell in a way that is repeatable.

## Scripts

- Install-Task.ps1
- Remove-Task.ps1
- List-Tasks.ps1
- Run-Task-Now.ps1

## Typical use

Install a task that runs a script at logon:

```powershell
.\Install-Task.ps1 -Name "My Task" -Script "C:\Scripts\job.ps1" -AtLogon
```

Remove it later:

```powershell
.\Remove-Task.ps1 -Name "My Task"
```

## Licence

MIT.

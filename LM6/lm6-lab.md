# LM6 - Windows Administration & Health Auditing

## Task 1: Investigate Windows Services

### Service Inventory

- Total services: 245
- Running services: 98
- Stopped services: 147

### Example Services

| Service Name | Display Name | Status |
|---|---|---|
| ADWS | Active Directory Web Services | Running |
| ALG | Application Layer Gateway Service | Stopped |
| AppIDSvc | Application Identity | Stopped |
| Appinfo | Application Information | Running |
| AppMgmt | Application Management | Stopped |

### Commands Used

- `Get-Service` - Displays Windows services.
- `Where-Object` - Filters services by status.
- `Select-Object` - Displays selected services.

## Task 2: Analyze Running Processes

### Process Inventory

- Top CPU-consuming process: MsMpEng
- CPU time: 84.50 seconds
- Top memory-consuming process: Code
- Memory usage: 479.88 MB

### Commands Used

- `Get-Process` - Displays running processes.
- `Sort-Object` - Sorts processes by CPU or memory usage.
- `Select-Object` - Displays the highest-consuming process.

## Task 3: Review Recent Event Logs

### Error Event

- Event ID: 5774
- Event Level: Error
- Provider: NETLOGON
- Description: A DNS record registration failed on the DNS server.

### Warning Event

- Event ID: 5781
- Event Level: Warning
- Provider: NETLOGON
- Description: Dynamic registration or deletion of DNS records failed for the domain.

### Commands Used

- `Get-WinEvent` - Retrieves Windows event logs.
- `FilterHashtable` - Filters events by log name and event level.

## Task 4: Audit Scheduled Tasks

### Scheduled Task Inventory

- Total scheduled tasks: 204

### Example Scheduled Tasks

| Task Name | State |
|---|---|
| CreateExplorerShellUnelevatedTask | Running |
| MicrosoftEdgeUpdateTaskMachineCore | Ready |
| Server Initial Configuration Task | Disabled |

### Commands Used

- `Get-ScheduledTask` - Displays scheduled tasks.
- `Select-Object` - Selects task names and states.

## Task 6: Create a Windows Health Script

### Script Purpose
Created a PowerShell script to collect Windows health information and save it to a text report.

### Information Collected
- Current date and computer name
- Windows service status
- Processes sorted by CPU usage
- Five recent System error events
- Five recent System warning events
- Scheduled tasks in the Ready state

### Commands Used
- `Get-Date` – Gets the current date and time.
- `Get-Service` – Lists Windows services.
- `Get-Process` – Lists running processes.
- `Sort-Object` – Sorts processes by CPU usage.
- `Get-WinEvent` – Retrieves System event logs.
- `Get-ScheduledTask` – Lists scheduled tasks.
- `Out-File` – Saves report information to a text file.

### Future Improvements
The script could be improved by adding automatic alerts, error handling, and scheduled report generation.
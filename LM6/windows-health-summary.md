# Windows Health Summary

## Service Overview
- Total services: 245
- Running services: 98
- Stopped services: 147
- Some services are stopped because they only run when needed. This does not automatically mean there is a problem.

## Process Overview
- Highest CPU time: MsMpEng — 89.31 seconds
- Another high CPU process: System — 67.52 seconds
- Highest memory usage: Code — approximately 483 MB

## Event Log Findings
- Event ID 5774 (Error): NETLOGON DNS record registration failed.
- Event ID 16651 (Error): Directory Services SAM account identifier pool request failed.
- Event ID 5781 (Warning): NETLOGON DNS record registration or deletion failed.

## Recommendations
1. Investigate the DNS registration errors and verify the DNS configuration.
2. Monitor processes using high CPU and memory to identify possible performance problems.
3. Review recurring Directory Services SAM errors to determine whether they need further troubleshooting.

## Conclusion
The health check script collected service, process, event log, and scheduled task information. This report can help identify possible problems and monitor the server's overall health.
\# PowerShell Network Diagnostics Tool



A lightweight PowerShell utility for network interface inventory, connection diagnostics, basic log analysis and automated report generation.



\## Overview



This project was developed as part of my hands-on cybersecurity home lab to strengthen my understanding of PowerShell scripting, networking fundamentals, Windows administration and security automation.



\## Features



\- Automatic network adapter discovery

\- Physical and virtual interface classification

\- Network connection status diagnostics

\- Link speed inspection

\- Detection of warning and error entries in log files

\- CSV and JSON report generation

\- Unicode-compatible data exports

\- Missing-file exception handling



\## Requirements



\- Windows

\- Windows PowerShell 5.1

\- Standard Windows networking cmdlets



Administrator privileges are not required for normal execution.



\## Usage



Clone or download the repository and open PowerShell in its root directory.



Create the output directory using `New-Item -ItemType Directory -Path reports -Force`.



Execute the script using `.\\scripts\\network-diagnostics.ps1`.



The script reads the included synthetic network log and generates local reports.



\## Generated reports



| File | Description |

|---|---|

| `network-inventory.csv` | Tabular network interface inventory |

| `network-inventory.json` | Structured network interface data |

| `log-issues.txt` | Detected warnings and errors |



Generated reports are excluded from version control to protect local system information.



\## Example results



| Metric | Example value |

|---|---:|

| Total interfaces | 6 |

| Active interfaces | 2 |

| Disconnected interfaces | 3 |

| Hardware interfaces | 4 |

| Virtual interfaces | 2 |

| Ethernet link speed | 1 Gbps |

| Detected sample log issues | 2 |



Actual results depend on the host's network configuration.



\## Testing



The following functionality was tested during development:



\- Network adapter discovery and filtering

\- Connection status classification

\- CSV and JSON report generation

\- Log pattern matching

\- Cyrillic character preservation using UTF-8 encoding

\- Missing log file handling and continued script execution



\## Technical challenges



During development, CSV exports initially failed to preserve Cyrillic characters due to default character encoding. Explicit UTF-8 encoding resolved the issue.



Error handling was implemented using try/catch and ErrorAction Stop to handle missing input files without terminating the entire script.



\## Skills demonstrated



\- PowerShell scripting and automation

\- Object-oriented pipelines

\- Windows network administration

\- Log analysis

\- Structured data processing

\- Exception handling

\- Technical troubleshooting



\## Limitations



This tool performs local network diagnostics and basic text-based log analysis. It is not a vulnerability scanner or intrusion detection system.



The current version requires execution from the repository root and does not fully validate successful report exports before displaying the completion message.



\## Future improvements



\- Timestamped reports

\- Configurable input and output paths

\- Improved export error handling

\- IP configuration inspection

\- DNS and connectivity diagnostics

\- Automated testing



\## Security and privacy



The tool performs read-only inspection of local network configuration. It does not modify network settings or scan other devices.



The included log file contains synthetic data. Generated reports are intended for local use and should be reviewed before sharing.


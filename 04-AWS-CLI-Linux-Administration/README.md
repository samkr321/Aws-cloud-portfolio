# Project 04: AWS CLI & Linux Administration

## Project Overview

This project demonstrates practical AWS Cloud Operations and Linux administration skills using Amazon EC2, AWS CLI, AWS Systems Manager Session Manager, Amazon S3, and Bash scripting.

I connected to an Amazon Linux 2023 EC2 instance through Session Manager, verified IAM role-based authentication, performed S3 operations, monitored Linux system resources, inspected services and processes, and analysed Apache logs.

As an extension, I developed a reusable Bash-based server health-check script to automate system monitoring and generate a health report.

## Project Objectives

- Connect securely to EC2 using AWS Systems Manager Session Manager.
- Verify AWS CLI installation and IAM role-based authentication.
- Perform Amazon S3 upload and download operations using AWS CLI.
- Monitor Linux CPU, memory, disk, and uptime.
- Manage Linux services using `systemctl`.
- Inspect processes and network ports.
- Verify Apache HTTP Server availability.
- Analyse Apache access logs and system logs.
- Create and execute a Bash server health-check script.
- Generate and sanitise a Linux health report.

## AWS Environment

| Component | Configuration |
|---|---|
| Cloud Provider | Amazon Web Services |
| Region | Asia Pacific (Mumbai) - ap-south-1 |
| Compute Service | Amazon EC2 |
| Instance Type | t3.micro |
| Operating System | Amazon Linux 2023 |
| Access Method | AWS Systems Manager Session Manager |
| AWS CLI | Version 2 |
| IAM Role | cloudops-ec2-ssm-role |
| Storage Service | Amazon S3 |
| Web Server | Apache HTTP Server |
| Automation | Bash Shell Scripting |

## Architecture

```mermaid
flowchart TD
    A[Administrator] --> B[AWS Management Console]
    B --> C[Systems Manager Session Manager]
    C --> D[Amazon Linux EC2 Instance]

    D --> E[AWS CLI]
    E --> F[IAM Instance Role]
    F --> G[Amazon S3 Bucket]

    D --> H[Linux Administration]
    H --> I[System Monitoring]
    H --> J[Service Management]
    H --> K[Process and Port Inspection]
    H --> L[Apache Log Analysis]

    H --> M[Bash Health-Check Script]
    M --> N[CPU / Memory / Disk]
    M --> O[Apache Service Status]
    M --> P[Local HTTP Response]
    N --> Q[Health Report]
    O --> Q
    P --> Q
```

## Step 1: Connect to EC2 Using SSM

Connected to the EC2 instance using AWS Systems Manager Session Manager without requiring SSH keys.

Verified the current Linux user:

```bash
whoami
```

Output:

```text
ssm-user
```

Checked the hostname:

```bash
hostname
```

Checked the operating system:

```bash
cat /etc/os-release
```

**Result:** Successfully connected to the Amazon Linux 2023 EC2 instance.

![SSM Connection](screenshots/01-ssm-connection.JPG)

## Step 2: Verify AWS CLI Installation

Checked the AWS CLI version:

```bash
aws --version
```

Verified AWS CLI configuration:

```bash
aws configure list
```

**Result:** AWS CLI version 2 was installed and configured to use credentials provided through the EC2 instance's IAM role.

![AWS CLI Version](screenshots/02-aws-cli-version.JPG)

## Step 3: Verify IAM Role-Based Authentication

Executed:

```bash
aws sts get-caller-identity
```

This command returned the AWS account and assumed-role identity.

IAM role:

```text
cloudops-ec2-ssm-role
```

Verified the credential source:

```bash
aws configure list
```

**Result:** Confirmed that the EC2 instance used temporary credentials from its attached IAM role instead of manually configured access keys.

![IAM Role Verification](screenshots/03-iam-role-verification.JPG)

## Step 4: Perform S3 Operations Using AWS CLI

Listed the objects in the existing S3 bucket:

```bash
aws s3 ls s3://YOUR_BUCKET_NAME
```

Downloaded an existing file:

```bash
aws s3 cp s3://YOUR_BUCKET_NAME/portfolio-file.txt ./portfolio_file.txt
```

Read the downloaded file:

```bash
cat portfolio_file.txt
```

**Result:** Successfully listed and downloaded an S3 object using IAM role-based permissions.

![S3 Bucket Listing](screenshots/04-s3-bucket-listing.JPG)

![S3 File Download](screenshots/05-s3-file-download.JPG)

## Step 5: Upload and Download Files Using AWS CLI

Created a test file:

```bash
echo "AWS CLI upload test from EC2" > upload-test.txt
```

Uploaded the file to S3:

```bash
aws s3 cp upload-test.txt s3://YOUR_BUCKET_NAME/
```

Verified the uploaded object:

```bash
aws s3 ls s3://YOUR_BUCKET_NAME
```

Downloaded the uploaded file:

```bash
aws s3 cp s3://YOUR_BUCKET_NAME/upload-test.txt ./downloaded-test.txt
```

Verified the file contents:

```bash
cat downloaded-test.txt
```

Output:

```text
AWS CLI upload test from EC2
```

**Result:** Successfully performed S3 upload, download, and file verification operations.

![S3 File Upload](screenshots/06-s3-file-upload.JPG)

## Step 6: Linux System Monitoring

Practised Linux commands to monitor system health and resource utilisation.

### Check Date and Time

```bash
date
```

### Check System Uptime and Load Average

```bash
uptime
```

### Check Memory Utilisation

```bash
free -h
```

### Check Disk Utilisation

```bash
df -h
```

### Monitor CPU and Running Processes

```bash
top -bn1 | head -15
```

**Result:** Successfully checked system uptime, CPU load, memory usage, disk space, and running processes.

![Linux System Monitoring](screenshots/07-linux-system-monitoring.JPG)

## Step 7: Linux Service Management

Used `systemctl` to inspect and manage Linux services.

Checked Apache service status:

```bash
sudo systemctl status httpd --no-pager
```

Checked whether Apache starts automatically:

```bash
sudo systemctl is-enabled httpd
```

Checked whether Apache was running:

```bash
sudo systemctl is-active httpd
```

Listed running services:

```bash
systemctl list-units --type=service --state=running --no-pager
```

**Result:** Confirmed that Apache HTTP Server and the Amazon SSM Agent were running successfully.

![Linux Service Management](screenshots/08-linux-service-management.JPG)

## Step 8: Process and Network Port Inspection

Inspected Apache processes:

```bash
ps aux | grep httpd
```

Checked the process listening on port 80:

```bash
sudo ss -tulpn | grep ':80'
```

**Result:** Identified Apache processes and verified that the HTTP service was listening on TCP port 80.

![Process and Port Inspection](screenshots/09-process-and-port-inspection.JPG)

## Step 9: Verify HTTP Response

Tested the Apache web server locally:

```bash
curl -I http://localhost
```

Successful response:

```text
HTTP/1.1 200 OK
Server: Apache/2.4.68 (Amazon Linux)
```

**Result:** Confirmed that the Apache web server was responding successfully with HTTP 200 OK.

![HTTP Response Verification](screenshots/10-http-apache-log-analysis.JPG)

## Step 10: Apache Log Analysis

Inspected recent Apache access log entries:

```bash
sudo tail -n 10 /var/log/httpd/access_log
```

Counted the total access log entries:

```bash
sudo wc -l /var/log/httpd/access_log
```

Counted successful HTTP 200 responses:

```bash
sudo grep '" 200 ' /var/log/httpd/access_log | wc -l
```

Checked recent Apache service logs:

```bash
sudo journalctl -u httpd -n 10 --no-pager
```

Checked recent system errors:

```bash
sudo journalctl -p err -n 15 --no-pager
```

**Result:** Analysed Apache access logs, HTTP response codes, service events, and system error messages. Observed automated internet scanning requests in the access logs, including unsuccessful requests. These entries alone do not establish that the instance was compromised.

![Apache Log Analysis](screenshots/10-http-apache-log-analysis.JPG)

## Step 11: Created a Bash Server Health-Check Script

### Objective

Created a reusable Bash script to automate Linux server health checks on the Amazon EC2 instance.

The script checks:

- Date and time
- Hostname
- System uptime
- Memory usage
- Root disk usage
- Kernel version
- Apache service status
- Local website response

### Script Location

[`scripts/server-health-check.sh`](scripts/server-health-check.sh)
![Server-health-check-script](screenshots/12-server-health-check-script.JPG)

### Make the Script Executable

```bash
chmod +x server-health-check.sh
```

### Execute the Script

```bash
./server-health-check.sh
```

### Health-Check Script

```bash
#!/bin/bash

echo "===== SERVER HEALTH REPORT ====="
echo

echo "Date and Time:"
date
echo

echo "Hostname:"
hostname
echo

echo "System Uptime:"
uptime
echo

echo "Memory Usage:"
free -h
echo

echo "Root Disk Usage:"
df -h /
echo

echo "Kernel:"
uname -r
echo

echo "Apache Service:"
if systemctl is-active --quiet httpd; then
    echo "Apache is RUNNING"
else
    echo "Apache is NOT RUNNING"
fi
echo

echo "Local Website Test:"
if curl -fsS -o /dev/null http://localhost; then
    echo "Website is RESPONDING"
else
    echo "Website is NOT RESPONDING"
fi
echo

echo "===== REPORT COMPLETE ====="
```

### Save the Health Report

Generated the report and saved the output to a text file:

```bash
./server-health-check.sh | tee health-report.txt
```

Verified the report:

```bash
ls -l health-report.txt
```

Read the saved report:

```bash
cat health-report.txt
```

**Result:** Successfully created and executed the Bash health-check script and generated a text-based report.

## Step 12: Health-Check Results

| Component | Result |
|---|---|
| Operating System | Amazon Linux 2023 |
| System Uptime | Verified |
| CPU Load Average | 0.00 |
| Available Memory | Approximately 602 MiB |
| Root Disk Usage | 22% |
| Apache HTTP Server | RUNNING |
| Local Website | RESPONDING |
| HTTP Response | 200 OK |
| Health Report | Successfully generated |

### Health Report

Sanitised report:

[`reports/health-report.txt`](reports/health-report.txt)

![Linux Health Check Report](screenshots/11-health-check-report.JPG)

## Troubleshooting and Learning

During this project, I practised identifying and resolving common operational issues:

- Verified AWS CLI authentication through the EC2 IAM role.
- Identified Linux file ownership and permission issues.
- Used `sudo` when administrative permissions were required.
- Checked running services using `systemctl`.
- Inspected processes using `ps` and `top`.
- Identified processes listening on port 80 using `ss`.
- Used `curl` to verify web server responses.
- Analysed Apache access logs and system journal entries.
- Automated repetitive Linux health-check tasks using Bash.

## Skills Demonstrated

- Amazon EC2
- AWS Systems Manager Session Manager
- AWS CLI
- IAM Roles and Temporary Credentials
- Amazon S3
- Linux Administration
- Bash Scripting
- Linux System Monitoring
- Service Management with systemctl
- Process Management
- Network Port Inspection
- Apache HTTP Server
- Log Analysis
- Troubleshooting
- Health Report Automation

## Project Outcome

Successfully completed practical AWS Cloud Operations and Linux Administration exercises using an Amazon EC2 instance.

The project included AWS CLI operations, IAM role-based authentication, S3 file management, Linux system monitoring, Apache service verification, log analysis, and Bash automation.

A reusable Linux server health-check script was developed and executed successfully. The script verified system resource utilisation, Apache service status, and local website availability. A sanitised health report was also generated for portfolio documentation.

This project strengthened my practical understanding of how Cloud Support and Cloud Operations engineers use AWS CLI, IAM roles, Linux commands, system services, and application logs to manage and troubleshoot cloud infrastructure.

## Pending Tasks

The following additional AWS CLI exercise is pending because AWS CloudShell environment creation was blocked by account verification:

- AWS CLI identity verification through CloudShell
- EC2 inspection using `aws ec2 describe-instances`

These tasks will be completed once AWS CloudShell becomes available.

## Author

**Sameer Kumar**

- GitHub: https://github.com/samkr321
- AWS Cloud Portfolio: https://github.com/samkr321/Aws-cloud-portfolio
- LinkedIn: https://www.linkedin.com/in/sameer-kumar-67641b380

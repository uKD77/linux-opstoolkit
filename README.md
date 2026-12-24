# Linux Website Health Checker

## 1. The Problem It Solves

Websites and online services can become unavailable without warning. Manually checking websites regularly is inconvenient.

This project uses a Bash script and cron to check website availability automatically and record the results in a log file.

## 2. How It Works

The project follows this workflow:

```text
       cron
         |
         v
      check.sh
         |
         v
      Websites
         |
         v
       Results
         |
         v
      check.log
```

- **cron:** Runs the health-checking script automatically at scheduled intervals.
- **check.sh:** Contains the Bash commands that check website availability.
- **Websites:** The websites being monitored.
- **check.log:** Stores the health-check results.

## 3. How to Run

Clone the repository:

```bash
git clone https://github.com/uKD77/linux-opstoolkit.git
```

Enter the project directory:

```bash
cd linux-opstoolkit
```

Make the script executable:

```bash
chmod +x check.sh
```

Run the script:

```bash
./check.sh github.com google.com
```

## 4. Screenshot

![Website Health Checker](screenshots/health-check.png)

## 5. A Fault I Fixed

During development, I encountered the following error:

```text
0=1: command not found
```

**Cause:** An incorrect variable assignment was used in the Bash script.

**Solution:** I corrected the assignment to use the proper variable name:

```bash
failed=1
```

This helped me understand Bash variable assignment and troubleshooting.

## 6. Future Improvements

Some features I would like to implement in the future:

- Email notifications when a website becomes unavailable.
- Generate daily website health reports.
- Allow users to configure websites in a separate configuration file.
- Improve error handling and logging.

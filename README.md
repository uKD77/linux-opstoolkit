#The problem it solves

Websites and online services can become unavailable without warning. Manually checking websites regularly is inconvenient. This project uses a Bash script and cron to check website availability automatically and record the results in a log file.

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



# Clone the repository
git clone https://github.com/uKD77/linux-opstoolkit.git

# Enter the project directory
cd linux-opstoolkit

# Make the script executable
chmod +x check.sh

# Run the script
./check.sh github.com google.com



## Screenshot

![Website Health Checker](screenshots/health-check.png)


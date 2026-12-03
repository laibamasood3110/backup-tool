# backup-tool
A bash script that copies a folder into a new dated folder, so you keep one backup per day.

## Usage
./backup.sh SOURCE DESTINATION

## Example
./backup.sh ~/linux-ptactice /tmp/backups

## Exit codes
0 = backup saved
1 = error (wrong inputs, folder missing or today's backup already exists)

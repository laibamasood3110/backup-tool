#backup.sh - copies a folder into a dated backup
if [ $# -ne 2 ];then 
	echo "Usage: ./backup.sh SOURCE DESTINATION"
	exit 1
fi
echo "source folder is:$1"
echo "destination folder is:$2"
if [ ! -d "$1" ];then
	echo "$1 is not a folder"
	exit 1
fi 
echo "source ok"

if [ ! -d "$2" ];then
	echo "$2 is not a folder"
	exit 1
fi 
echo "destination ok" 
today=$(date +%Y-%m-%d)
folder=backup-$today

if [ -d "$2/$folder" ]; then
	echo "$2/$folder already exists"
	exit 1
fi
mkdir "$2/$folder"
cp -r "$1/." "$2/$folder"

echo "backup of $1 has been successfully saved to $2/$folder"


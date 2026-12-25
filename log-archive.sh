#/bin/bash

currentTime="`date +%Y%m%d%H%M%S`" 

read -p "This tool archives logs. Enter the foldername you want to store the log file exports " filename
echo "your folder name is $filename"

if [ ! -d ~/$filename ]
then
	mkdir ~/$filename
	echo "your logs have been exported to the folder $filename on the home directory" 
else 
	echo "filename already exists, will override last export"
fi

sudo tar -czf ~/$filename/log-archive$currentTime.tar.gz /var/log 

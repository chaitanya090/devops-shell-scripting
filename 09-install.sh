#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
    echo "You must run this script as root access"
    exit 1
fi

echo "Installing MySQL"
dnf install mysql8.4-server -y

if [ $? -ne 0 ]; then
    echo "MySQL installed successfully"
    exit 1
else
    echo "MySQL installation successful"
fi
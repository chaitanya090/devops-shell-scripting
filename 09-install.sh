#!/bin/bash

USERID=$(id -u)

if [ $USERID -ne 0 ]; then
    echo "You must run this script as root access"
    exit 1
fi

echo "Installing MySQL"
dnf install mysql-server -y

echo "MySQL installed successfully"